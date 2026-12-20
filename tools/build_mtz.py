#!/usr/bin/env python3
"""Build a minimal Xiaomi MTZ that selects HyperOS's native full-mask path."""

from __future__ import annotations

import argparse
import io
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image, ImageDraw, ImageFont

THEME_TITLE = "Samsung Squircle"
THEME_AUTHOR = "Remagnad"
THEME_VERSION = "1.0.5"

# Normalized to the full 0..100 viewport from the rounded-square contour
# measured in the reference MTZ. The top midpoint is exactly (50, 0), which
# keeps MIUI's full-mask predicate on the native adaptive-icon path.
CONFIG_ICON_MASK = (
    "M100 63.2216"
    "C100 73.8127 100 79.1081 98.1973 84.8088"
    "C95.932 91.0295 91.0295 95.932 84.8057 98.2005"
    "C79.7826 99.7889 75.0686 99.9774 66.7731 100"
    "H50H33.2269"
    "C24.9314 99.9774 20.2173 99.7889 15.1942 98.2005"
    "C8.9705 95.932 4.068 91.0295 1.8026 84.8088"
    "C0 79.1081 0 73.8127 0 63.2216"
    "V50V36.7781"
    "C0 26.187 0 20.8915 1.8026 15.1908"
    "C4.0646 8.9672 8.9672 4.0646 15.1908 1.7992"
    "C20.2173 0.2108 24.9314 0.0223 33.2269 0"
    "H50H66.7731"
    "C75.0686 0.0223 79.7826 0.2108 84.8057 1.7992"
    "C91.0295 4.0646 95.932 8.9672 98.1973 15.1908"
    "C100 20.8915 100 26.187 100 36.7781"
    "V50V63.2216Z"
)

EXPECTED_CONFIGS = {
    "SupportLayerIcon": "true",
    "UseDynamicIcon": "true",
    "ConfigIconMask": CONFIG_ICON_MASK,
}


def make_transform_config() -> bytes:
    """Emit the native full-mask contract; deliberately omit legacy PNG plates."""
    xml = f"""<?xml version="1.0" encoding="UTF-8"?>
<IconTransform>
    <Config name="SupportLayerIcon" value="true"/>
    <Config name="UseDynamicIcon" value="true"/>
    <Config name="ConfigIconMask" value="{CONFIG_ICON_MASK}"/>
</IconTransform>
"""
    return xml.encode("utf-8")


def make_description() -> bytes:
    """Use the current V17 Xiaomi theme metadata format."""
    xml = f"""<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<theme>
    <version><![CDATA[{THEME_VERSION}]]></version>
    <uiVersion>17</uiVersion>
    <author><![CDATA[{THEME_AUTHOR}]]></author>
    <designer><![CDATA[{THEME_AUTHOR}]]></designer>
    <title><![CDATA[{THEME_TITLE}]]></title>
    <description><![CDATA[Samsung One UI-inspired global adaptive icon shape. Original app artwork is preserved.]]></description>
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
        <description locale="en_US"><![CDATA[Samsung One UI-inspired global adaptive icon shape. Original app artwork is preserved.]]></description>
        <description locale="pt_BR"><![CDATA[Formato global de ícones adaptativos inspirado na One UI da Samsung. Mantém a arte original dos aplicativos.]]></description>
    </descriptions>
    <miuiAdapterVersion/>
</theme>
"""
    return xml.encode("utf-8")


def make_preview() -> bytes:
    """Create a card preview only; it is not embedded as a system icon layer."""
    width, height = 960, 540
    preview = Image.new("RGB", (width, height), "#111827")
    draw = ImageDraw.Draw(preview)
    font = ImageFont.load_default()
    draw.text((48, 42), "SAMSUNG ONE UI-STYLE ICON SHAPE", fill="#f9fafb", font=font)
    draw.text((48, 72), "Native full-mask configuration • no per-app replacements", fill="#9ca3af", font=font)

    colors = ["#2563eb", "#16a34a", "#9333ea", "#ea580c"]
    labels = ["PHONE", "FILES", "CAMERA", "SETTINGS"]
    tile_size = 152
    gap = 52
    start_x = (width - (4 * tile_size + 3 * gap)) // 2
    tile_y = 180
    radius = 43

    for index, color in enumerate(colors):
        x = start_x + index * (tile_size + gap)
        draw.rounded_rectangle(
            (x, tile_y, x + tile_size - 1, tile_y + tile_size - 1),
            radius=radius,
            fill=color,
        )
        label_width = draw.textbbox((0, 0), labels[index], font=font)[2]
        draw.text(
            (x + (tile_size - label_width) / 2, tile_y + tile_size + 24),
            labels[index],
            fill="#d1d5db",
            font=font,
        )

    footer = "Native ConfigIconMask • full viewport • no icon_mask.png or pattern plate"
    draw.text((48, height - 48), footer, fill="#9ca3af", font=font)
    stream = io.BytesIO()
    preview.save(stream, format="JPEG", quality=90, optimize=True)
    return stream.getvalue()


def validate_transform_config(data: bytes) -> None:
    root = ET.fromstring(data)
    if root.tag != "IconTransform":
        raise ValueError("Unexpected transform_config root")

    configs: dict[str, str] = {}
    for child in root:
        if child.tag != "Config":
            raise ValueError(f"Legacy transform element is not allowed: {child.tag}")
        if set(child.attrib) != {"name", "value"}:
            raise ValueError(f"Unexpected Config attributes: {child.attrib}")
        name = child.attrib["name"]
        if name in configs:
            raise ValueError(f"Duplicate Config entry: {name}")
        configs[name] = child.attrib["value"]

    if configs != EXPECTED_CONFIGS:
        raise ValueError(f"Native full-mask contract differs: {configs}")

    # The key MIUI full-mask predicate is that the path reaches the top centre.
    if "M100 63.2216" not in CONFIG_ICON_MASK or "H50H66.7731" not in CONFIG_ICON_MASK:
        raise ValueError("The mask must include the full-width top edge")
    if CONFIG_ICON_MASK.count("Z") != 1:
        raise ValueError("The icon mask path must be closed exactly once")
    if not all(token in CONFIG_ICON_MASK for token in ("100", "0", "50")):
        raise ValueError("The icon mask must occupy the 0..100 viewport")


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
            actual = set(icons.namelist())
            if actual != {"transform_config.xml"}:
                raise ValueError(
                    "Native full-mask themes must not include legacy bitmap mask/pattern/border layers: "
                    f"{sorted(actual)}"
                )
            validate_transform_config(icons.read("transform_config.xml"))


def build_mtz(output: Path) -> Path:
    output.parent.mkdir(parents=True, exist_ok=True)
    icons_buffer = io.BytesIO()
    with zipfile.ZipFile(icons_buffer, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as icons:
        icons.writestr("transform_config.xml", make_transform_config())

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
