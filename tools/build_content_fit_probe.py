#!/usr/bin/env python3
"""Build a 1.0.6-based test for MIUI's per-drawable irregular-icon fitting."""

from __future__ import annotations

import argparse
import hashlib
import io
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

try:
    from .build_mtz import (
        BACKGROUND_ENTRY,
        BORDER_ENTRY,
        MASK_ENTRY,
        PATTERN_ENTRY,
        build_mtz,
    )
except ImportError:
    from build_mtz import (
        BACKGROUND_ENTRY,
        BORDER_ENTRY,
        MASK_ENTRY,
        PATTERN_ENTRY,
        build_mtz,
    )

BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"
ROOT_ENTRIES = {"description.xml", "icons", "preview/preview_icons_0.jpg"}
LAYER_ENTRIES = {
    "transform_config.xml",
    MASK_ENTRY,
    BACKGROUND_ENTRY,
    PATTERN_ENTRY,
    BORDER_ENTRY,
}
IDENTITY_MAPPING = (
    {"fromX": "0.0", "fromY": "0.0", "toX": "0.0", "toY": "0.0"},
    {"fromX": "0.0", "fromY": "90.0", "toX": "0.0", "toY": "90.0"},
    {"fromX": "90.0", "fromY": "90.0", "toX": "90.0", "toY": "90.0"},
    {"fromX": "90.0", "fromY": "0.0", "toX": "90.0", "toY": "0.0"},
)
IRREGULAR_TARGET_DP = "44dp"


def _rewrite_config(source: bytes) -> bytes:
    root = ET.fromstring(source)
    if root.tag != "IconTransform":
        raise ValueError("Unexpected transform_config root")

    configs = {
        node.attrib.get("name"): node
        for node in root.findall("Config")
    }
    if set(configs) != {"SupportLayerIcon", "UseDynamicIcon", "ConfigIconMask"}:
        raise ValueError("Unexpected baseline Config entries")
    if configs["SupportLayerIcon"].get("value") != "false":
        raise ValueError("Baseline SupportLayerIcon must remain false")
    if configs["UseDynamicIcon"].get("value") != "true":
        raise ValueError("Baseline dynamic icon support must remain enabled")
    if configs["ConfigIconMask"].get("value") is None:
        raise ValueError("The One UI mask config is missing")

    mappings = root.findall("PointsMapping")
    if len(mappings) != 1:
        raise ValueError("Expected the baseline identity PointsMapping")
    actual_mapping = tuple(point.attrib for point in mappings[0].findall("Point"))
    if actual_mapping != IDENTITY_MAPPING:
        raise ValueError("The baseline mapping is not identity")

    for tag in ("OverridedIrregularContentWidth", "OverridedIrregularContentHeight"):
        if root.findall(tag):
            raise ValueError(f"Baseline unexpectedly contains {tag}")
        ET.SubElement(root, tag, {"value": IRREGULAR_TARGET_DP})

    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def _rewrite_description(source: bytes) -> bytes:
    text = source.decode("utf-8")
    old_version = "<version><![CDATA[1.0.6]]></version>"
    if text.count(old_version) != 1:
        raise ValueError("Expected exactly one 1.0.6 version field")
    text = text.replace(old_version, "<version><![CDATA[1.0.11]]></version>")

    replacements = (
        (
            "<description><![CDATA[Exact One UI Home squircle contour. "
            "Original app artwork is preserved.]]></description>",
            "<description><![CDATA[One UI squircle with adaptive content fitting for irregular bitmap icons.]]></description>",
        ),
        (
            "<description locale=\"en_US\"><![CDATA[Exact One UI Home squircle "
            "contour. Keeps original app artwork.]]></description>",
            "<description locale=\"en_US\"><![CDATA[One UI squircle with per-icon fitting for irregular bitmap artwork.]]></description>",
        ),
        (
            "<description locale=\"pt_BR\"><![CDATA[Contorno squircle exato "
            "do One UI Home. Mantém a arte original dos aplicativos.]]></description>",
            "<description locale=\"pt_BR\"><![CDATA[Squircle One UI com ajuste individual da arte de ícones bitmap irregulares.]]></description>",
        ),
    )
    for old, new in replacements:
        if text.count(old) != 1:
            raise ValueError("Unexpected baseline description")
        text = text.replace(old, new)
    return text.encode("utf-8")


def _build_from_baseline(baseline: Path, output: Path) -> Path:
    with zipfile.ZipFile(baseline, "r") as mtz:
        if set(mtz.namelist()) != ROOT_ENTRIES:
            raise ValueError("The 1.0.6 outer package structure changed")
        description = _rewrite_description(mtz.read("description.xml"))
        preview = mtz.read("preview/preview_icons_0.jpg")
        with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
            if set(icons.namelist()) != LAYER_ENTRIES:
                raise ValueError("The 1.0.6 icon layer structure changed")
            layers = {name: icons.read(name) for name in LAYER_ENTRIES}

    layers["transform_config.xml"] = _rewrite_config(layers["transform_config.xml"])

    output.parent.mkdir(parents=True, exist_ok=True)
    nested = io.BytesIO()
    with zipfile.ZipFile(
        nested, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9
    ) as icons:
        for name in sorted(LAYER_ENTRIES):
            icons.writestr(name, layers[name])

    with zipfile.ZipFile(
        output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9
    ) as mtz:
        mtz.writestr("description.xml", description)
        mtz.writestr("icons", nested.getvalue())
        mtz.writestr("preview/preview_icons_0.jpg", preview)

    validate_probe(output)
    return output


def validate_probe(path: Path) -> None:
    with zipfile.ZipFile(path, "r") as mtz:
        if set(mtz.namelist()) != ROOT_ENTRIES:
            raise ValueError("Unexpected outer MTZ entries")
        description = mtz.read("description.xml")
        if (
            b"<theme>" not in description
            or b"<uiVersion>17</uiVersion>" not in description
            or b"<version><![CDATA[1.0.11]]></version>" not in description
        ):
            raise ValueError("Unexpected theme metadata")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
            if set(icons.namelist()) != LAYER_ENTRIES:
                raise ValueError("Unexpected icon archive entries")
            if hashlib.sha256(icons.read(MASK_ENTRY)).hexdigest() != BASELINE_MASK_SHA256:
                raise ValueError("The One UI mask must remain byte-identical to 1.0.6")

            config = ET.fromstring(icons.read("transform_config.xml"))
            if config.tag != "IconTransform":
                raise ValueError("Unexpected transform_config root")
            configs = {
                node.attrib.get("name"): node.attrib.get("value")
                for node in config.findall("Config")
            }
            if configs.get("SupportLayerIcon") != "false":
                raise ValueError("SupportLayerIcon must remain false")
            if configs.get("UseDynamicIcon") != "true":
                raise ValueError("UseDynamicIcon must remain true")
            expected_mask = (
                "M99 50C99 6.935 77.063 1 50 1"
                "C22.935 1 1 6.935 1 50"
                "C1 93.063 22.935 99 50 99"
                "C77.063 99 99 93.063 99 50Z"
            )
            if configs.get("ConfigIconMask") != expected_mask:
                raise ValueError("The exact One UI mask config changed")

            mapping_nodes = config.findall("PointsMapping")
            if len(mapping_nodes) != 1:
                raise ValueError("The original identity mapping must be retained")
            actual_mapping = tuple(point.attrib for point in mapping_nodes[0].findall("Point"))
            if actual_mapping != IDENTITY_MAPPING:
                raise ValueError("The original identity mapping changed")

            for tag in ("OverridedIrregularContentWidth", "OverridedIrregularContentHeight"):
                nodes = config.findall(tag)
                if len(nodes) != 1 or nodes[0].attrib != {"value": IRREGULAR_TARGET_DP}:
                    raise ValueError(f"Unexpected {tag} setting")

            for name in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(name))) as image:
                    if image.size != (432, 432):
                        raise ValueError(f"Unexpected auxiliary layer size: {name}")
                    if image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"Auxiliary layer must remain transparent: {name}")


def build_probe(output: Path) -> Path:
    baseline = output.parent / ".samsung-squircle-1.0.6-baseline.mtz"
    build_mtz(baseline)
    try:
        return _build_from_baseline(baseline, output)
    finally:
        baseline.unlink(missing_ok=True)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("dist/samsung-squircle-1.0.11-content-fit.mtz"),
    )
    return parser.parse_args()


def main() -> None:
    output = build_probe(parse_args().output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    from PIL import Image
    main()
