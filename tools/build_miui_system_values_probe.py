#!/usr/bin/env python3
"""Build a 1.0.6-based probe for HyperOS framework icon-normalization dimensions."""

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
        validate_transform_config,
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
        validate_transform_config,
    )

VERSION = "1.0.13"
BASELINE_MASK_SHA256 = "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e"
FRAMEWORK_COMPONENT = "framework-miui-res"
FRAMEWORK_VALUES_PATH = "theme_values.xml"
ICON_CONTENT_DP = "40.000000dp"
IRREGULAR_CONTENT_DP = "50.000000dp"
ICON_SIZE_DP = "50.000000dp"

ROOT_ENTRIES = {
    "description.xml",
    "icons",
    FRAMEWORK_COMPONENT,
    "preview/preview_icons_0.jpg",
}
ICON_ENTRIES = {
    "transform_config.xml",
    MASK_ENTRY,
    BACKGROUND_ENTRY,
    PATTERN_ENTRY,
    BORDER_ENTRY,
}


def make_framework_values() -> bytes:
    """Mirror the three icon-size dimensions used by an existing framework theme."""
    xml = f"""<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<MIUI_Theme_Values>
    <dimen name="customizer_icon_content_size">{ICON_CONTENT_DP}</dimen>
    <dimen name="customizer_irregular_content_size">{IRREGULAR_CONTENT_DP}</dimen>
    <dimen name="customizer_icon_size">{ICON_SIZE_DP}</dimen>
</MIUI_Theme_Values>
"""
    return xml.encode("utf-8")


def rewrite_description(source: bytes) -> bytes:
    text = source.decode("utf-8")
    old_version = "<version><![CDATA[1.0.6]]></version>"
    if text.count(old_version) != 1:
        raise ValueError("Expected exactly one 1.0.6 version field")
    text = text.replace(old_version, f"<version><![CDATA[{VERSION}]]></version>")

    replacements = (
        (
            "<description><![CDATA[Exact One UI Home squircle contour. "
            "Original app artwork is preserved.]]></description>",
            "<description><![CDATA[One UI squircle with MIUI system irregular-icon content sizing.]]></description>",
        ),
        (
            "<description locale=\"en_US\"><![CDATA[Exact One UI Home squircle "
            "contour. Keeps original app artwork.]]></description>",
            "<description locale=\"en_US\"><![CDATA[One UI squircle with MIUI system irregular-icon content sizing.]]></description>",
        ),
        (
            "<description locale=\"pt_BR\"><![CDATA[Contorno squircle exato "
            "do One UI Home. Mantém a arte original dos aplicativos.]]></description>",
            "<description locale=\"pt_BR\"><![CDATA[Squircle One UI com ajuste do tamanho da arte de ícones irregulares.]]></description>",
        ),
    )
    for old, new in replacements:
        if text.count(old) != 1:
            raise ValueError("Unexpected baseline description")
        text = text.replace(old, new)
    return text.encode("utf-8")


def build_framework_component() -> bytes:
    """Package theme_values.xml under the framework-miui-res component."""
    stream = io.BytesIO()
    with zipfile.ZipFile(
        stream, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9
    ) as module:
        module.writestr(FRAMEWORK_VALUES_PATH, make_framework_values())
    return stream.getvalue()


def build_probe(output: Path) -> Path:
    baseline = output.parent / ".samsung-squircle-1.0.6-baseline.mtz"
    build_mtz(baseline)
    try:
        with zipfile.ZipFile(baseline, "r") as mtz:
            if set(mtz.namelist()) != {
                "description.xml", "icons", "preview/preview_icons_0.jpg"
            }:
                raise ValueError("The 1.0.6 outer package structure changed")
            description = rewrite_description(mtz.read("description.xml"))
            icons_bytes = mtz.read("icons")
            preview = mtz.read("preview/preview_icons_0.jpg")

        output.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(
            output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9
        ) as mtz:
            mtz.writestr("description.xml", description)
            mtz.writestr("icons", icons_bytes)
            mtz.writestr(FRAMEWORK_COMPONENT, build_framework_component())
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

            transform = icons.read("transform_config.xml")
            validate_transform_config(transform)
            root = ET.fromstring(transform)
            if root.findall("OverridedIrregularContentWidth") or root.findall(
                "OverridedIrregularContentHeight"
            ):
                raise ValueError("The failed 1.0.11 transform overrides must not be present")
            for name in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(icons.read(name))) as image:
                    if image.size != (432, 432):
                        raise ValueError(f"Unexpected auxiliary layer size: {name}")
                    if image.getchannel("A").getextrema() != (0, 0):
                        raise ValueError(f"Auxiliary layer must remain transparent: {name}")

        with zipfile.ZipFile(io.BytesIO(mtz.read(FRAMEWORK_COMPONENT)), "r") as module:
            if set(module.namelist()) != {FRAMEWORK_VALUES_PATH}:
                raise ValueError("framework-miui-res must contain only theme_values.xml")
            values = ET.fromstring(module.read(FRAMEWORK_VALUES_PATH))
            if values.tag != "MIUI_Theme_Values":
                raise ValueError("Unexpected framework theme-values root")
            dimensions = {
                node.attrib.get("name"): (node.text or "").strip()
                for node in values.findall("dimen")
            }
            expected = {
                "customizer_icon_content_size": ICON_CONTENT_DP,
                "customizer_irregular_content_size": IRREGULAR_CONTENT_DP,
                "customizer_icon_size": ICON_SIZE_DP,
            }
            if dimensions != expected:
                raise ValueError(f"Unexpected framework icon dimensions: {dimensions}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        type=Path,
        default=Path("dist/samsung-squircle-1.0.13-framework-values.mtz"),
    )
    return parser.parse_args()


def main() -> None:
    output = build_probe(parse_args().output)
    print(f"Built and validated: {output} ({output.stat().st_size:,} bytes)")


if __name__ == "__main__":
    main()
