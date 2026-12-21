#!/usr/bin/env python3
"""Build the original 1.0.14 native ScaleX/ScaleY probe."""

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
        BACKGROUND_ENTRY, BORDER_ENTRY, EXPECTED_CONFIGS,
        EXPECTED_POINTS_MAPPING, MASK_ENTRY, PATTERN_ENTRY, build_mtz,
    )
except ImportError:
    from build_mtz import (
        BACKGROUND_ENTRY, BORDER_ENTRY, EXPECTED_CONFIGS,
        EXPECTED_POINTS_MAPPING, MASK_ENTRY, PATTERN_ENTRY, build_mtz,
    )

VERSION = "1.0.14"
SCALE_X = "1.25"
SCALE_Y = "1.25"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"
ROOT_ENTRIES = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
ICON_ENTRIES = {
    "transform_config.xml", MASK_ENTRY, BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY
}


def rewrite_transform_config(source: bytes) -> bytes:
    root = ET.fromstring(source)
    configs = {
        node.attrib.get("name"): node.attrib.get("value")
        for node in root.findall("Config")
    }
    if root.tag != "IconTransform" or configs != EXPECTED_CONFIGS:
        raise ValueError("Unexpected baseline transform configuration")

    mappings = root.findall("PointsMapping")
    if len(mappings) != 1:
        raise ValueError("Expected one identity PointsMapping")
    actual = tuple(point.attrib for point in mappings[0].findall("Point"))
    if actual != EXPECTED_POINTS_MAPPING:
        raise ValueError("Baseline PointsMapping is not identity")

    # PointsMapping takes precedence over the scale matrix in the legacy parser.
    root.remove(mappings[0])
    ET.SubElement(root, "ScaleX", {"value": SCALE_X})
    ET.SubElement(root, "ScaleY", {"value": SCALE_Y})
    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def rewrite_description(source: bytes) -> bytes:
    root = ET.fromstring(source)
    version = root.find("version")
    if version is None or version.text != "1.0.6":
        raise ValueError("Expected baseline theme version 1.0.6")
    version.text = VERSION

    descriptions = root.find("descriptions")
    if descriptions is None:
        raise ValueError("Missing localized descriptions")
    texts = {
        "en_US": "One UI squircle; native IconCustomizer ScaleX/ScaleY 1.25x test.",
        "pt_BR": "Squircle One UI; teste de ScaleX/ScaleY nativo em 1,25x.",
    }
    for item in descriptions.findall("description"):
        locale = item.attrib.get("locale")
        if locale in texts:
            item.text = texts[locale]

    description = root.find("description")
    if description is not None:
        description.text = "One UI squircle; tests native IconCustomizer ScaleX/ScaleY at 1.25x."
    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def build_probe(output: Path) -> Path:
    baseline = output.parent / ".samsung-squircle-1.0.6-baseline.mtz"
    build_mtz(baseline)
    try:
        with zipfile.ZipFile(baseline, "r") as mtz:
            if set(mtz.namelist()) != ROOT_ENTRIES:
                raise ValueError("Unexpected 1.0.6 outer package structure")
            description = rewrite_description(mtz.read("description.xml"))
            preview = mtz.read("preview/preview_icons_0.jpg")
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                if set(icons.namelist()) != ICON_ENTRIES:
                    raise ValueError("Unexpected 1.0.6 icon archive structure")
                layers = {name: icons.read(name) for name in ICON_ENTRIES}

        layers["transform_config.xml"] = rewrite_transform_config(layers["transform_config.xml"])
        output.parent.mkdir(parents=True, exist_ok=True)
        nested = io.BytesIO()
        with zipfile.ZipFile(nested, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as icons:
            for name in sorted(ICON_ENTRIES):
                icons.writestr(name, layers[name])
        with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as mtz:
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
        description = mtz.read("description.xml")
        metadata = ET.fromstring(description)
        if metadata.findtext("version") != VERSION or metadata.findtext("uiVersion") != "17":
            raise ValueError("Unexpected theme metadata")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
            if set(icons.namelist()) != ICON_ENTRIES:
                raise ValueError("Unexpected nested icon entries")
            if hashlib.sha256(icons.read(MASK_ENTRY)).hexdigest() != BASELINE_MASK_SHA256:
                raise ValueError("The One UI mask must be byte-identical to the baseline")
            root = ET.fromstring(icons.read("transform_config.xml"))
            if root.tag != "IconTransform":
                raise ValueError("Unexpected transform_config root")
            configs = {node.attrib.get("name"): node.attrib.get("value") for node in root.findall("Config")}
            if configs != EXPECTED_CONFIGS:
                raise ValueError(f"Unexpected Config values: {configs}")
            if root.findall("PointsMapping"):
                raise ValueError("PointsMapping must be absent")
            for tag, expected in (("ScaleX", SCALE_X), ("ScaleY", SCALE_Y)):
                nodes = root.findall(tag)
                if len(nodes) != 1 or nodes[0].attrib != {"value": expected}:
                    raise ValueError(f"Unexpected {tag}")
            for name in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(name))) as image:
                    if image.size != (432, 432) or image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"Unexpected transparent layer: {name}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=Path("dist/samsung-squircle-1.0.14-scale-xy.mtz"))
    return parser.parse_args()


def main() -> None:
    output = build_probe(parse_args().output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
