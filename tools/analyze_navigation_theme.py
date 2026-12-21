#!/usr/bin/env python3
"""Inspect navigation-related resources in nested Xiaomi MTZ components."""

from __future__ import annotations

import argparse
import hashlib
import io
import json
import re
import zipfile
from pathlib import Path, PurePosixPath
from typing import Any
import xml.etree.ElementTree as ET

from PIL import Image

NAV_RE = re.compile(
    r"(sysbar|navigation|nav[_-]?bar|navbar|gesture|"
    r"(?:^|[_./-])(back|home|recent)(?:[_./-]|$)|"
    r"back.*button|button.*back)",
    re.IGNORECASE,
)
IMAGE_SUFFIXES = {".png", ".webp", ".jpg", ".jpeg", ".bmp", ".gif"}


def safe_name(value: str) -> str:
    path = PurePosixPath(value.replace("\\", "/"))
    parts = [part for part in path.parts if part not in ("/", ".", "..")]
    return "/".join(parts) or "unnamed"


def read_nested_archives(data: bytes) -> tuple[list[dict[str, Any]], list[str]]:
    """Walk the MTZ and every nested ZIP, retaining the component path."""
    pending: list[tuple[str, bytes, int]] = [("MTZ", data, 0)]
    seen: set[str] = set()
    entries: list[dict[str, Any]] = []
    root_entries: list[str] = []

    while pending:
        archive_label, blob, depth = pending.pop(0)
        if depth > 5:
            continue
        try:
            with zipfile.ZipFile(io.BytesIO(blob)) as archive:
                for info in archive.infolist():
                    if info.is_dir():
                        continue
                    content = archive.read(info)
                    label = f"{archive_label}!{info.filename}"
                    if depth == 0:
                        root_entries.append(info.filename)
                    entries.append({
                        "label": label,
                        "name": info.filename,
                        "size": len(content),
                        "sha256": hashlib.sha256(content).hexdigest(),
                        "depth": depth,
                        "content": content,
                    })
                    if depth < 5 and zipfile.is_zipfile(io.BytesIO(content)):
                        digest = hashlib.sha256(content).hexdigest()
                        if digest not in seen:
                            seen.add(digest)
                            pending.append((label, content, depth + 1))
        except zipfile.BadZipFile as error:
            raise ValueError(f"{archive_label} is not a readable ZIP/MTZ archive") from error

    return entries, root_entries


def resource_component(label: str) -> str:
    parts = label.split("!")
    return parts[1] if len(parts) >= 3 else "MTZ root"


def inspect_resource(entry: dict[str, Any]) -> dict[str, Any]:
    label = entry["label"]
    content = entry["content"]
    suffix = Path(entry["name"]).suffix.lower()
    details: dict[str, Any] = {
        "path": label,
        "component": resource_component(label),
        "size": len(content),
        "sha256": entry["sha256"],
        "type": suffix.lstrip(".") or "extensionless",
    }

    if suffix == ".xml":
        try:
            root = ET.fromstring(content)
            details["xml_root"] = root.tag.rsplit("}", 1)[-1]
            details["xml"] = ET.tostring(root, encoding="unicode")
        except (ET.ParseError, UnicodeDecodeError) as error:
            details["xml_parse_error"] = str(error)
            try:
                details["xml_text"] = content.decode("utf-8")[:20000]
            except UnicodeDecodeError:
                details["xml_binary"] = True
    elif suffix in IMAGE_SUFFIXES:
        try:
            with Image.open(io.BytesIO(content)) as source:
                image = source.convert("RGBA")
                alpha = image.getchannel("A")
                histogram = alpha.histogram()
                total = image.width * image.height
                bbox = alpha.getbbox()
                details["image"] = {
                    "format": source.format,
                    "width": image.width,
                    "height": image.height,
                    "mode": source.mode,
                    "alpha_bbox": list(bbox) if bbox else None,
                    "transparent_percent": round(100 * histogram[0] / total, 3),
                    "opaque_percent": round(100 * histogram[255] / total, 3),
                }
        except Exception as error:
            details["image_error"] = str(error)

    return details


def write_report(reference_path: Path, candidate_path: Path, output_dir: Path) -> dict[str, Any]:
    output_dir.mkdir(parents=True, exist_ok=True)
    reference_entries, reference_root = read_nested_archives(reference_path.read_bytes())
    candidate_entries, candidate_root = read_nested_archives(candidate_path.read_bytes())

    def summarize(path: Path, root_entries: list[str], entries: list[dict[str, Any]]) -> dict[str, Any]:
        def is_navigation_resource(entry: dict[str, Any]) -> bool:
            if entry["depth"] == 0 or zipfile.is_zipfile(io.BytesIO(entry["content"])):
                return False
            if NAV_RE.search(entry["name"]):
                return True
            # SystemUI stores weighted nav layouts in a generically named XML.
            return (
                Path(entry["name"]).name.lower() == "theme_values.xml"
                and b"config_navBarLayout" in entry["content"]
            )

        matches = [entry for entry in entries if is_navigation_resource(entry)]
        inspected = [inspect_resource(entry) for entry in matches]
        return {
            "file": path.name,
            "size": path.stat().st_size,
            "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
            "root_entries": root_entries,
            "nested_entry_count": len(entries),
            "navigation_resource_count": len(inspected),
            "resources": inspected,
            "_matches": matches,
        }

    reference = summarize(reference_path, reference_root, reference_entries)
    candidate = summarize(candidate_path, candidate_root, candidate_entries)

    def basename_key(item: dict[str, Any]) -> str:
        return item["name"].replace("\\", "/").lower()

    ref_keys = {basename_key(item) for item in reference["_matches"]}
    cand_keys = {basename_key(item) for item in candidate["_matches"]}
    shared = sorted(ref_keys & cand_keys)
    reference_only = sorted(ref_keys - cand_keys)
    candidate_only = sorted(cand_keys - ref_keys)

    bundle_path = output_dir / "navigation-assets.zip"
    with zipfile.ZipFile(bundle_path, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as bundle:
        for label, summary in (("reference", reference), ("candidate", candidate)):
            for item in summary["_matches"]:
                stored = safe_name(f"{label}/{item['label'].replace('!', '/')}")
                bundle.writestr(stored, item["content"])

    payload = {
        "reference": {k: v for k, v in reference.items() if not k.startswith("_")},
        "candidate": {k: v for k, v in candidate.items() if not k.startswith("_")},
        "comparison": {
            "matching_resource_names": shared,
            "reference_only_resource_names": reference_only,
            "candidate_only_resource_names": candidate_only,
        },
    }
    (output_dir / "analysis.json").write_text(
        json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    lines = [
        "# Testnet HOS3 navigation resource analysis",
        "",
        "This report inspects the exact Testnet MTZ uploaded to the template release and compares it with our current Samsung-style probe.",
        "",
    ]

    for title, summary in (("Testnet reference", reference), ("Our current theme", candidate)):
        lines += [
            f"## {title}",
            "",
            f"- File: {summary['file']}",
            f"- Size: {summary['size']:,} bytes",
            f"- SHA-256: {summary['sha256']}",
            f"- Root MTZ entries: {', '.join(summary['root_entries'])}",
            f"- Nested entries inspected: {summary['nested_entry_count']}",
            f"- Navigation-related resources found: {summary['navigation_resource_count']}",
            "",
        ]
        if not summary["resources"]:
            lines.extend(["No navigation-related resource names matched.", ""])
            continue
        for resource in summary["resources"]:
            lines += [
                f"### {resource['path']}",
                "",
                f"- Component: {resource['component']}",
                f"- Type: {resource['type']}",
                f"- Size: {resource['size']:,} bytes",
                f"- SHA-256: {resource['sha256']}",
            ]
            if "xml_root" in resource:
                lines += ["- XML root: " + resource["xml_root"], ""]
                lines.extend("    " + line for line in resource.get("xml", "").splitlines())
            elif "xml_parse_error" in resource:
                lines.append(f"- XML parse note: {resource['xml_parse_error']}")
                if resource.get("xml_text"):
                    lines.extend("    " + line for line in resource["xml_text"].splitlines())
            if "image" in resource:
                lines.append("- Image: " + json.dumps(resource["image"], ensure_ascii=False))
            if "image_error" in resource:
                lines.append(f"- Image decode error: {resource['image_error']}")
            lines.append("")

    lines += [
        "## Resource-name comparison",
        "",
        f"- Matching basenames: {len(shared)}",
        f"- Testnet-only basenames: {len(reference_only)}",
        f"- Our-theme-only basenames: {len(candidate_only)}",
        "",
        "### Testnet-only resources",
        "",
    ]
    lines.extend(f"- {name}" for name in reference_only)
    lines += ["", "### Our-theme-only resources", ""]
    lines.extend(f"- {name}" for name in candidate_only)
    lines += [
        "",
        "## Interpretation",
        "",
        "- The outer MTZ entry containing a nested archive identifies the theme component.",
        "- XML resources are reported from the actual theme payload, not inferred from APK resource names.",
        "- Raster dimensions and alpha bounds are measured from decoded image bytes.",
        "- Original navigation-related files from both themes are preserved in navigation-assets.zip.",
        "",
    ]

    report = "\n".join(lines)
    (output_dir / "report.md").write_text(report, encoding="utf-8")
    print(report)
    return payload


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference", type=Path, required=True)
    parser.add_argument("--candidate", type=Path, required=True)
    parser.add_argument("--output", type=Path, default=Path("analysis"))
    args = parser.parse_args()
    write_report(args.reference, args.candidate, args.output)


if __name__ == "__main__":
    main()
