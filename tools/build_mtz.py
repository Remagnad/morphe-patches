#!/usr/bin/env python3
"""Build a Xiaomi MTZ with the exact One UI Home squircle contour."""

from __future__ import annotations

import argparse
import io
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image, ImageDraw, ImageFont

THEME_TITLE = "Samsung Squircle"
THEME_AUTHOR = "Remagnad"
THEME_VERSION = "1.0.8"

MASK_SIZE = 432
SUPERSAMPLE = 4
CURVE_SAMPLES = 512
DENSITY_PATH = "res/drawable-xxhdpi"
MASK_ENTRY = f"{DENSITY_PATH}/icon_mask.png"
BACKGROUND_ENTRY = f"{DENSITY_PATH}/icon_background.png"
PATTERN_ENTRY = f"{DENSITY_PATH}/icon_pattern.png"
BORDER_ENTRY = f"{DENSITY_PATH}/icon_border.png"

# Direct translation of IconShape.maskPath() in the One UI Home patch.
# Coordinates are normalized to 0..100; the original 1% inset is preserved.
ONE_UI_MASK_PATH = (
    "M99 50"
    "C99 6.935 77.063 1 50 1"
    "C22.935 1 1 6.935 1 50"
    "C1 93.063 22.935 99 50 99"
    "C77.063 99 99 93.063 99 50"
    "Z"
)

# Cubic control points from the same four Path.cubicTo() calls.
ONE_UI_CURVES = (
    ((99.0, 50.0), (99.0, 6.935), (77.063, 1.0), (50.0, 1.0)),
    ((50.0, 1.0), (22.935, 1.0), (1.0, 6.935), (1.0, 50.0)),
    ((1.0, 50.0), (1.0, 93.063), (22.935, 99.0), (50.0, 99.0)),
    ((50.0, 99.0), (77.063, 99.0), (99.0, 93.063), (99.0, 50.0)),
)

EXPECTED_CONFIGS = {
    "SupportLayerIcon": "false",
    "UseDynamicIcon": "true",
    "ConfigIconMask": ONE_UI_MASK_PATH,
}

# Crop the source artwork symmetrically, then map it to the full target.
# This gives an 8% zoom while keeping all coordinates within 0..90.
EXPECTED_POINTS_MAPPING = (
    {"fromX": "3.333333", "fromY": "3.333333", "toX": "0.0", "toY": "0.0"},
    {"fromX": "3.333333", "fromY": "86.666667", "toX": "0.0", "toY": "90.0"},
    {"fromX": "86.666667", "fromY": "86.666667", "toX": "90.0", "toY": "90.0"},
    {"fromX": "86.666667", "fromY": "3.333333", "toX": "90.0", "toY": "0.0"},
)


def cubic_point(
    p0: tuple[float, float],
    p1: tuple[float, float],
    p2: tuple[float, float],
    p3: tuple[float, float],
    t: float,
) -> tuple[float, float]:
    """Evaluate one cubic Bézier segment."""
    inverse = 1.0 - t
    a = inverse * inverse * inverse
    b = 3.0 * inverse * inverse * t
    c = 3.0 * inverse * t * t
    d = t * t * t
    return (
        a * p0[0] + b * p1[0] + c * p2[0] + d * p3[0],
        a * p0[1] + b * p1[1] + c * p2[1] + d * p3[1],
    )


def one_ui_contour(samples: int = CURVE_SAMPLES) -> list[tuple[float, float]]:
    """Sample the same four cubic curves that the One UI launcher clips with."""
    if samples < 16:
        raise ValueError("At least 16 samples per curve are required")

    points: list[tuple[float, float]] = []
    for p0, p1, p2, p3 in ONE_UI_CURVES:
        for index in range(samples):
            points.append(cubic_point(p0, p1, p2, p3, index / samples))
    return points


def make_mask_png(size: int = MASK_SIZE) -> bytes:
    """Rasterize the One UI Bézier mask as a pure alpha cut-out."""
    if size < 64:
        raise ValueError("Mask size must be at least 64 pixels")

    large_size = size * SUPERSAMPLE
    scale = (large_size - 1) / 100.0
    polygon = [(x * scale, y * scale) for x, y in one_ui_contour()]

    alpha = Image.new("L", (large_size, large_size), 0)
    ImageDraw.Draw(alpha).polygon(polygon, fill=255)
    alpha = alpha.resize((size, size), Image.Resampling.LANCZOS)

    mask = Image.new("RGBA", (size, size), (255, 255, 255, 0))
    mask.putalpha(alpha)
    stream = io.BytesIO()
    mask.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def make_transparent_png(size: int = MASK_SIZE) -> bytes:
    """Write an empty layer so HyperOS cannot fall back to a default plate."""
    image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    stream = io.BytesIO()
    image.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def make_config_path() -> str:
    """Return the exact cubic path used by One UI Home."""
    return ONE_UI_MASK_PATH


def make_transform_config() -> bytes:
    """Keep the exact One UI mask and zoom the mapped artwork by 8 percent."""
    xml = f"""<?xml version="1.0" encoding="UTF-8"?>
<IconTransform>
    <Config name="SupportLayerIcon" value="false"/>
    <Config name="UseDynamicIcon" value="true"/>
    <Config name="ConfigIconMask" value="{make_config_path()}"/>
    <PointsMapping>
        <Point fromX="3.333333" fromY="3.333333" toX="0.0" toY="0.0"/>
        <Point fromX="3.333333" fromY="86.666667" toX="0.0" toY="90.0"/>
        <Point fromX="86.666667" fromY="86.666667" toX="90.0" toY="90.0"/>
        <Point fromX="86.666667" fromY="3.333333" toX="90.0" toY="0.0"/>
    </PointsMapping>
</IconTransform>
"""
    return xml.encode("utf-8")


def make_description() -> bytes:
    """Use current V17 Xiaomi theme metadata."""
    xml = f"""<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<theme>
    <version><![CDATA[{THEME_VERSION}]]></version>
    <uiVersion>17</uiVersion>
    <author><![CDATA[{THEME_AUTHOR}]]></author>
    <designer><![CDATA[{THEME_AUTHOR}]]></designer>
    <title><![CDATA[{THEME_TITLE}]]></title>
    <description><![CDATA[Exact One UI Home squircle contour with an experimental 8% icon artwork zoom.]]></description>
    <authors>
        <author locale="en_US"><![CDATA[{THEME_AUTHOR}]]></author>
        <author locale="pt_BR"><![CDATA[{THEME_AUTHOR}]]></author>
    </authors>
    <designers>
        <designer locale="en_US"><![CDATA[{THEME_AUTHOR}]]></designer>
        <designer locale="pt_BR"><![CDATA[{THEME_AUTHOR}]]></designer>
    </designers>
    <titles>
        <title locale="en_US"><![CDATA[{THEME_TITLE}]]></title>
        <title locale="pt_BR"><![CDATA[{THEME_TITLE}]]></title>
    </titles>
    <descriptions>
        <description locale="en_US"><![CDATA[Exact One UI squircle mask with an experimental 8% artwork zoom.]]></description>
        <description locale="pt_BR"><![CDATA[Mascara squircle exata do One UI com ampliação experimental de 8% da arte.]]></description>
    </descriptions>
    <miuiAdapterVersion/>
</theme>
"""
    return xml.encode("utf-8")


def make_preview() -> bytes:
    """Create a card preview using the same mask; it is not a theme layer."""
    width, height = 960, 540
    preview = Image.new("RGB", (width, height), "#111827")
    draw = ImageDraw.Draw(preview)
    font = ImageFont.load_default()
    draw.text((48, 42), "EXACT ONE UI HOME ICON SHAPE", fill="#f9fafb", font=font)
    draw.text((48, 72), "Exact One UI squircle • experimental 8% artwork zoom", fill="#9ca3af", font=font)

    colors = ["#2563eb", "#16a34a", "#9333ea", "#ea580c"]
    labels = ["PHONE", "FILES", "CAMERA", "SETTINGS"]
    tile_size = 152
    gap = 52
    start_x = (width - (4 * tile_size + 3 * gap)) // 2
    tile_y = 180
    mask = Image.open(io.BytesIO(make_mask_png(tile_size))).convert("RGBA").getchannel("A")

    for index, color in enumerate(colors):
        x = start_x + index * (tile_size + gap)
        tile = Image.new("RGBA", (tile_size, tile_size), color)
        tile.putalpha(mask)
        preview.paste(tile, (x, tile_y), tile)
        label_width = draw.textbbox((0, 0), labels[index], font=font)[2]
        draw.text(
            (x + (tile_size - label_width) / 2, tile_y + tile_size + 24),
            labels[index],
            fill="#d1d5db",
            font=font,
        )

    draw.text(
        (48, height - 48),
        "One UI Bézier squircle • 8% artwork zoom test",
        fill="#9ca3af",
        font=font,
    )
    stream = io.BytesIO()
    preview.save(stream, format="JPEG", quality=90, optimize=True)
    return stream.getvalue()


def validate_transform_config(data: bytes) -> None:
    root = ET.fromstring(data)
    if root.tag != "IconTransform":
        raise ValueError("Unexpected transform_config root")

    configs: dict[str, str] = {}
    mapping: list[dict[str, str]] = []
    mapping_count = 0

    for child in root:
        if child.tag == "Config":
            if set(child.attrib) != {"name", "value"}:
                raise ValueError(f"Unexpected Config attributes: {child.attrib}")
            name = child.attrib["name"]
            if name in configs:
                raise ValueError(f"Duplicate Config entry: {name}")
            configs[name] = child.attrib["value"]
        elif child.tag == "PointsMapping":
            mapping_count += 1
            if child.attrib:
                raise ValueError("PointsMapping must not have attributes")
            for point in child:
                if point.tag != "Point" or set(point.attrib) != {
                    "fromX", "fromY", "toX", "toY"
                }:
                    raise ValueError("Unexpected PointsMapping entry")
                mapping.append(point.attrib)
        else:
            raise ValueError(f"Unexpected transform element: {child.tag}")

    if configs != EXPECTED_CONFIGS:
        raise ValueError(f"Icon transform contract differs: {configs}")
    if mapping_count != 1 or tuple(mapping) != EXPECTED_POINTS_MAPPING:
        raise ValueError(f"Unexpected content mapping: {mapping}")

    if not ONE_UI_MASK_PATH.startswith("M99 50C99 6.935"):
        raise ValueError("The One UI mask must start at the right midpoint")
    if ONE_UI_MASK_PATH.count("C") != 4 or ONE_UI_MASK_PATH.count("Z") != 1:
        raise ValueError("The One UI mask must contain four cubic curves and one close command")


def validate_mtz(path: Path) -> None:
    with zipfile.ZipFile(path) as mtz:
        names = set(mtz.namelist())
        required = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
        if names != required:
            raise ValueError(f"Unexpected MTZ root entries: {sorted(names)}")

        description = mtz.read("description.xml")
        if (
            b"<theme>" not in description
            or b"<uiVersion>17</uiVersion>" not in description
            or f"<version><![CDATA[{THEME_VERSION}]]></version>".encode() not in description
        ):
            raise ValueError("description.xml has an unexpected format or version")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
            required_layers = {
                "transform_config.xml",
                MASK_ENTRY,
                BACKGROUND_ENTRY,
                PATTERN_ENTRY,
                BORDER_ENTRY,
            }
            if set(icons.namelist()) != required_layers:
                raise ValueError(f"Unexpected icon archive entries: {sorted(icons.namelist())}")

            validate_transform_config(icons.read("transform_config.xml"))

            with Image.open(io.BytesIO(icons.read(MASK_ENTRY))) as mask:
                if mask.size != (MASK_SIZE, MASK_SIZE):
                    raise ValueError(f"Unexpected mask size: {mask.size}")
                alpha = mask.getchannel("A")
                if alpha.getpixel((MASK_SIZE // 2, MASK_SIZE // 2)) < 250:
                    raise ValueError("The mask centre must be opaque")
                if alpha.getpixel((0, 0)) > 8:
                    raise ValueError("The mask corners must be transparent")
                midpoint = MASK_SIZE // 2
                if alpha.getpixel((midpoint, 0)) > 8 or alpha.getpixel((0, midpoint)) > 8:
                    raise ValueError("The One UI mask must preserve its 1% inset")

            for layer in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(layer))) as image:
                    if image.size != (MASK_SIZE, MASK_SIZE):
                        raise ValueError(f"Unexpected layer size in {layer}")
                    if image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"{layer} must be fully transparent")


def build_mtz(output: Path) -> Path:
    output.parent.mkdir(parents=True, exist_ok=True)
    icons_buffer = io.BytesIO()
    with zipfile.ZipFile(icons_buffer, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as icons:
        icons.writestr("transform_config.xml", make_transform_config())
        icons.writestr(MASK_ENTRY, make_mask_png())
        transparent_layer = make_transparent_png()
        icons.writestr(BACKGROUND_ENTRY, transparent_layer)
        icons.writestr(PATTERN_ENTRY, transparent_layer)
        icons.writestr(BORDER_ENTRY, transparent_layer)

    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as mtz:
        mtz.writestr("description.xml", make_description())
        mtz.writestr("icons", icons_buffer.getvalue())
        mtz.writestr("preview/preview_icons_0.jpg", make_preview())

    validate_mtz(output)
    return output


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=Path("dist/samsung-squircle.mtz"))
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    output = build_mtz(args.output)
    print(f"Built and validated: {output}")
    print(f"Size: {output.stat().st_size:,} bytes")


if __name__ == "__main__":
    main()
