#!/usr/bin/env python3
"""Build a One UI squircle MTZ with Xiaomi's per-bitmap content-aware Transform filter."""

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

VERSION = "1.0.20"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"
ROOT_ENTRIES = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
ICON_ENTRIES = {
    "transform_config.xml",
    MASK_ENTRY,
    BACKGROUND_ENTRY,
    PATTERN_ENTRY,
    BORDER_ENTRY,
}

# Keep the full viewport; build a soft, three-pixel alpha halo before fitting.
TARGET_MAPPING = "0,0,90,0,90,90,0,90"


def rewrite_transform_config(source: bytes) -> bytes:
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
        raise ValueError("Expected one global identity PointsMapping")
    identity = tuple(point.attrib for point in mappings[0].findall("Point"))
    if identity != EXPECTED_POINTS_MAPPING:
        raise ValueError("Global PointsMapping must remain identity")

    if root.findall("IconFilters"):
        raise ValueError("Baseline must not already contain IconFilters")

    filters = ET.SubElement(root, "IconFilters")
    # Alpha-only convolution extends the detected silhouette by one pixel.
    convolution = ET.SubElement(filters, "Filter", {"name": "Convolution"})
    for name, value in (
        ("Matrix", "1,1,1,1,1,1,1,1,1"),
        ("Divisor", "9"),
        ("RepeatCount", "3"),
        ("Channel", "A"),
    ):
        ET.SubElement(convolution, "Param", {"name": name, "value": value})

    transform = ET.SubElement(filters, "Filter", {"name": "Transform"})
    for name, value in (
        ("PointsMapping", TARGET_MAPPING),
        ("BasedOnContent", "true"),
        ("ContentKeepAspectRatio", "true"),
        ("MinVisibleAlpha", "1"),
    ):
        ET.SubElement(transform, "Param", {"name": name, "value": value})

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
        "en_US": "One UI squircle; rounded three-pixel alpha padding before content fit.",
        "pt_BR": "Squircle One UI; folga alfa arredondada de três pixels antes do ajuste.",
    }
    for item in descriptions.findall("description"):
        locale = item.attrib.get("locale")
        if locale in texts:
            item.text = texts[locale]

    description = root.find("description")
    if description is not None:
        description.text = "One UI squircle with rounded three-pixel alpha-bound padding before per-icon fitting."
    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def build_probe(output: Path) -> Path:
    """Rebuild the 1.0.6 baseline, changing only description and transform_config."""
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
    with zipfile.ZipFile(path, "r") as mtz:
        if set(mtz.namelist()) != ROOT_ENTRIES:
            raise ValueError("Unexpected outer MTZ entries")
        metadata = ET.fromstring(mtz.read("description.xml"))
        if metadata.findtext("version") != VERSION or metadata.findtext("uiVersion") != "17":
            raise ValueError("Unexpected theme metadata")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
            if set(icons.namelist()) != ICON_ENTRIES:
                raise ValueError("Unexpected nested icon entries")
            if hashlib.sha256(icons.read(MASK_ENTRY)).hexdigest() != BASELINE_MASK_SHA256:
                raise ValueError("The One UI mask must remain byte-identical to baseline")

            root = ET.fromstring(icons.read("transform_config.xml"))
            if root.tag != "IconTransform":
                raise ValueError("Unexpected transform_config root")
            configs = {
                node.attrib.get("name"): node.attrib.get("value")
                for node in root.findall("Config")
            }
            if configs != EXPECTED_CONFIGS:
                raise ValueError(f"Unexpected Config values: {configs}")

            global_mappings = root.findall("PointsMapping")
            if len(global_mappings) != 1:
                raise ValueError("Global identity mapping must remain present")
            global_points = tuple(point.attrib for point in global_mappings[0].findall("Point"))
            if global_points != EXPECTED_POINTS_MAPPING:
                raise ValueError("Global mapping must not zoom or offset any icon")

            filters = root.findall("IconFilters")
            if len(filters) != 1:
                raise ValueError("Expected exactly one IconFilters block")
            filter_nodes = filters[0].findall("Filter")
            if len(filter_nodes) != 2:
                raise ValueError("Expected rounded alpha padding followed by TransformFilter")
            if filter_nodes[0].attrib != {"name": "Convolution"}:
                raise ValueError("Alpha convolution must run before content fitting")
            convolution_params = {
                item.attrib.get("name"): item.attrib.get("value")
                for item in filter_nodes[0].findall("Param")
            }
            if convolution_params != {
                "Matrix": "1,1,1,1,1,1,1,1,1",
                "Divisor": "9",
                "RepeatCount": "3",
                "Channel": "A",
            }:
                raise ValueError(f"Unexpected rounded alpha padding parameters: {convolution_params}")
            if filter_nodes[1].attrib != {"name": "Transform"}:
                raise ValueError("Expected Xiaomi TransformFilter after convolution")

            params = {
                item.attrib.get("name"): item.attrib.get("value")
                for item in filter_nodes[1].findall("Param")
            }
            expected = {
                "PointsMapping": TARGET_MAPPING,
                "BasedOnContent": "true",
                "ContentKeepAspectRatio": "true",
                "MinVisibleAlpha": "1",
            }
            if params != expected:
                raise ValueError(f"Unexpected TransformFilter parameters: {params}")

            for name in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(name))) as image:
                    if image.size != (432, 432) or image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"Unexpected auxiliary layer: {name}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("dist/samsung-squircle-1.0.20-rounded-alpha-fit.mtz"),
    )
    return parser.parse_args()


def main() -> None:
    output = build_probe(parse_args().output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
