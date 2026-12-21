#!/usr/bin/env python3
"""Build controlled MTZ probes for HyperOS' native icon normalization."""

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


def _rewrite_transform_config(
    source: bytes,
    *,
    support_layer_icon: bool,
    include_points_mapping: bool,
) -> bytes:
    root = ET.fromstring(source)
    if root.tag != "IconTransform":
        raise ValueError("Unexpected transform_config root")

    configs = {
        node.attrib.get("name"): node
        for node in root.findall("Config")
    }
    required = {"SupportLayerIcon", "UseDynamicIcon", "ConfigIconMask"}
    if set(configs) != required:
        raise ValueError(f"Unexpected Config entries: {sorted(configs)}")

    configs["SupportLayerIcon"].set("value", str(support_layer_icon).lower())
    if configs["UseDynamicIcon"].get("value") != "true":
        raise ValueError("The baseline must retain dynamic icon support")

    mappings = root.findall("PointsMapping")
    if len(mappings) > 1:
        raise ValueError("Multiple PointsMapping blocks are not supported")
    if include_points_mapping:
        if len(mappings) != 1:
            raise ValueError("The identity-mapping probe needs the baseline mapping")
        actual = tuple(point.attrib for point in mappings[0].findall("Point"))
        if actual != IDENTITY_MAPPING:
            raise ValueError("The baseline PointsMapping is no longer identity")
    elif mappings:
        root.remove(mappings[0])

    return ET.tostring(root, encoding="utf-8", xml_declaration=True)


def _rewrite_description(source: bytes, version: str, label: str) -> bytes:
    text = source.decode("utf-8")
    old_version = "<version><![CDATA[1.0.6]]></version>"
    if text.count(old_version) != 1:
        raise ValueError("Expected exactly one 1.0.6 version field")

    text = text.replace(old_version, f"<version><![CDATA[{version}]]></version>")
    old_description = (
        "<description><![CDATA[Exact One UI Home squircle contour. "
        "Original app artwork is preserved.]]></description>"
    )
    new_description = (
        f"<description><![CDATA[One UI squircle baseline; {label}. "
        "Experimental native icon fitting test.]]></description>"
    )
    if text.count(old_description) != 1:
        raise ValueError("Unexpected baseline theme description")
    text = text.replace(old_description, new_description)

    old_en = (
        "<description locale=\"en_US\"><![CDATA[Exact One UI Home squircle "
        "contour. Keeps original app artwork.]]></description>"
    )
    new_en = (
        f"<description locale=\"en_US\"><![CDATA[One UI squircle; {label}. "
        "Experimental native icon fitting test.]]></description>"
    )
    if text.count(old_en) != 1:
        raise ValueError("Unexpected English description")
    text = text.replace(old_en, new_en)

    old_pt = (
        "<description locale=\"pt_BR\"><![CDATA[Contorno squircle exato "
        "do One UI Home. Mantém a arte original dos aplicativos.]]></description>"
    )
    new_pt = (
        f"<description locale=\"pt_BR\"><![CDATA[Squircle do One UI; {label}. "
        "Teste experimental do ajuste nativo dos ícones.]]></description>"
    )
    if text.count(old_pt) != 1:
        raise ValueError("Unexpected Portuguese description")
    text = text.replace(old_pt, new_pt)
    return text.encode("utf-8")


def _write_probe(
    baseline: Path,
    output: Path,
    *,
    version: str,
    label: str,
    support_layer_icon: bool,
    include_points_mapping: bool,
) -> Path:
    with zipfile.ZipFile(baseline, "r") as base_mtz:
        if set(base_mtz.namelist()) != ROOT_ENTRIES:
            raise ValueError("The 1.0.6 baseline package structure changed")
        description = _rewrite_description(base_mtz.read("description.xml"), version, label)
        preview = base_mtz.read("preview/preview_icons_0.jpg")
        with zipfile.ZipFile(io.BytesIO(base_mtz.read("icons")), "r") as base_icons:
            if set(base_icons.namelist()) != LAYER_ENTRIES:
                raise ValueError("The 1.0.6 icon layer structure changed")
            layers = {name: base_icons.read(name) for name in LAYER_ENTRIES}

    layers["transform_config.xml"] = _rewrite_transform_config(
        layers["transform_config.xml"],
        support_layer_icon=support_layer_icon,
        include_points_mapping=include_points_mapping,
    )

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

    validate_probe(
        output,
        version=version,
        support_layer_icon=support_layer_icon,
        include_points_mapping=include_points_mapping,
    )
    return output


def validate_probe(
    path: Path,
    *,
    version: str,
    support_layer_icon: bool,
    include_points_mapping: bool,
) -> None:
    with zipfile.ZipFile(path, "r") as mtz:
        if set(mtz.namelist()) != ROOT_ENTRIES:
            raise ValueError("Unexpected outer MTZ entries")
        description = mtz.read("description.xml")
        if (
            b"<theme>" not in description
            or b"<uiVersion>17</uiVersion>" not in description
            or f"<version><![CDATA[{version}]]></version>".encode() not in description
        ):
            raise ValueError("Unexpected theme metadata")

        with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
            if set(icons.namelist()) != LAYER_ENTRIES:
                raise ValueError("Unexpected icon archive entries")
            mask = icons.read(MASK_ENTRY)
            if hashlib.sha256(mask).hexdigest() != BASELINE_MASK_SHA256:
                raise ValueError("The One UI 1.0.6 mask PNG must remain byte-identical")

            config = ET.fromstring(icons.read("transform_config.xml"))
            if config.tag != "IconTransform":
                raise ValueError("Unexpected transform_config root")
            configs = {
                node.attrib.get("name"): node.attrib.get("value")
                for node in config.findall("Config")
            }
            expected = {
                "SupportLayerIcon": str(support_layer_icon).lower(),
                "UseDynamicIcon": "true",
                "ConfigIconMask": (
                    "M99 50C99 6.935 77.063 1 50 1"
                    "C22.935 1 1 6.935 1 50"
                    "C1 93.063 22.935 99 50 99"
                    "C77.063 99 99 93.063 99 50Z"
                ),
            }
            if configs != expected:
                raise ValueError(f"Unexpected transform Config values: {configs}")

            mappings = config.findall("PointsMapping")
            if include_points_mapping:
                if len(mappings) != 1:
                    raise ValueError("Expected one PointsMapping block")
                actual = tuple(point.attrib for point in mappings[0].findall("Point"))
                if actual != IDENTITY_MAPPING:
                    raise ValueError("The identity PointsMapping changed")
            elif mappings:
                raise ValueError("This probe must omit PointsMapping entirely")

            for name in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(name))) as image:
                    if image.size != (432, 432):
                        raise ValueError(f"Unexpected auxiliary layer size: {name}")
                    if image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"Auxiliary layer must remain transparent: {name}")


def build_probes(output_dir: Path) -> tuple[Path, Path]:
    output_dir.mkdir(parents=True, exist_ok=True)
    baseline = output_dir / ".samsung-squircle-1.0.6-baseline.mtz"
    build_mtz(baseline)

    without_mapping = _write_probe(
        baseline,
        output_dir / "samsung-squircle-1.0.9-native-fit.mtz",
        version="1.0.9",
        label="PointsMapping omitted to test native HyperOS fitting",
        support_layer_icon=False,
        include_points_mapping=False,
    )
    with_layers = _write_probe(
        baseline,
        output_dir / "samsung-squircle-1.0.10-layer-fit.mtz",
        version="1.0.10",
        label="SupportLayerIcon enabled to test native layer handling",
        support_layer_icon=True,
        include_points_mapping=True,
    )
    baseline.unlink()
    return without_mapping, with_layers


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("dist/native-icon-tests"),
    )
    return parser.parse_args()


def main() -> None:
    outputs = build_probes(parse_args().output_dir)
    for output in outputs:
        print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
