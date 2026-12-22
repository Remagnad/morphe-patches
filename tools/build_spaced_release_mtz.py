#!/usr/bin/env python3
"""Patch the known-working release MTZ without rebuilding its artwork."""

from __future__ import annotations

import argparse
import hashlib
import io
import json
import math
import re
import zipfile
from pathlib import Path
from typing import Any
import xml.etree.ElementTree as ET

from PIL import Image, ImageDraw

RELEASE_SHA256 = "cbbbc77de3b2fb62c4ddd2a3c8fec4feb578db36e4319469c93de2a941a9633c"
SOURCE_VERSION = "1.0.29"
TARGET_VERSION = "1.0.37"
COMPONENT_NAME = "com.android.systemui"
THEME_VALUE_PATHS = ("theme_values.xml", "nightmode/theme_values.xml")
HOME_ICON_NAMES = (
    "res/drawable-xxhdpi/ic_sysbar_home.png",
    "res/drawable-xxhdpi/ic_sysbar_home_darkmode.png",
)
HOME_ICON_PATHS = HOME_ICON_NAMES + tuple("nightmode/" + name for name in HOME_ICON_NAMES)
HOME_CANVAS_SIZE = 120
HOME_BOUNDS = (33, 33, 87, 87)
HOME_REFERENCE_FIT_EXPONENT = 2.48
HOME_SUPERELLIPSE_EXPONENT = 2.5
HOME_STROKE_WIDTH_PX = 5.2
HOME_OUTER_RADIUS_PX = 26.5
HOME_RENDER_SCALE = 12
HOME_SAMPLE_COUNT = 4096

ICON_NAMES = (
    "res/drawable-xxhdpi/ic_sysbar_back.png",
    "res/drawable-xxhdpi/ic_sysbar_back_darkmode.png",
    "res/drawable-xxhdpi/ic_sysbar_home.png",
    "res/drawable-xxhdpi/ic_sysbar_home_darkmode.png",
    "res/drawable-xxhdpi/ic_sysbar_recent.png",
    "res/drawable-xxhdpi/ic_sysbar_recent_darkmode.png",
)
NAV_PNG_PATHS = set(ICON_NAMES) | {"nightmode/" + name for name in ICON_NAMES}
UNCHANGED_NAV_PNG_PATHS = NAV_PNG_PATHS - set(HOME_ICON_PATHS)
EXPECTED_COMPONENT_ENTRIES = set(ICON_NAMES) | {
    f"nightmode/{name}" for name in ICON_NAMES
} | set(THEME_VALUE_PATHS)

NORMAL_NAMES = (
    "config_navBarLayout",
    "config_navBarLayout_left",
    "config_navBarLayout_right",
)
REVERSE_NAMES = (
    "config_navBarLayout_reverse",
    "config_navBarLayout_reverse_left",
    "config_navBarLayout_reverse_right",
)


def expected_layouts(margin: str) -> dict[str, str]:
    """Return all six layouts with the supplied outer spacer weight."""
    normal = f"left[{margin}],recent[1WC];home;back[1WC],right[{margin}]"
    reverse = f"left[{margin}],back[1WC];home;recent[1WC],right[{margin}]"
    return {
        **{name: normal for name in NORMAL_NAMES},
        **{name: reverse for name in REVERSE_NAMES},
    }


def read_layouts(data: bytes) -> dict[str, str]:
    """Parse the six named SystemUI resources and reject unexpected content."""
    root = ET.fromstring(data)
    if root.tag != "MIUI_Theme_Values" or root.attrib:
        raise ValueError("Unexpected SystemUI theme-values root")

    layouts: dict[str, str] = {}
    for child in root:
        if child.tag != "string" or set(child.attrib) != {"name"}:
            raise ValueError("Expected only named string resources in theme_values.xml")
        name = child.attrib["name"]
        if name in layouts:
            raise ValueError(f"Duplicate navigation layout: {name}")
        layouts[name] = (child.text or "").strip()

    return layouts


def patch_theme_values(data: bytes) -> bytes:
    """Change only the tested .2W weights, retaining the source XML formatting."""
    if read_layouts(data) != expected_layouts(".2W"):
        raise ValueError("Source theme_values.xml does not match the known-working .2W layout")

    occurrences = data.count(b".2W")
    if occurrences != 12:
        raise ValueError(f"Expected 12 .2W occurrences, found {occurrences}")

    patched = data.replace(b".2W", b".175W")
    if data.count(b".175W"):
        raise ValueError("Source already contains .175W; refusing an ambiguous patch")
    if read_layouts(patched) != expected_layouts(".175W"):
        raise ValueError("Patched navigation layout values did not validate")
    return patched



def build_home_superellipse_mask() -> Image.Image:
    """Render a continuous, rounded-square centerline with a constant-width stroke."""
    scale = HOME_RENDER_SCALE
    center = HOME_CANVAS_SIZE / 2
    centerline_radius = HOME_OUTER_RADIUS_PX - HOME_STROKE_WIDTH_PX / 2
    exponent = HOME_SUPERELLIPSE_EXPONENT
    power = 2 / exponent

    points: list[tuple[int, int]] = []
    for index in range(HOME_SAMPLE_COUNT):
        angle = 2 * math.pi * index / HOME_SAMPLE_COUNT
        cosine = math.cos(angle)
        sine = math.sin(angle)
        x = center + centerline_radius * math.copysign(abs(cosine) ** power, cosine)
        y = center + centerline_radius * math.copysign(abs(sine) ** power, sine)
        points.append((round(x * scale), round(y * scale)))

    high_resolution = Image.new(
        "L",
        (HOME_CANVAS_SIZE * scale, HOME_CANVAS_SIZE * scale),
        0,
    )
    draw = ImageDraw.Draw(high_resolution)
    draw.line(
        points + [points[0]],
        fill=255,
        width=round(HOME_STROKE_WIDTH_PX * scale),
        joint="curve",
    )
    mask = high_resolution.resize(
        (HOME_CANVAS_SIZE, HOME_CANVAS_SIZE),
        Image.Resampling.LANCZOS,
    )

    # Remove resampling halos outside the original icon footprint.
    cropped = mask.crop(HOME_BOUNDS)
    clipped = Image.new("L", (HOME_CANVAS_SIZE, HOME_CANVAS_SIZE), 0)
    clipped.paste(cropped, HOME_BOUNDS[:2])
    if clipped.getbbox() != HOME_BOUNDS:
        raise ValueError("Rendered Home glyph does not match the source bounds")
    return clipped


def patch_home_icon(data: bytes) -> bytes:
    """Use a near-circular superellipse while preserving color, size and opacity."""
    with Image.open(io.BytesIO(data)) as source:
        if source.size != (HOME_CANVAS_SIZE, HOME_CANVAS_SIZE):
            raise ValueError("Unexpected Home icon canvas size")
        rgba = source.convert("RGBA")
        source_alpha = rgba.getchannel("A")
        if source_alpha.getbbox() != HOME_BOUNDS:
            raise ValueError("Unexpected Home icon bounds")

        colors = {
            rgba.getpixel((x, y))[:3]
            for y in range(HOME_CANVAS_SIZE)
            for x in range(HOME_CANVAS_SIZE)
            if source_alpha.getpixel((x, y)) > 0
        }
        if len(colors) != 1:
            raise ValueError("Home icon must contain one solid foreground color")
        foreground = next(iter(colors))
        if foreground not in {(255, 255, 255), (0, 0, 0)}:
            raise ValueError("Unexpected Home icon foreground color")

        opacity = max(source_alpha.getdata())
        if opacity not in {204, 229}:
            raise ValueError("Unexpected Home icon opacity")

    # Rebuild RGB as well as alpha: transparent source pixels may contain stale colors.
    output = Image.new(
        "RGBA",
        (HOME_CANVAS_SIZE, HOME_CANVAS_SIZE),
        (*foreground, 0),
    )
    mask = build_home_superellipse_mask()
    output.putalpha(mask.point(lambda value: (value * opacity + 127) // 255))

    buffer = io.BytesIO()
    output.save(buffer, format="PNG", optimize=False)
    return buffer.getvalue()

def rewrite_component(data: bytes) -> tuple[bytes, dict[str, str]]:
    """Rewrite both layout XMLs and the four Home PNG variants."""
    source_buffer = io.BytesIO(data)
    output_buffer = io.BytesIO()
    before: dict[str, str] = {}
    after: dict[str, str] = {}

    with zipfile.ZipFile(source_buffer, "r") as source:
        names = [item.filename for item in source.infolist() if not item.is_dir()]
        if len(names) != len(set(names)):
            raise ValueError("SystemUI component contains duplicate paths")
        if set(names) != EXPECTED_COMPONENT_ENTRIES:
            raise ValueError(
                "Unexpected SystemUI component entries: " + ", ".join(sorted(set(names) ^ EXPECTED_COMPONENT_ENTRIES))
            )

        with zipfile.ZipFile(output_buffer, "w") as output:
            output.comment = source.comment
            for item in source.infolist():
                if item.is_dir():
                    output.writestr(item, b"")
                    continue
                original = source.read(item.filename)
                before[item.filename] = hashlib.sha256(original).hexdigest()
                if item.filename in THEME_VALUE_PATHS:
                    content = patch_theme_values(original)
                elif item.filename in HOME_ICON_PATHS:
                    content = patch_home_icon(original)
                else:
                    content = original
                after[item.filename] = hashlib.sha256(content).hexdigest()
                output.writestr(item, content)

    changed_paths = {
        name: after[name]
        for name in (*THEME_VALUE_PATHS, *HOME_ICON_PATHS)
        if before[name] != after[name]
    }
    return output_buffer.getvalue(), changed_paths


def rewrite_description(data: bytes) -> bytes:
    """Bump only the visible theme version; preserve all other metadata bytes."""
    old = f"<version>{SOURCE_VERSION}</version>".encode()
    new = f"<version>{TARGET_VERSION}</version>".encode()
    if data.count(old) != 1:
        raise ValueError("Expected exactly one 1.0.29 version tag in description.xml")
    rewritten = data.replace(old, new)
    root = ET.fromstring(rewritten)
    if root.findtext("version") != TARGET_VERSION:
        raise ValueError("Theme metadata version did not update")
    return rewritten


def package_entries(data: bytes) -> dict[str, bytes]:
    with zipfile.ZipFile(io.BytesIO(data), "r") as archive:
        return {
            item.filename: archive.read(item.filename)
            for item in archive.infolist()
            if not item.is_dir()
        }


def validate_package(source_data: bytes, output_data: bytes) -> dict[str, Any]:
    """Prove every entry except the version and two layout XMLs is unchanged."""
    source = package_entries(source_data)
    output = package_entries(output_data)

    expected_root = {
        "description.xml",
        "icons",
        COMPONENT_NAME,
        "preview/preview_icons_0.jpg",
    }
    if set(source) != expected_root or set(output) != expected_root:
        raise ValueError("The outer MTZ entry layout changed")

    changed_outer = sorted(
        name for name in source if hashlib.sha256(source[name]).digest() != hashlib.sha256(output[name]).digest()
    )
    if changed_outer != ["com.android.systemui", "description.xml"]:
        raise ValueError(f"Unexpected outer MTZ changes: {changed_outer}")

    if source["icons"] != output["icons"]:
        raise ValueError("The nested app icon archive must remain byte-identical")
    if source["preview/preview_icons_0.jpg"] != output["preview/preview_icons_0.jpg"]:
        raise ValueError("The theme preview must remain byte-identical")

    source_component = package_entries(source[COMPONENT_NAME])
    output_component = package_entries(output[COMPONENT_NAME])
    if set(source_component) != EXPECTED_COMPONENT_ENTRIES:
        raise ValueError("Source SystemUI component has an unexpected resource layout")
    if set(output_component) != set(source_component):
        raise ValueError("SystemUI component paths changed")

    changed_component = sorted(
        name for name in source_component if source_component[name] != output_component[name]
    )
    expected_changed = sorted((*THEME_VALUE_PATHS, *HOME_ICON_PATHS))
    if changed_component != expected_changed:
        raise ValueError(
            "Only both layout XMLs and the four Home PNG variants may change: "
            + str(changed_component)
        )

    for path in THEME_VALUE_PATHS:
        if read_layouts(source_component[path]) != expected_layouts(".2W"):
            raise ValueError(f"Unexpected source layout in {path}")
        if read_layouts(output_component[path]) != expected_layouts(".175W"):
            raise ValueError(f"Unexpected output layout in {path}")

    for path in HOME_ICON_PATHS:
        if output_component[path] != patch_home_icon(source_component[path]):
            raise ValueError(f"Unexpected Home icon edit: {path}")

    for path in UNCHANGED_NAV_PNG_PATHS:
        if source_component[path] != output_component[path]:
            raise ValueError(f"Another navigation icon changed: {path}")

    if ET.fromstring(output["description.xml"]).findtext("version") != TARGET_VERSION:
        raise ValueError("Wrong output theme version")

    return {
        "source_sha256": hashlib.sha256(source_data).hexdigest(),
        "output_sha256": hashlib.sha256(output_data).hexdigest(),
        "source_version": SOURCE_VERSION,
        "output_version": TARGET_VERSION,
        "changed_outer_entries": changed_outer,
        "changed_systemui_entries": changed_component,
        "theme_values": {
            path: {
                "source_sha256": hashlib.sha256(source_component[path]).hexdigest(),
                "output_sha256": hashlib.sha256(output_component[path]).hexdigest(),
                "source_weight": ".2W",
                "output_weight": ".175W",
                "layout_resource_count": len(read_layouts(output_component[path])),
            }
            for path in THEME_VALUE_PATHS
        },
        "home_reference": {
            "source": "user-provided image(1).webp",
            "method": "continuous superellipse fitted to the reference contour",
            "reference_fit_exponent": HOME_REFERENCE_FIT_EXPONENT,
            "output_superellipse_exponent": HOME_SUPERELLIPSE_EXPONENT,
            "stroke_width_px": HOME_STROKE_WIDTH_PX,
            "render_scale": HOME_RENDER_SCALE,
            "sample_count": HOME_SAMPLE_COUNT,
        },
        "home_icons": {
            path: {
                "source_sha256": hashlib.sha256(source_component[path]).hexdigest(),
                "output_sha256": hashlib.sha256(output_component[path]).hexdigest(),
                "canvas": [HOME_CANVAS_SIZE, HOME_CANVAS_SIZE],
                "bounds": list(HOME_BOUNDS),
                "superellipse_exponent": HOME_SUPERELLIPSE_EXPONENT,
                "stroke_width_px": HOME_STROKE_WIDTH_PX,
            }
            for path in HOME_ICON_PATHS
        },
        "unchanged": {
            "app_icons_archive_sha256": hashlib.sha256(output["icons"]).hexdigest(),
            "preview_sha256": hashlib.sha256(output["preview/preview_icons_0.jpg"]).hexdigest(),
            "unchanged_navigation_png_count": len(UNCHANGED_NAV_PNG_PATHS),
            "unchanged_navigation_png_paths": sorted(UNCHANGED_NAV_PNG_PATHS),
            "unchanged_navigation_pngs_byte_identical": True,
        },
    }


def build_theme(
    source_path: Path,
    output_path: Path,
    expected_source_sha256: str | None = RELEASE_SHA256,
) -> dict[str, Any]:
    source_data = source_path.read_bytes()
    source_sha = hashlib.sha256(source_data).hexdigest()
    if expected_source_sha256 and source_sha != expected_source_sha256:
        raise ValueError(
            f"Wrong source MTZ: expected SHA-256 {expected_source_sha256}, got {source_sha}"
        )

    source = package_entries(source_data)
    if set(source) != {
        "description.xml", "icons", COMPONENT_NAME, "preview/preview_icons_0.jpg"
    }:
        raise ValueError("Source does not have the expected 1.0.29 MTZ layout")

    component, _ = rewrite_component(source[COMPONENT_NAME])
    rewritten_description = rewrite_description(source["description.xml"])

    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_buffer = io.BytesIO()
    with zipfile.ZipFile(io.BytesIO(source_data), "r") as source_archive:
        with zipfile.ZipFile(output_buffer, "w") as output_archive:
            output_archive.comment = source_archive.comment
            for item in source_archive.infolist():
                if item.is_dir():
                    output_archive.writestr(item, b"")
                    continue
                content = source_archive.read(item.filename)
                if item.filename == "description.xml":
                    content = rewritten_description
                elif item.filename == COMPONENT_NAME:
                    content = component
                output_archive.writestr(item, content)

    output_data = output_buffer.getvalue()
    manifest = validate_package(source_data, output_data)
    output_path.write_bytes(output_data)
    return manifest


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--manifest", type=Path, required=True)
    args = parser.parse_args()

    manifest = build_theme(args.source, args.output)
    args.manifest.parent.mkdir(parents=True, exist_ok=True)
    args.manifest.write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    print(json.dumps(manifest, indent=2))
    print(f"Built: {args.output} ({args.output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
