#!/usr/bin/env python3
"""Build a minimal Xiaomi MTZ theme with a Samsung-inspired squircle mask."""

from __future__ import annotations

import argparse
import io
import math
import zipfile
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

MASK_SIZE = 432
SUPERSAMPLE = 4
THEME_TITLE = "Samsung Squircle"
THEME_AUTHOR = "Remagnad"
DENSITY_PATH = "res/drawable-xxhdpi"
MASK_ENTRY = f"{DENSITY_PATH}/icon_mask.png"
BACKGROUND_ENTRY = f"{DENSITY_PATH}/icon_background.png"
PATTERN_ENTRY = f"{DENSITY_PATH}/icon_pattern.png"
BORDER_ENTRY = f"{DENSITY_PATH}/icon_border.png"


def _fmt(value: float) -> str:
    return f"{value:.3f}".rstrip("0").rstrip(".")


def squircle_points(exponent: float, samples: int = 192) -> list[tuple[float, float]]:
    """Return the superellipse contour in the 0..100 theme coordinate space."""
    if exponent <= 2.0:
        raise ValueError("The squircle exponent must be greater than 2.0")

    points: list[tuple[float, float]] = []
    power = 2.0 / exponent
    for index in range(samples):
        angle = math.tau * index / samples
        cosine = math.cos(angle)
        sine = math.sin(angle)
        x = math.copysign(abs(cosine) ** power, cosine)
        y = math.copysign(abs(sine) ** power, sine)
        points.append(((x + 1.0) * 50.0, (y + 1.0) * 50.0))
    return points


def make_mask_png(exponent: float, size: int = MASK_SIZE) -> bytes:
    """Create a pure alpha cut-out; this image contains no border artwork."""
    large_size = size * SUPERSAMPLE
    polygon = [
        (x * (large_size - 1) / 100.0, y * (large_size - 1) / 100.0)
        for x, y in squircle_points(exponent)
    ]

    alpha = Image.new("L", (large_size, large_size), 0)
    ImageDraw.Draw(alpha).polygon(polygon, fill=255)
    alpha = alpha.resize((size, size), Image.Resampling.LANCZOS)

    mask = Image.new("RGBA", (size, size), (255, 255, 255, 0))
    mask.putalpha(alpha)
    stream = io.BytesIO()
    mask.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def make_transparent_png(size: int = MASK_SIZE) -> bytes:
    """Write an explicit empty layer instead of letting HyperOS use theme artwork."""
    image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    stream = io.BytesIO()
    image.save(stream, format="PNG", optimize=True)
    return stream.getvalue()


def make_config_path(exponent: float) -> str:
    points = squircle_points(exponent)
    commands = [f"M{_fmt(points[0][0])} {_fmt(points[0][1])}"]
    commands.extend(f"L{_fmt(x)} {_fmt(y)}" for x, y in points[1:])
    commands.append("Z")
    return "".join(commands)


def make_transform_config(exponent: float, content_scale: float) -> bytes:
    if not 0.5 <= content_scale <= 1.2:
        raise ValueError("content-scale must be between 0.5 and 1.2")

    lower = 45.0 * (1.0 - content_scale)
    upper = 45.0 * (1.0 + content_scale)
    mask_path = make_config_path(exponent)

    # Disable decorative layer composition; keep the native dynamic icon path.
    xml = f"""<?xml version="1.0" encoding="UTF-8"?>
<IconTransform>
    <Config name="SupportLayerIcon" value="false" />
    <Config name="UseDynamicIcon" value="true" />
    <Config name="ConfigIconMask" value="{mask_path}" />
    <PointsMapping>
        <Point fromX="0.0" fromY="0.0" toX="{_fmt(lower)}" toY="{_fmt(lower)}" />
        <Point fromX="0.0" fromY="90.0" toX="{_fmt(lower)}" toY="{_fmt(upper)}" />
        <Point fromX="90.0" fromY="90.0" toX="{_fmt(upper)}" toY="{_fmt(upper)}" />
        <Point fromX="90.0" fromY="0.0" toX="{_fmt(upper)}" toY="{_fmt(lower)}" />
    </PointsMapping>
</IconTransform>
"""
    return xml.encode("utf-8")


def make_description() -> bytes:
    xml = f"""<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<MIUI-Theme>
    <title>{THEME_TITLE}</title>
    <designer>{THEME_AUTHOR}</designer>
    <author>{THEME_AUTHOR}</author>
    <version>1.0.2</version>
    <uiVersion>10</uiVersion>
    <miuiAdapterVersion>3.0</miuiAdapterVersion>
    <keywords>icons,squircle,hyperos</keywords>
    <description>Samsung-inspired squircle app icon mask, without decorative layers or borders.</description>
</MIUI-Theme>
"""
    return xml.encode("utf-8")


def make_preview(exponent: float) -> bytes:
    width, height = 960, 540
    preview = Image.new("RGB", (width, height), "#111827")
    draw = ImageDraw.Draw(preview)
    font = ImageFont.load_default()
    draw.text((48, 42), "SAMSUNG SQUIRCLE", fill="#f9fafb", font=font)
    draw.text((48, 72), "HyperOS icon mask preview", fill="#9ca3af", font=font)

    colors = ["#2563eb", "#16a34a", "#9333ea", "#ea580c"]
    labels = ["PHONE", "FILES", "CAMERA", "SETTINGS"]
    tile_size = 152
    gap = 52
    start_x = (width - (4 * tile_size + 3 * gap)) // 2
    tile_y = 180
    mask = Image.open(io.BytesIO(make_mask_png(exponent, tile_size))).convert("RGBA").getchannel("A")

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

    footer = "Mask only • No border, background or pattern • Dynamic icons retained"
    draw.text((48, height - 48), footer, fill="#9ca3af", font=font)
    stream = io.BytesIO()
    preview.save(stream, format="JPEG", quality=90, optimize=True)
    return stream.getvalue()


def build_mtz(output: Path, exponent: float = 3.0, content_scale: float = 1.0) -> Path:
    output.parent.mkdir(parents=True, exist_ok=True)

    icons_buffer = io.BytesIO()
    with zipfile.ZipFile(icons_buffer, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as icons:
        icons.writestr("transform_config.xml", make_transform_config(exponent, content_scale))
        icons.writestr(MASK_ENTRY, make_mask_png(exponent))
        transparent_layer = make_transparent_png()
        icons.writestr(BACKGROUND_ENTRY, transparent_layer)
        icons.writestr(PATTERN_ENTRY, transparent_layer)
        icons.writestr(BORDER_ENTRY, transparent_layer)

    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as mtz:
        mtz.writestr("description.xml", make_description())
        mtz.writestr("icons", icons_buffer.getvalue())
        mtz.writestr("preview/preview_icons_0.jpg", make_preview(exponent))

    validate_mtz(output)
    return output


def validate_mtz(path: Path) -> None:
    with zipfile.ZipFile(path) as mtz:
        names = set(mtz.namelist())
        required = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
        missing = required - names
        if missing:
            raise ValueError(f"MTZ is missing root entries: {sorted(missing)}")

        description = mtz.read("description.xml")
        if b"<MIUI-Theme>" not in description:
            raise ValueError("description.xml has an unexpected root element")
        if b"<version>1.0.2</version>" not in description:
            raise ValueError("description.xml has an unexpected theme version")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
            required_layers = {
                "transform_config.xml",
                MASK_ENTRY,
                BACKGROUND_ENTRY,
                PATTERN_ENTRY,
                BORDER_ENTRY,
            }
            missing_layers = required_layers - set(icons.namelist())
            if missing_layers:
                raise ValueError(f"icons archive is missing layers: {sorted(missing_layers)}")

            config = icons.read("transform_config.xml")
            required_config = (
                b'name="SupportLayerIcon" value="false"',
                b'name="UseDynamicIcon" value="true"',
                b'name="ConfigIconMask"',
            )
            if not all(item in config for item in required_config):
                raise ValueError("transform_config.xml does not disable decorative layers and preserve icon masking")

            with Image.open(io.BytesIO(icons.read(MASK_ENTRY))) as mask:
                if mask.size != (MASK_SIZE, MASK_SIZE):
                    raise ValueError(f"Unexpected mask size: {mask.size}")
                alpha = mask.getchannel("A")
                if alpha.getpixel((MASK_SIZE // 2, MASK_SIZE // 2)) < 250:
                    raise ValueError("The mask centre must be opaque")
                if alpha.getpixel((0, 0)) > 8:
                    raise ValueError("The mask corners must be transparent")

            # Explicitly empty auxiliary layers avoid fallback theme artwork.
            for layer in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(layer))) as image:
                    if image.size != (MASK_SIZE, MASK_SIZE):
                        raise ValueError(f"Unexpected layer size in {layer}")
                    if image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"{layer} must be fully transparent")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=Path("dist/samsung-squircle.mtz"))
    parser.add_argument("--exponent", type=float, default=3.0)
    parser.add_argument("--content-scale", type=float, default=1.0)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    output = build_mtz(args.output, args.exponent, args.content_scale)
    print(f"Built and validated: {output}")
    print(f"Size: {output.stat().st_size:,} bytes")


if __name__ == "__main__":
    main()
