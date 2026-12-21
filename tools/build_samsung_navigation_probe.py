#!/usr/bin/env python3
"""Build Samsung-style navigation button assets into the One UI squircle MTZ."""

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

VERSION = "1.0.21"
COMPONENT = "com.android.systemui"
RESOURCE_DIR = "res/drawable-xxhdpi"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"

ICON_NAMES = (
    "ic_sysbar_back.png",
    "ic_sysbar_home.png",
    "ic_sysbar_recent.png",
    "ic_sysbar_back_darkmode.png",
    "ic_sysbar_back_ime.png",
    "ic_sysbar_back_ime_darkmode.png",
    "ic_sysbar_home_darkmode.png",
    "ic_sysbar_recent_darkmode.png",
)

SIZE = 72
SUPERSAMPLE = 4
LIGHT_COLOR = (255, 255, 255, 255)
DARK_COLOR = (32, 33, 36, 255)


def _draw_line(draw: ImageDraw.ImageDraw, points: list[tuple[int, int]], color: tuple[int, ...], width: int) -> None:
    """Draw a rounded stroke at supersampled resolution."""
    scaled = [(x * SUPERSAMPLE, y * SUPERSAMPLE) for x, y in points]
    stroke = width * SUPERSAMPLE
    draw.line(scaled, fill=color, width=stroke, joint="curve")
    radius = stroke // 2
    for x, y in (scaled[0], scaled[-1]):
        draw.ellipse((x - radius, y - radius, x + radius, y + radius), fill=color)


def make_navigation_icon(kind: str, color: tuple[int, int, int, int]) -> bytes:
    """Create one Samsung-style outline glyph in an Android xxhdpi 24dp canvas."""
    canvas_size = SIZE * SUPERSAMPLE
    image = Image.new("RGBA", (canvas_size, canvas_size), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)

    if kind in {"back", "back_ime"}:
        # Samsung's thin left-facing chevron.
        _draw_line(draw, [(43, 21), (28, 36), (43, 51)], color, 4)
    elif kind == "home":
        # The centered hollow Home ring.
        stroke = 4 * SUPERSAMPLE
        draw.ellipse(
            (24 * SUPERSAMPLE, 24 * SUPERSAMPLE, 48 * SUPERSAMPLE, 48 * SUPERSAMPLE),
            outline=color,
            width=stroke,
        )
    elif kind == "recent":
        # Three narrow vertical strokes with softly rounded ends.
        for x in (24, 36, 48):
            _draw_line(draw, [(x, 23), (x, 49)], color, 4)
    else:
        raise ValueError(f"Unknown navigation icon: {kind}")

    image = image.resize((SIZE, SIZE), Image.Resampling.LANCZOS)
    stream = io.BytesIO()
    image.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def make_component() -> bytes:
    """Build the sparse SystemUI theme component with light/dark and IME assets."""
    assets = {
        "ic_sysbar_back.png": make_navigation_icon("back", LIGHT_COLOR),
        "ic_sysbar_home.png": make_navigation_icon("home", LIGHT_COLOR),
        "ic_sysbar_recent.png": make_navigation_icon("recent", LIGHT_COLOR),
        "ic_sysbar_back_darkmode.png": make_navigation_icon("back", DARK_COLOR),
        "ic_sysbar_back_ime.png": make_navigation_icon("back_ime", LIGHT_COLOR),
        "ic_sysbar_back_ime_darkmode.png": make_navigation_icon("back_ime", DARK_COLOR),
        "ic_sysbar_home_darkmode.png": make_navigation_icon("home", DARK_COLOR),
        "ic_sysbar_recent_darkmode.png": make_navigation_icon("recent", DARK_COLOR),
    }

    stream = io.BytesIO()
    with zipfile.ZipFile(stream, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as component:
        for name in sorted(assets):
            component.writestr(f"{RESOURCE_DIR}/{name}", assets[name])
    return stream.getvalue()


def make_preview() -> bytes:
    """Render a small reference strip for the generated three-button style."""
    width, height = 540, 128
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
    """Bump the theme version while leaving the rest of its metadata intact."""
    text = source.decode("utf-8")
    old_version = "<version><![CDATA[1.0.20]]></version>"
    if text.count(old_version) != 1:
        raise ValueError("Expected exactly one 1.0.20 version field")
    text = text.replace(old_version, f"<version><![CDATA[{VERSION}]]></version>")

    replacements = (
        (
            "One UI squircle; rounded three-pixel alpha padding before content fit.",
            "One UI squircle with Samsung-style navigation buttons.",
        ),
        (
            "Squircle One UI; folga alfa arredondada de três pixels antes do ajuste.",
            "Squircle One UI com botões de navegação no estilo Samsung.",
        ),
        (
            "One UI squircle with rounded three-pixel alpha-bound padding before per-icon fitting.",
            "One UI squircle with Samsung-style Back, Home and Recents buttons.",
        ),
    )
    for old, new in replacements:
        if text.count(old) != 1:
            raise ValueError(f"Unexpected baseline description text: {old}")
        text = text.replace(old, new)

    return text.encode("utf-8")


def build_theme(output: Path, preview_output: Path | None = None) -> Path:
    """Extend the validated 1.0.20 package with only the SystemUI button component."""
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
    """Validate the theme package, preserved icon fit and SystemUI resources."""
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
            expected_assets = {f"{RESOURCE_DIR}/{name}" for name in ICON_NAMES}
            if set(component.namelist()) != expected_assets:
                raise ValueError("Unexpected SystemUI navigation asset set")

            for asset in ICON_NAMES:
                with Image.open(io.BytesIO(component.read(f"{RESOURCE_DIR}/{asset}"))) as image:
                    if image.size != (SIZE, SIZE) or image.mode != "RGBA":
                        raise ValueError(f"Unexpected navigation image format: {asset}")
                    if image.getpixel((0, 0))[3] != 0:
                        raise ValueError(f"Navigation image corner must remain transparent: {asset}")
                    if image.getchannel("A").getbbox() is None:
                        raise ValueError(f"Navigation image is empty: {asset}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("dist/samsung-squircle-1.0.21-samsung-navigation.mtz"),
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
