#!/usr/bin/env python3
"""Build a mask-only Xiaomi MTZ using the proven HyperOS mask format."""

from __future__ import annotations

import argparse
import io
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image, ImageDraw, ImageFont

MASK_SIZE = 400
MASK_CORNER_RADIUS = 109.9
MASK_SUPERSAMPLE = 8
THEME_TITLE = "Samsung Squircle"
THEME_AUTHOR = "Remagnad"
DENSITY_PATH = "res/drawable-xxhdpi"
MASK_ENTRY = f"{DENSITY_PATH}/icon_mask.png"

# Cubic Bézier contour copied from the working theme's ConfigIconMask.
CONFIG_ICON_MASK = (
    "M96.4286 62.2772"
    "C96.4286 72.1118 96.4286 77.029 94.7547 82.3225"
    "C92.6512 88.1016 88.0988 92.654 82.3196 94.7576"
    "C77.6553 96.2326 73.278 96.4076 65.575 96.4284"
    "H50H34.425"
    "C26.722 96.4076 22.3446 96.2326 17.6803 94.7576"
    "C11.9012 92.654 7.34879 88.1016 5.24522 82.3225"
    "C3.57141 77.029 3.57141 72.1118 3.57141 62.2772"
    "V49.9999V37.7225"
    "C3.57141 27.888 3.57141 22.9707 5.24522 17.6772"
    "C7.34879 11.8981 11.9012 7.34569 17.6803 5.24212"
    "C22.3446 3.76712 26.722 3.59212 34.425 3.57129"
    "H50H65.575"
    "C73.278 3.59212 77.6553 3.76712 82.3196 5.24212"
    "C88.0988 7.34569 92.6512 11.8981 94.7547 17.6772"
    "C96.4286 22.9707 96.4286 27.888 96.4286 37.7225"
    "V49.9999V62.2772Z"
)

# Keep the working theme's source-to-target mapping, including its slight
# asymmetry at the lower-right point. Scale is applied around coordinate 45.
SOURCE_TO_TARGET_POINTS = (
    ("0.0", "0.0", -4.9, -4.9),
    ("0.0", "90.0", -4.9, 94.9),
    ("90.0", "90.0", 93.0, 94.9),
    ("90.0", "0.0", 94.9, -4.9),
)


def _fmt(value: float) -> str:
    return f"{value:.3f}".rstrip("0").rstrip(".")


def make_mask_png() -> bytes:
    """Recreate the reference's black rounded-square silhouette with alpha corners."""
    large_size = MASK_SIZE * MASK_SUPERSAMPLE
    alpha = Image.new("L", (large_size, large_size), 0)
    ImageDraw.Draw(alpha).rounded_rectangle(
        (0, 0, large_size - 1, large_size - 1),
        radius=round(MASK_CORNER_RADIUS * MASK_SUPERSAMPLE),
        fill=255,
    )
    alpha = alpha.resize((MASK_SIZE, MASK_SIZE), Image.Resampling.LANCZOS)

    mask = Image.new("RGBA", (MASK_SIZE, MASK_SIZE), (0, 0, 0, 0))
    mask.putalpha(alpha)
    stream = io.BytesIO()
    mask.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def expected_mapping(content_scale: float) -> list[tuple[str, str, str, str]]:
    if not 0.5 <= content_scale <= 1.2:
        raise ValueError("content-scale must be between 0.5 and 1.2")

    result = []
    for from_x, from_y, target_x, target_y in SOURCE_TO_TARGET_POINTS:
        if content_scale == 1.0:
            to_x, to_y = _fmt(target_x), _fmt(target_y)
            if target_x == 93.0:
                to_x = "93.0"
        else:
            to_x = _fmt(45.0 + (target_x - 45.0) * content_scale)
            to_y = _fmt(45.0 + (target_y - 45.0) * content_scale)
        result.append((from_x, from_y, to_x, to_y))
    return result


def make_transform_config(content_scale: float) -> bytes:
    points = [
        f'        <Point fromX="{from_x}" fromY="{from_y}" '
        f'toX="{to_x}" toY="{to_y}" />'
        for from_x, from_y, to_x, to_y in expected_mapping(content_scale)
    ]

    xml = f"""<?xml version="1.0" encoding="UTF-8"?>
<IconTransform>
    <PointsMapping>
{chr(10).join(points)}
    </PointsMapping>
    <Config name="SupportLayerIcon" value="false"/>
    <Config name="ConfigIconMask" weight="0" value="{CONFIG_ICON_MASK}"/>
</IconTransform>
"""
    return xml.encode("utf-8")


def make_description() -> bytes:
    """Use the current V17 theme metadata format from the working reference."""
    xml = f"""<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<theme>
    <version><![CDATA[1.0.4]]></version>
    <uiVersion>17</uiVersion>
    <author><![CDATA[{THEME_AUTHOR}]]></author>
    <designer><![CDATA[{THEME_AUTHOR}]]></designer>
    <title><![CDATA[{THEME_TITLE}]]></title>
    <description><![CDATA[Samsung One UI-inspired global icon shape. Original app artwork is preserved.]]></description>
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
        <description locale="en_US"><![CDATA[Samsung One UI-inspired global icon shape. Original app artwork is preserved.]]></description>
        <description locale="pt_BR"><![CDATA[Formato global de ícones inspirado na One UI da Samsung. Mantém a arte original dos aplicativos.]]></description>
    </descriptions>
    <miuiAdapterVersion/>
</theme>
"""
    return xml.encode("utf-8")


def make_preview() -> bytes:
    width, height = 960, 540
    preview = Image.new("RGB", (width, height), "#111827")
    draw = ImageDraw.Draw(preview)
    font = ImageFont.load_default()
    draw.text((48, 42), "SAMSUNG ONE UI-STYLE MASK", fill="#f9fafb", font=font)
    draw.text((48, 72), "Reference HyperOS transform • no icon artwork replacement", fill="#9ca3af", font=font)

    colors = ["#2563eb", "#16a34a", "#9333ea", "#ea580c"]
    labels = ["PHONE", "FILES", "CAMERA", "SETTINGS"]
    tile_size = 152
    gap = 52
    start_x = (width - (4 * tile_size + 3 * gap)) // 2
    tile_y = 180

    with Image.open(io.BytesIO(make_mask_png())) as mask_image:
        mask = mask_image.convert("RGBA").getchannel("A").resize(
            (tile_size, tile_size), Image.Resampling.LANCZOS
        )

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

    footer = "Mask only • Reference geometry • No gradient, border or app icons"
    draw.text((48, height - 48), footer, fill="#9ca3af", font=font)
    stream = io.BytesIO()
    preview.save(stream, format="JPEG", quality=90, optimize=True)
    return stream.getvalue()


def build_mtz(output: Path, content_scale: float = 1.0) -> Path:
    output.parent.mkdir(parents=True, exist_ok=True)

    icons_buffer = io.BytesIO()
    with zipfile.ZipFile(icons_buffer, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as icons:
        icons.writestr("transform_config.xml", make_transform_config(content_scale))
        icons.writestr(MASK_ENTRY, make_mask_png())

    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as mtz:
        mtz.writestr("description.xml", make_description())
        mtz.writestr("icons", icons_buffer.getvalue())
        mtz.writestr("preview/preview_icons_0.jpg", make_preview())

    validate_mtz(output, content_scale)
    return output


def validate_mask(data: bytes) -> None:
    with Image.open(io.BytesIO(data)) as source:
        image = source.convert("RGBA")
        if image.size != (MASK_SIZE, MASK_SIZE):
            raise ValueError(f"Unexpected reference mask size: {image.size}")
        alpha = image.getchannel("A")
        if alpha.getpixel((MASK_SIZE // 2, MASK_SIZE // 2)) < 250:
            raise ValueError("The mask centre must be opaque")
        if any(alpha.getpixel(point) > 8 for point in ((0, 0), (0, MASK_SIZE - 1), (MASK_SIZE - 1, 0), (MASK_SIZE - 1, MASK_SIZE - 1))):
            raise ValueError("The mask corners must be transparent")

        pixels = image.load()
        for y in range(MASK_SIZE):
            for x in range(MASK_SIZE):
                red, green, blue, pixel_alpha = pixels[x, y]
                if pixel_alpha and (red, green, blue) != (0, 0, 0):
                    raise ValueError("The mask must use black RGB values, not a white overlay")


def validate_transform_config(data: bytes, content_scale: float = 1.0) -> None:
    root = ET.fromstring(data)
    if root.tag != "IconTransform":
        raise ValueError("Unexpected transform_config root")
    configs = {
        node.attrib.get("name"): node.attrib
        for node in root.iter("Config")
    }
    if configs.get("SupportLayerIcon", {}).get("value") != "false":
        raise ValueError("SupportLayerIcon must remain false")
    if "UseDynamicIcon" in configs:
        raise ValueError("Do not add UseDynamicIcon; the working reference omits it")
    mask_config = configs.get("ConfigIconMask", {})
    if mask_config.get("weight") != "0" or mask_config.get("value") != CONFIG_ICON_MASK:
        raise ValueError("ConfigIconMask must match the working Bézier mask and weight=0")

    mapping = [
        (node.attrib.get("fromX"), node.attrib.get("fromY"), node.attrib.get("toX"), node.attrib.get("toY"))
        for node in root.iter("Point")
    ]
    expected = expected_mapping(content_scale)
    if mapping != expected:
        raise ValueError(f"PointsMapping differs from the reference: {mapping}")


def validate_mtz(path: Path, content_scale: float = 1.0) -> None:
    with zipfile.ZipFile(path) as mtz:
        names = set(mtz.namelist())
        required = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
        if names != required:
            raise ValueError(f"Unexpected MTZ root entries: {sorted(names)}")

        description = mtz.read("description.xml")
        if b"<theme>" not in description or b"<uiVersion>17</uiVersion>" not in description or b"1.0.4" not in description:
            raise ValueError("description.xml has an unexpected format or version")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
            expected_entries = {"transform_config.xml", MASK_ENTRY}
            actual_entries = set(icons.namelist())
            if actual_entries != expected_entries:
                raise ValueError(f"Unexpected icons resources: {sorted(actual_entries)}")
            validate_transform_config(icons.read("transform_config.xml"), content_scale)
            validate_mask(icons.read(MASK_ENTRY))


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=Path("dist/samsung-squircle.mtz"))
    parser.add_argument("--content-scale", type=float, default=1.0)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    output = build_mtz(args.output, args.content_scale)
    print(f"Built and validated: {output}")
    print(f"Size: {output.stat().st_size:,} bytes")


if __name__ == "__main__":
    main()
