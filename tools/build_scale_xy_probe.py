#!/usr/bin/env python3
"""Build a focused MTZ probe for MIUI IconCustomizer ScaleX/ScaleY."""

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

VERSION = "1.0.14"
SCALE_X = "1.25"
SCALE_Y = "1.25"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"
ROOT_ENTRIES = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
ICON_ENTRIES = {
    "transform_config.xml",
    MASK_ENTRY,
    BACKGROUND_ENTRY,
    PATTERN_ENTRY,
    BORDER_ENTRY,
}


def rewrite_transform_config(source: bytes) -> bytes:
    """Replace the identity point map with the native scale matrix settings."""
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
        raise ValueError("Expected one identity PointsMapping in the baseline")
    actual_mapping = tuple(point.attrib for point in mappings[0].findall("Point"))
    if actual_mapping != EXPECTED_POINTS_MAPPING:
        raise ValueError("The baseline mapping is not the expected identity map")

    # The legacy IconCustomizer chooses PointsMapping instead of the scale branch.
    root.remove(mappings[0])
    ET.SubElement(root, "ScaleX", {"value": SCALE_X})
    ET.SubElement(root, "ScaleY", {"value": SCALE_Y})
    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def rewrite_description(source: bytes) -> bytes:
    """Give the test a unique version and explain its single experiment."""
    text = source.decode("utf-8")
    old_version = "<version><![CDATA[1.0.6]]></version>"
    if text.count(old_version) != 1:
        raise ValueError("Expected exactly one 1.0.6 version field")
    text = text.replace(old_version, f"<version><![CDATA[{VERSION}]]></version>")

    replacements = (
        (
            "<description><![CDATA[Exact One UI Home squircle contour. "
            "Original app artwork is preserved.]]></description>",
            "<description><![CDATA[One UI squircle; tests native IconCustomizer ScaleX/ScaleY at 1.25x.]]></description>",
        ),
        (
            "<description locale=\\"en_US\\"><![CDATA[Exact One UI Home squircle "
            "contour. Keeps original app artwork.]]></description>",
            "<description locale=\\"en_US\\"><![CDATA[One UI squircle; native ScaleX/ScaleY 1.25x test.]]></description>",
        ),
        (
            "<description locale=\\"pt_BR\\"><![CDATA[Contorno squircle exato "
            "do One UI Home. Mantém a arte original dos aplicativos.]]></description>",
            "<description locale=\\"pt_BR\\"><![CDATA[Squircle One UI; teste de ScaleX/ScaleY nativo em 1,25x.]]></description>",
        ),
    )
    for old, new in replacements:
        if text.count(old) != 1:
            raise ValueError("Unexpected baseline description")
        text = text.replace(old, new)
    return text.encode("utf-8")


def build_probe(output: Path) -> Path:
    """Rebuild the verified base MTZ, changing only transform_config metadata."""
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
    """Reject accidental mask, layer, metadata or transform changes."""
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

            if root.findall("PointsMapping"):
                raise ValueError("PointsMapping must be absent for the ScaleX/ScaleY path")
            for tag, expected in (("ScaleX", SCALE_X), ("ScaleY", SCALE_Y)):
                nodes = root.findall(tag)
                if len(nodes) != 1 or nodes[0].attrib != {"value": expected}:
                    raise ValueError(f"Unexpected {tag} setting")

            if [child.tag for child in root] != [
                "Config", "Config", "Config", "ScaleX", "ScaleY"
            ]:
                raise ValueError("Unexpected transform_config elements or ordering")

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
        default=Path("dist/samsung-squircle-1.0.14-scale-xy.mtz"),
    )
    return parser.parse_args()


def main() -> None:
    output = build_probe(parse_args().output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
