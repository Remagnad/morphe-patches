#!/usr/bin/env python3
"""Build Samsung-style navigation buttons with native SystemUI spacing."""

from __future__ import annotations

import argparse
import hashlib
import io
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image, ImageDraw

try:
    from .build_content_aware_fit_probe import build_probe as build_icon_fit
except ImportError:
    from build_content_aware_fit_probe import build_probe as build_icon_fit

VERSION = "1.0.33"
COMPONENT = "com.android.systemui"
RESOURCE_DIR = "res/drawable-xxhdpi"
NIGHT_MODE_DIR = "nightmode/res/drawable-xxhdpi"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"

ICON_NAMES = (
    "ic_sysbar_back.png",
    "ic_sysbar_home.png",
    "ic_sysbar_recent.png",
    "ic_sysbar_back_darkmode.png",
    "ic_sysbar_home_darkmode.png",
    "ic_sysbar_recent_darkmode.png",
)

SIZE = 120
SUPERSAMPLE = 4
LIGHT_COLOR = (255, 255, 255, 204)
DARK_COLOR = (0, 0, 0, 229)
SYSTEMUI_VALUES_PATH = "theme_values.xml"
NAVIGATION_LAYOUTS = {
    "config_navBarLayout": "left[.18W],recent[1WC];home;back[1WC],right[.18W]",
    "config_navBarLayout_left": "left[.18W],recent[1WC];home;back[1WC],right[.18W]",
    "config_navBarLayout_right": "left[.18W],recent[1WC];home;back[1WC],right[.18W]",
    "config_navBarLayout_reverse": "left[.18W],back[1WC];home;recent[1WC],right[.18W]",
    "config_navBarLayout_reverse_left": "left[.18W],back[1WC];home;recent[1WC],right[.18W]",
    "config_navBarLayout_reverse_right": "left[.18W],back[1WC];home;recent[1WC],right[.18W]"
}


def _draw_line(
    draw: ImageDraw.ImageDraw,
    points: list[tuple[int, int]],
    color: tuple[int, int, int, int],
    width: int,
) -> None:
    """Draw a rounded, antialiased stroke at supersampled resolution."""
    scaled = [(x * SUPERSAMPLE, y * SUPERSAMPLE) for x, y in points]
    stroke = width * SUPERSAMPLE
    draw.line(scaled, fill=color, width=stroke, joint="curve")
    radius = stroke // 2
    for x, y in (scaled[0], scaled[-1]):
        draw.ellipse((x - radius, y - radius, x + radius, y + radius), fill=color)


def make_navigation_icon(kind: str, color: tuple[int, int, int, int]) -> bytes:
    """Create a 52 px-high glyph on the unchanged 120 px canvas."""
    canvas_size = SIZE * SUPERSAMPLE
    image = Image.new("RGBA", (canvas_size, canvas_size), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)

    if kind == "back":
        # Center the chevron horizontally within its existing PNG canvas.
        _draw_line(draw, [(70, 37), (49, 60), (70, 83)], color, 6)
    elif kind == "home":
        # Keep Home centered and retain the rounded-square One UI shape.
        draw.rounded_rectangle(
            (34 * SUPERSAMPLE, 34 * SUPERSAMPLE, 86 * SUPERSAMPLE, 86 * SUPERSAMPLE),
            radius=14 * SUPERSAMPLE,
            outline=color,
            width=6 * SUPERSAMPLE,
        )
    elif kind == "recent":
        # Center the three Recents strokes as a group in the PNG canvas.
        for x in (34, 57, 80):
            draw.rectangle(
                (
                    x * SUPERSAMPLE,
                    34 * SUPERSAMPLE,
                    (x + 6) * SUPERSAMPLE - 1,
                    86 * SUPERSAMPLE - 1,
                ),
                fill=color,
            )
    else:
        raise ValueError(f"Unknown navigation icon: {kind}")

    image = image.resize((SIZE, SIZE), Image.Resampling.BILINEAR)
    stream = io.BytesIO()
    image.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def make_theme_values() -> bytes:
    """Write the weighted navigation layouts in Xiaomi's theme-values format."""
    xml = """<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<MIUI_Theme_Values>
    <string name="config_navBarLayout">left[.18W],recent[1WC];home;back[1WC],right[.18W]</string>
    <string name="config_navBarLayout_left">left[.18W],recent[1WC];home;back[1WC],right[.18W]</string>
    <string name="config_navBarLayout_right">left[.18W],recent[1WC];home;back[1WC],right[.18W]</string>
    <string name="config_navBarLayout_reverse">left[.18W],back[1WC];home;recent[1WC],right[.18W]</string>
    <string name="config_navBarLayout_reverse_left">left[.18W],back[1WC];home;recent[1WC],right[.18W]</string>
    <string name="config_navBarLayout_reverse_right">left[.18W],back[1WC];home;recent[1WC],right[.18W]</string>
</MIUI_Theme_Values>
"""
    return xml.encode("utf-8")


def make_component() -> bytes:
    """Write all six button resources in both normal and night-mode directories."""
    assets = {
        "ic_sysbar_back.png": make_navigation_icon("back", LIGHT_COLOR),
        "ic_sysbar_home.png": make_navigation_icon("home", LIGHT_COLOR),
        "ic_sysbar_recent.png": make_navigation_icon("recent", LIGHT_COLOR),
        "ic_sysbar_back_darkmode.png": make_navigation_icon("back", DARK_COLOR),
        "ic_sysbar_home_darkmode.png": make_navigation_icon("home", DARK_COLOR),
        "ic_sysbar_recent_darkmode.png": make_navigation_icon("recent", DARK_COLOR),
    }

    stream = io.BytesIO()
    with zipfile.ZipFile(stream, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as component:
        for directory in (RESOURCE_DIR, NIGHT_MODE_DIR):
            for name in sorted(assets):
                component.writestr(f"{directory}/{name}", assets[name])
        component.writestr(SYSTEMUI_VALUES_PATH, make_theme_values())
    return stream.getvalue()


def make_preview() -> bytes:
    """Render the unchanged glyphs in the widened navigation-key positions."""
    width, height = 540, 160
    image = Image.new("RGBA", (width, height), (24, 25, 27, 255))
    order = ("recent", "home", "back")
    centers = (90, 270, 450)
    for kind, center in zip(order, centers):
        icon_data = make_navigation_icon(kind, LIGHT_COLOR)
        icon = Image.open(io.BytesIO(icon_data)).convert("RGBA")
        image.alpha_composite(icon, (center - SIZE // 2, (height - SIZE) // 2))
    stream = io.BytesIO()
    image.convert("RGB").save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def rewrite_description(source: bytes) -> bytes:
    """Bump the theme version while preserving its remaining metadata."""
    root = ET.fromstring(source)
    version = root.find("version")
    if version is None or version.text != "1.0.20":
        raise ValueError("Expected a 1.0.20 baseline theme")
    version.text = VERSION

    description = root.find("description")
    if description is None:
        raise ValueError("Missing main theme description")
    description.text = "One UI squircle with a subtle increase in native spacing between Samsung-style navigation buttons."

    descriptions = root.find("descriptions")
    if descriptions is None:
        raise ValueError("Missing localized theme descriptions")
    localized = {
        "en_US": "One UI squircle with subtly increased native spacing between Back, Home and Recents.",
        "pt_BR": "Squircle One UI com um pequeno aumento no espaçamento nativo dos botões de navegação.",
    }
    for item in descriptions.findall("description"):
        locale = item.attrib.get("locale")
        if locale in localized:
            item.text = localized[locale]

    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def build_theme(output: Path, preview_output: Path | None = None) -> Path:
    """Extend the tested icon package with weighted SystemUI navigation layouts."""
    output.parent.mkdir(parents=True, exist_ok=True)
    baseline = output.parent / ".samsung-squircle-1.0.20-baseline.mtz"
    build_icon_fit(baseline)
    try:
        with zipfile.ZipFile(baseline, "r") as source:
            expected = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
            if set(source.namelist()) != expected:
                raise ValueError("Unexpected 1.0.20 baseline package structure")
            description = rewrite_description(source.read("description.xml"))
            icons = source.read("icons")
            original_preview = source.read("preview/preview_icons_0.jpg")

        component = make_component()
        with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as package:
            package.writestr("description.xml", description)
            package.writestr("icons", icons)
            package.writestr(COMPONENT, component)
            package.writestr("preview/preview_icons_0.jpg", original_preview)

        if preview_output is not None:
            preview_output.parent.mkdir(parents=True, exist_ok=True)
            preview_output.write_bytes(make_preview())

        validate_theme(output)
        return output
    finally:
        baseline.unlink(missing_ok=True)


def validate_theme(path: Path) -> None:
    """Validate the icon pipeline, optical size and both HyperOS 3 resource trees."""
    with zipfile.ZipFile(path, "r") as package:
        expected_root = {"description.xml", "icons", COMPONENT, "preview/preview_icons_0.jpg"}
        if set(package.namelist()) != expected_root:
            raise ValueError("Unexpected MTZ root entries")

        metadata = ET.fromstring(package.read("description.xml"))
        if metadata.findtext("version") != VERSION or metadata.findtext("uiVersion") != "17":
            raise ValueError("Unexpected theme metadata")

        with zipfile.ZipFile(io.BytesIO(package.read("icons")), "r") as icons:
            mask = icons.read("res/drawable-xxhdpi/icon_mask.png")
            if hashlib.sha256(mask).hexdigest() != BASELINE_MASK_SHA256:
                raise ValueError("The One UI squircle mask must remain byte-identical")

            transform = ET.fromstring(icons.read("transform_config.xml"))
            params = {
                item.attrib.get("name"): item.attrib.get("value")
                for item in transform.findall("IconFilters/Filter[@name='Convolution']/Param")
            }
            if params != {
                "Matrix": "1,1,1,1,1,1,1,1,1",
                "Divisor": "9",
                "RepeatCount": "3",
                "Channel": "A",
            }:
                raise ValueError("The tested 1.0.20 alpha-fit stage changed")

        with zipfile.ZipFile(io.BytesIO(package.read(COMPONENT)), "r") as component:
            expected_assets = {
                f"{directory}/{name}"
                for directory in (RESOURCE_DIR, NIGHT_MODE_DIR)
                for name in ICON_NAMES
            }
            expected_assets.add(SYSTEMUI_VALUES_PATH)
            if set(component.namelist()) != expected_assets:
                raise ValueError("SystemUI must contain six buttons, one navigation theme-values file, and no extra resources")

            for directory in (RESOURCE_DIR, NIGHT_MODE_DIR):
                for asset in ICON_NAMES:
                    with Image.open(io.BytesIO(component.read(f"{directory}/{asset}"))) as image:
                        if image.size != (SIZE, SIZE) or image.mode != "RGBA":
                            raise ValueError(f"Unexpected navigation image format: {directory}/{asset}")
                        alpha = image.getchannel("A")
                        if image.getpixel((0, 0))[3] != 0 or alpha.getbbox() is None:
                            raise ValueError(f"Invalid transparent navigation image: {directory}/{asset}")
                        expected_alpha = 229 if "_darkmode" in asset else 204
                        if alpha.getextrema()[1] != expected_alpha:
                            raise ValueError(f"Unexpected icon opacity: {directory}/{asset}")

            for asset in ICON_NAMES:
                normal = component.read(f"{RESOURCE_DIR}/{asset}")
                night = component.read(f"{NIGHT_MODE_DIR}/{asset}")
                if normal != night:
                    raise ValueError(f"Normal and night-mode resources differ: {asset}")

            values = ET.fromstring(component.read(SYSTEMUI_VALUES_PATH))
            if values.tag != "MIUI_Theme_Values" or values.attrib:
                raise ValueError("SystemUI theme-values must use the plain catalog root")
            layouts = {}
            for item in values:
                if item.tag != "string" or set(item.attrib) != {"name"}:
                    raise ValueError("SystemUI layout overrides must be named string resources")
                name = item.attrib["name"]
                if name in layouts:
                    raise ValueError(f"Duplicate navigation layout resource: {name}")
                layouts[name] = (item.text or "").strip()
            if layouts != NAVIGATION_LAYOUTS:
                raise ValueError("Unexpected weighted navigation layout overrides")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("dist/samsung-squircle-1.0.33-minor-spacing.mtz"),
    )
    parser.add_argument(
        "--preview-output",
        type=Path,
        default=Path("dist/samsung-navigation-preview.png"),
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    output = build_theme(args.output, args.preview_output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")
    print(f"Navigation preview: {args.preview_output}")


if __name__ == "__main__":
    main()
