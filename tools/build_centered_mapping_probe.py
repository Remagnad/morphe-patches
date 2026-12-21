#!/usr/bin/env python3
"""Build a centered 1.25x icon zoom probe using MIUI PointsMapping."""

from __future__ import annotations

import argparse
import hashlib
import io
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image

try:
    from .build_mtz import (
        BACKGROUND_ENTRY,
        BORDER_ENTRY,
        EXPECTED_CONFIGS,
        EXPECTED_POINTS_MAPPING,
        MASK_ENTRY,
        PATTERN_ENTRY,
        build_mtz,
    )
except ImportError:
    from build_mtz import (
        BACKGROUND_ENTRY,
        BORDER_ENTRY,
        EXPECTED_CONFIGS,
        EXPECTED_POINTS_MAPPING,
        MASK_ENTRY,
        PATTERN_ENTRY,
        build_mtz,
    )

VERSION = "1.0.15"
SOURCE_MIN = "9.0"
SOURCE_MAX = "81.0"
TARGET_MIN = "0.0"
TARGET_MAX = "90.0"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"
ROOT_ENTRIES = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
ICON_ENTRIES = {
    "transform_config.xml",
    MASK_ENTRY,
    BACKGROUND_ENTRY,
    PATTERN_ENTRY,
    BORDER_ENTRY,
}
CENTERED_MAPPING = (
    {"fromX": SOURCE_MIN, "fromY": SOURCE_MIN, "toX": TARGET_MIN, "toY": TARGET_MIN},
    {"fromX": SOURCE_MIN, "fromY": SOURCE_MAX, "toX": TARGET_MIN, "toY": TARGET_MAX},
    {"fromX": SOURCE_MAX, "fromY": SOURCE_MAX, "toX": TARGET_MAX, "toY": TARGET_MAX},
    {"fromX": SOURCE_MAX, "fromY": SOURCE_MIN, "toX": TARGET_MAX, "toY": TARGET_MIN},
)


def rewrite_transform_config(source: bytes) -> bytes:
    """Swap the identity map for a symmetric 25% center zoom."""
    root = ET.fromstring(source)
    if root.tag != "IconTransform":
        raise ValueError("Unexpected transform_config root")

    configs = {
        node.attrib.get("name"): node.attrib.get("value")
        for node in root.findall("Config")
    }
    if configs != EXPECTED_CONFIGS:
        raise ValueError(f"Unexpected baseline Config values: {configs}")

    mappings = root.findall("PointsMapping")
    if len(mappings) != 1:
        raise ValueError("Expected one baseline PointsMapping")
    original = tuple(point.attrib for point in mappings[0].findall("Point"))
    if original != EXPECTED_POINTS_MAPPING:
        raise ValueError("Baseline PointsMapping is not the identity mapping")

    if root.findall("ScaleX") or root.findall("ScaleY"):
        raise ValueError("ScaleX/ScaleY must not be mixed with PointsMapping")

    root.remove(mappings[0])
    mapping = ET.SubElement(root, "PointsMapping")
    for point in CENTERED_MAPPING:
        ET.SubElement(mapping, "Point", point)
    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def rewrite_description(source: bytes) -> bytes:
    """Mark the centered zoom test with its own version and description."""
    text = source.decode("utf-8")
    old_version = "<version><![CDATA[1.0.6]]></version>"
    if text.count(old_version) != 1:
        raise ValueError("Expected exactly one 1.0.6 version field")
    text = text.replace(old_version, f"<version><![CDATA[{VERSION}]]></version>")

    replacements = (
        (
            '<description><![CDATA[Exact One UI Home squircle contour. Original app artwork is preserved.]]></description>',
            '<description><![CDATA[One UI squircle; centered 1.25x artwork zoom using PointsMapping.]]></description>',
        ),
        (
            '<description locale="en_US"><![CDATA[Exact One UI Home squircle contour. Keeps original app artwork.]]></description>',
            '<description locale="en_US"><![CDATA[One UI squircle; centered 1.25x artwork zoom using PointsMapping.]]></description>',
        ),
        (
            '<description locale="pt_BR"><![CDATA[Contorno squircle exato do One UI Home. Mantém a arte original dos aplicativos.]]></description>',
            '<description locale="pt_BR"><![CDATA[Squircle One UI; ampliação centralizada de 1,25x via PointsMapping.]]></description>',
        ),
    )
    for old, new in replacements:
        if text.count(old) != 1:
            raise ValueError("Unexpected baseline description")
        text = text.replace(old, new)
    return text.encode("utf-8")


def build_probe(output: Path) -> Path:
    """Build from the verified 1.0.6 base and replace only the mapping."""
    baseline = output.parent / ".samsung-squircle-1.0.6-baseline.mtz"
    build_mtz(baseline)
    try:
        with zipfile.ZipFile(baseline, "r") as mtz:
            if set(mtz.namelist()) != ROOT_ENTRIES:
                raise ValueError("The 1.0.6 outer package structure changed")
            description = rewrite_description(mtz.read("description.xml"))
            preview = mtz.read("preview/preview_icons_0.jpg")
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                if set(icons.namelist()) != ICON_ENTRIES:
                    raise ValueError("The 1.0.6 icon archive structure changed")
                layers = {name: icons.read(name) for name in ICON_ENTRIES}

        layers["transform_config.xml"] = rewrite_transform_config(
            layers["transform_config.xml"]
        )

        output.parent.mkdir(parents=True, exist_ok=True)
        nested = io.BytesIO()
        with zipfile.ZipFile(
            nested, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9
        ) as icons:
            for name in sorted(ICON_ENTRIES):
                icons.writestr(name, layers[name])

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
    """Check centered mapping, One UI mask, package structure and metadata."""
    with zipfile.ZipFile(path, "r") as mtz:
        if set(mtz.namelist()) != ROOT_ENTRIES:
            raise ValueError("Unexpected outer MTZ entries")
        description = mtz.read("description.xml")
        if (
            b"<theme>" not in description
            or b"<uiVersion>17</uiVersion>" not in description
            or f"<version><![CDATA[{VERSION}]]></version>".encode() not in description
        ):
            raise ValueError("Unexpected theme metadata")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
            if set(icons.namelist()) != ICON_ENTRIES:
                raise ValueError("Unexpected icon archive entries")
            if hashlib.sha256(icons.read(MASK_ENTRY)).hexdigest() != BASELINE_MASK_SHA256:
                raise ValueError("The One UI mask must remain byte-identical to 1.0.6")

            root = ET.fromstring(icons.read("transform_config.xml"))
            if root.tag != "IconTransform":
                raise ValueError("Unexpected transform_config root")
            configs = {
                node.attrib.get("name"): node.attrib.get("value")
                for node in root.findall("Config")
            }
            if configs != EXPECTED_CONFIGS:
                raise ValueError(f"Unexpected baseline Config values: {configs}")

            if root.findall("ScaleX") or root.findall("ScaleY"):
                raise ValueError("This centered probe must not contain ScaleX/ScaleY")
            mappings = root.findall("PointsMapping")
            if len(mappings) != 1:
                raise ValueError("Expected exactly one PointsMapping")
            actual = tuple(point.attrib for point in mappings[0].findall("Point"))
            if actual != CENTERED_MAPPING:
                raise ValueError(f"Unexpected centered mapping: {actual}")

            for name in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(name))) as image:
                    if image.size != (432, 432):
                        raise ValueError(f"Unexpected auxiliary layer size: {name}")
                    if image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"Auxiliary layer must stay transparent: {name}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("dist/samsung-squircle-1.0.15-centered-zoom.mtz"),
    )
    return parser.parse_args()


def main() -> None:
    output = build_probe(parse_args().output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
