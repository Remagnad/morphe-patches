#!/usr/bin/env python3
"""Inspect Xiaomi MTZ archives and compare their icon mask resources."""

from __future__ import annotations

import argparse
import hashlib
import io
import json
import zipfile
from pathlib import Path, PurePosixPath
from typing import Any
import xml.etree.ElementTree as ET

from PIL import Image


def safe_name(value: str) -> str:
    path = PurePosixPath(value.replace("\\", "/"))
    parts = [part for part in path.parts if part not in ("/", ".", "..")]
    return "/".join(parts) or "unnamed"


def archive_entries(data: bytes) -> list[tuple[str, bytes]]:
    """Read the outer MTZ and nested extensionless/regular ZIP archives."""
    found: list[tuple[str, bytes]] = []
    pending: list[tuple[str, bytes, int]] = [("MTZ", data, 0)]
    seen: set[str] = set()

    while pending:
        archive_label, blob, depth = pending.pop(0)
        if depth > 4:
            continue
        try:
            with zipfile.ZipFile(io.BytesIO(blob)) as archive:
                for info in archive.infolist():
                    if info.is_dir():
                        continue
                    content = archive.read(info)
                    label = f"{archive_label}!{info.filename}"
                    found.append((label, content))
                    if depth < 4 and zipfile.is_zipfile(io.BytesIO(content)):
                        digest = hashlib.sha256(content).hexdigest()
                        if digest not in seen:
                            seen.add(digest)
                            pending.append((label, content, depth + 1))
        except zipfile.BadZipFile as error:
            raise ValueError(f"{archive_label} is not a readable ZIP/MTZ archive") from error
    return found


def image_metrics(data: bytes) -> dict[str, Any]:
    with Image.open(io.BytesIO(data)) as source:
        image = source.convert("RGBA")
        alpha = image.getchannel("A")
        extrema = alpha.getextrema()
        histogram = alpha.histogram()
        total = image.width * image.height
        transparent = histogram[0]
        visible = sum(histogram[1:])
        opaque = histogram[255]
        bbox = alpha.getbbox()
        colors = image.getcolors(maxcolors=1_000_000)
        return {
            "format": source.format,
            "size": [image.width, image.height],
            "mode": source.mode,
            "alpha_extrema": list(extrema),
            "transparent_percent": round(100 * transparent / total, 3),
            "visible_percent": round(100 * visible / total, 3),
            "opaque_percent": round(100 * opaque / total, 3),
            "alpha_bbox": list(bbox) if bbox else None,
            "unique_rgba_colors": len(colors) if colors is not None else "more than 1,000,000",
        }


def xml_summary(data: bytes) -> dict[str, Any]:
    root = ET.fromstring(data)
    configs: dict[str, str] = {}
    for element in root.iter():
        if element.tag.rsplit("}", 1)[-1] == "Config":
            name = element.attrib.get("name")
            if name:
                configs[name] = element.attrib.get("value", "")
    points = []
    for element in root.iter():
        if element.tag.rsplit("}", 1)[-1] == "Point":
            points.append(dict(element.attrib))
    return {
        "root": root.tag.rsplit("}", 1)[-1],
        "configs": configs,
        "points_mapping": points,
        "raw": ET.tostring(root, encoding="unicode"),
    }


def inspect_theme(path: Path, output_dir: Path, label: str) -> dict[str, Any]:
    data = path.read_bytes()
    entries = archive_entries(data)
    extracted = output_dir / label
    extracted.mkdir(parents=True, exist_ok=True)

    xml_files: dict[str, Any] = {}
    image_files: dict[str, Any] = {}
    all_labels: list[str] = []
    for archive_label, content in entries:
        all_labels.append(archive_label)
        relative = safe_name(archive_label.replace("!", "/"))
        if zipfile.is_zipfile(io.BytesIO(content)):
            relative += ".archive.zip"
        destination = extracted / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(content)

        suffix = Path(archive_label.split("!")[-1]).suffix.lower()
        if suffix == ".xml":
            try:
                xml_files[archive_label] = xml_summary(content)
            except ET.ParseError as error:
                xml_files[archive_label] = {"parse_error": str(error)}
        elif suffix == ".png":
            try:
                image_files[archive_label] = image_metrics(content)
            except Exception as error:
                image_files[archive_label] = {"image_error": str(error)}

    return {
        "file": path.name,
        "size_bytes": len(data),
        "sha256": hashlib.sha256(data).hexdigest(),
        "entries": all_labels,
        "xml": xml_files,
        "images": image_files,
    }


def compare_themes(reference: dict[str, Any], candidate: dict[str, Any]) -> dict[str, Any]:
    ref_entries = set(reference["entries"])
    cand_entries = set(candidate["entries"])
    ref_images = reference["images"]
    cand_images = candidate["images"]

    image_comparison: dict[str, Any] = {}
    for ref_name, ref_metric in ref_images.items():
        ref_key = ref_name.split("!", 2)[-1]
        match = next(
            (name for name in cand_images if name.split("!", 2)[-1] == ref_key),
            None,
        )
        if match:
            cand_metric = cand_images[match]
            image_comparison[ref_key] = {
                "reference": ref_metric,
                "candidate": cand_metric,
                "same_dimensions": ref_metric.get("size") == cand_metric.get("size"),
            }

    ref_configs = {
        name.split("!")[-1]: details.get("configs", {})
        for name, details in reference["xml"].items()
    }
    cand_configs = {
        name.split("!")[-1]: details.get("configs", {})
        for name, details in candidate["xml"].items()
    }
    xml_comparison = {}
    for name in sorted(set(ref_configs) | set(cand_configs)):
        left, right = ref_configs.get(name, {}), cand_configs.get(name, {})
        xml_comparison[name] = {
            "reference": left,
            "candidate": right,
            "different": left != right,
        }

    return {
        "reference_only_entries": sorted(ref_entries - cand_entries),
        "candidate_only_entries": sorted(cand_entries - ref_entries),
        "matching_entries": sorted(ref_entries & cand_entries),
        "matching_images": image_comparison,
        "xml_configs": xml_comparison,
    }


def theme_section(title: str, theme: dict[str, Any]) -> list[str]:
    lines = [
        f"## {title}",
        "",
        f"- **File:** {theme['file']}",
        f"- **Size:** {theme['size_bytes']:,} bytes",
        f"- **SHA-256:** {theme['sha256']}",
        "",
        "### Archive entries",
        "",
    ]
    lines.extend(f"- {entry}" for entry in theme["entries"])
    lines += ["", "### XML configuration", ""]
    if not theme["xml"]:
        lines.append("No XML files found.")
    for name, details in theme["xml"].items():
        lines.append(f"#### {name}")
        if "parse_error" in details:
            lines.append(f"XML parse error: {details['parse_error']}")
        else:
            lines.append(f"- Root: {details['root']}")
            lines.append("- Config values:")
            for key, value in details["configs"].items():
                rendered = value if len(value) <= 180 else value[:180] + "..."
                lines.append(f"  - {key} = {rendered}")
            lines.append(f"- PointsMapping points: {len(details['points_mapping'])}")
        lines.append("")
    lines += ["### PNG resources", ""]
    if not theme["images"]:
        lines.append("No PNG files found.")
    for name, details in theme["images"].items():
        lines.append(f"- {name}: {json.dumps(details, ensure_ascii=False)}")
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, required=True)
    parser.add_argument("--candidate", type=Path, required=True)
    parser.add_argument("--output", type=Path, default=Path("analysis"))
    args = parser.parse_args()

    args.output.mkdir(parents=True, exist_ok=True)
    reference = inspect_theme(args.reference, args.output / "extracted", "reference")
    candidate = inspect_theme(args.candidate, args.output / "extracted", "candidate")
    comparison = compare_themes(reference, candidate)

    payload = {"reference": reference, "candidate": candidate, "comparison": comparison}
    (args.output / "analysis.json").write_text(
        json.dumps(payload, indent=2, ensure_ascii=False), encoding="utf-8"
    )

    lines = [
        "# Xiaomi MTZ analysis",
        "",
        "The reference theme is the MTZ attached to the GitHub Release. The candidate is built from the current pastel-de-flango branch solely for comparison.",
        "",
    ]
    lines += theme_section("Reference: MN.UI.HY.mtz", reference)
    lines += [""] + theme_section("Candidate: Samsung Squircle", candidate)
    lines += [
        "",
        "## Comparison",
        "",
        f"- Reference entries: **{len(reference['entries'])}**",
        f"- Candidate entries: **{len(candidate['entries'])}**",
        f"- Matching entries: **{len(comparison['matching_entries'])}**",
        f"- Reference-only entries: **{len(comparison['reference_only_entries'])}**",
        f"- Candidate-only entries: **{len(comparison['candidate_only_entries'])}**",
        "",
        "### Reference-only paths",
        "",
    ]
    lines.extend(f"- {name}" for name in comparison["reference_only_entries"][:300])
    lines += ["", "### Candidate-only paths", ""]
    lines.extend(f"- {name}" for name in comparison["candidate_only_entries"][:300])
    lines += ["", "### Matched XML configs", ""]
    for name, details in comparison["xml_configs"].items():
        lines.append(f"#### {name}")
        lines.append(f"- Different: **{details['different']}**")
        lines.append(f"- Reference: {json.dumps(details['reference'], ensure_ascii=False)}")
        lines.append(f"- Candidate: {json.dumps(details['candidate'], ensure_ascii=False)}")
        lines.append("")
    lines += [
        "## Interpretation notes",
        "",
        "- icon_mask.png is inspected as image data, including alpha coverage and bounding box.",
        "- icon_border.png, icon_background.png, and icon_pattern.png are reported independently; a transparent image and a missing image are not treated as equivalent.",
        "- XML values are read from the actual archive rather than inferred from the filename.",
        "- The comparison documents the working theme; it does not assume that its visual design is desirable.",
        "",
    ]
    report = "\n".join(lines)
    (args.output / "report.md").write_text(report, encoding="utf-8")
    print(report)


if __name__ == "__main__":
    main()
