#!/usr/bin/env python3
"""Build a HyperOS MTZ that overrides only the OnePlus Clock icon."""

from __future__ import annotations

import argparse
import hashlib
import io
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image, ImageDraw

from tools.build_mtz import (
    BACKGROUND_ENTRY,
    BORDER_ENTRY,
    MASK_ENTRY,
    PATTERN_ENTRY,
    build_mtz,
    make_mask_png,
)

VERSION = "1.0.16"
PACKAGE_NAME = "com.oneplus.deskclock"
OVERRIDE_ENTRY = f"res/drawable-xxhdpi/{PACKAGE_NAME}.png"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"
ROOT_ENTRIES = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
ICON_ENTRIES = {
    "transform_config.xml",
    MASK_ENTRY,
    BACKGROUND_ENTRY,
    PATTERN_ENTRY,
    BORDER_ENTRY,
    OVERRIDE_ENTRY,
}


def make_probe_icon(size: int = 432) -> bytes:
    """Draw a conspicuous diagnostic clock, clipped to the One UI mask."""
    if size != 432:
        raise ValueError("The xxhdpi probe icon must be 432x432")

    art = Image.new("RGBA", (size, size), (232, 35, 142, 255))
    draw = ImageDraw.Draw(art)
    draw.ellipse((98, 98, 334, 334), fill=(255, 255, 255, 255),
                 outline=(28, 22, 39, 255), width=18)
    draw.line((216, 130, 216, 218), fill=(28, 22, 39, 255), width=22)
    draw.line((216, 218, 276, 258), fill=(28, 22, 39, 255), width=22)
    draw.ellipse((201, 203, 231, 233), fill=(232, 35, 142, 255))
    draw.rounded_rectangle((288, 72, 360, 144), radius=18,
                           fill=(255, 221, 64, 255),
                           outline=(28, 22, 39, 255), width=8)
    draw.text((313, 94), "T", fill=(28, 22, 39, 255), anchor="mm")

    mask = Image.open(io.BytesIO(make_mask_png(size))).convert("RGBA").getchannel("A")
    alpha = Image.frombytes(
        "L",
        (size, size),
        bytes((a * m + 127) // 255
              for a, m in zip(art.getchannel("A").tobytes(), mask.tobytes())),
    )
    art.putalpha(alpha)
    output = io.BytesIO()
    art.save(output, format="PNG", optimize=True)
    return output.getvalue()


def rewrite_description(source: bytes) -> bytes:
    root = ET.fromstring(source)
    version = root.find("version")
    if version is None or version.text != "1.0.6":
        raise ValueError("Expected the verified 1.0.6 base theme")
    version.text = VERSION

    description = root.find("description")
    if description is not None:
        description.text = (
            "Per-app override probe: only OnePlus Clock receives a diagnostic icon."
        )

    localized = root.find("descriptions")
    if localized is not None:
        for node in localized.findall("description"):
            locale = node.attrib.get("locale")
            if locale == "en_US":
                node.text = (
                    "Per-app override probe: only OnePlus Clock receives a diagnostic icon."
                )
            elif locale == "pt_BR":
                node.text = (
                    "Teste de substituicao individual: somente o Relogio OnePlus "
                    "recebe um icone de diagnostico."
                )
    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def build_probe(output: Path) -> Path:
    """Build from the verified base with a single package-named PNG override."""
    baseline = output.parent / ".samsung-squircle-1.0.6-baseline.mtz"
    build_mtz(baseline)
    try:
        with zipfile.ZipFile(baseline, "r") as mtz:
            if set(mtz.namelist()) != ROOT_ENTRIES:
                raise ValueError("Unexpected 1.0.6 outer theme structure")
            description = rewrite_description(mtz.read("description.xml"))
            preview = mtz.read("preview/preview_icons_0.jpg")
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                base_entries = set(icons.namelist())
                expected_base = ICON_ENTRIES - {OVERRIDE_ENTRY}
                if base_entries != expected_base:
                    raise ValueError(
                        f"Unexpected base icon entries: {sorted(base_entries)}"
                    )
                entries = {name: icons.read(name) for name in base_entries}

        transform = ET.fromstring(entries["transform_config.xml"])
        if transform.findall("ScaleX") or transform.findall("ScaleY"):
            raise ValueError("The baseline must not contain global scale values")
        mappings = transform.findall("PointsMapping")
        if len(mappings) != 1:
            raise ValueError("Expected one identity PointsMapping")
        points = tuple(point.attrib for point in mappings[0].findall("Point"))
        expected_points = (
            {"fromX": "0.0", "fromY": "0.0", "toX": "0.0", "toY": "0.0"},
            {"fromX": "0.0", "fromY": "90.0", "toX": "0.0", "toY": "90.0"},
            {"fromX": "90.0", "fromY": "90.0", "toX": "90.0", "toY": "90.0"},
            {"fromX": "90.0", "fromY": "0.0", "toX": "90.0", "toY": "0.0"},
        )
        if points != expected_points:
            raise ValueError("The base theme must use the neutral identity mapping")

        entries[OVERRIDE_ENTRY] = make_probe_icon()
        output.parent.mkdir(parents=True, exist_ok=True)
        nested = io.BytesIO()
        with zipfile.ZipFile(
            nested, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9
        ) as icons:
            for name in sorted(entries):
                icons.writestr(name, entries[name])

        with zipfile.ZipFile(
            output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9
        ) as mtz:
            mtz.writestr("description.xml", description)
            mtz.writestr("icons", nested.getvalue())
            mtz.writestr("preview/preview_icons_0.jpg", preview)

        validate_probe(output)
        return output
    finally:
        baseline.unlink(missing_ok=True)


def validate_probe(path: Path) -> None:
    with zipfile.ZipFile(path, "r") as mtz:
        if set(mtz.namelist()) != ROOT_ENTRIES:
            raise ValueError("Unexpected outer MTZ entries")
        metadata = ET.fromstring(mtz.read("description.xml"))
        if metadata.findtext("version") != VERSION or metadata.findtext("uiVersion") != "17":
            raise ValueError("Unexpected theme metadata")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
            if set(icons.namelist()) != ICON_ENTRIES:
                raise ValueError("Only the one package-specific PNG may be added")
            if hashlib.sha256(icons.read(MASK_ENTRY)).hexdigest() != BASELINE_MASK_SHA256:
                raise ValueError("The One UI mask must remain byte-identical")

            transform = ET.fromstring(icons.read("transform_config.xml"))
            if transform.findall("ScaleX") or transform.findall("ScaleY"):
                raise ValueError("No global zoom may be present")
            mappings = transform.findall("PointsMapping")
            if len(mappings) != 1:
                raise ValueError("The neutral identity mapping must remain")

            with Image.open(io.BytesIO(icons.read(OVERRIDE_ENTRY))) as image:
                if image.mode != "RGBA" or image.size != (432, 432):
                    raise ValueError("Override must be a 432x432 RGBA PNG")
                alpha = image.getchannel("A")
                if alpha.getpixel((216, 216)) < 250 or alpha.getpixel((0, 0)) > 8:
                    raise ValueError("Override must be clipped to the One UI squircle")

            for entry in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(entry))) as image:
                    if image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"Auxiliary layer changed: {entry}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("dist/samsung-squircle-1.0.16-per-app-probe.mtz"),
    )
    return parser.parse_args()


def main() -> None:
    output = build_probe(parse_args().output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
