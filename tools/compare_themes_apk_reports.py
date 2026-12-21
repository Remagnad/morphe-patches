#!/usr/bin/env python3
"""Compare two Xiaomi Themes APK analysis report directories."""
from __future__ import annotations
import argparse
import csv
from pathlib import Path

FIELDS = ("type", "name", "targetActivity", "exported", "enabled", "permission", "actions", "categories", "data")

def load_components(path: Path):
    with path.open(encoding="utf-8", newline="") as stream:
        return {(r.get("type", ""), r.get("name", "")): r for r in csv.DictReader(stream)}

def load_lines(path: Path):
    if not path.is_file():
        return set()
    return {x.strip() for x in path.read_text(encoding="utf-8", errors="replace").splitlines() if x.strip()}

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--older", required=True, type=Path)
    p.add_argument("--newer", required=True, type=Path)
    p.add_argument("--older-label", default="3.0.2.23")
    p.add_argument("--newer-label", default="3.0.2.34")
    p.add_argument("--output", required=True, type=Path)
    a = p.parse_args()

    old = load_components(a.older / "manifest-components.csv")
    new = load_components(a.newer / "manifest-components.csv")
    old_keys, new_keys = set(old), set(new)
    added, removed, changed = sorted(new_keys - old_keys), sorted(old_keys - new_keys), []

    for key in sorted(old_keys & new_keys):
        diffs = [field for field in FIELDS if old[key].get(field, "") != new[key].get(field, "")]
        if diffs:
            changed.append((key, diffs))

    old_dex, new_dex = load_lines(a.older / "dex-keyword-hits.txt"), load_lines(a.newer / "dex-keyword-hits.txt")
    old_src, new_src = load_lines(a.older / "source-code-index.txt"), load_lines(a.newer / "source-code-index.txt")
    old_res, new_res = load_lines(a.older / "resource-path-index.txt"), load_lines(a.newer / "resource-path-index.txt")

    lines = [
        "# Xiaomi Themes 3.0.2.23 vs 3.0.2.34", "",
        "Static comparison of the two APKs published in the repository release.",
        "This identifies structural and string-level differences; it does not by itself prove runtime behavior.", "",
        "## Summary", "",
        f"- Components indexed in {a.older_label}: {len(old_keys)}",
        f"- Components indexed in {a.newer_label}: {len(new_keys)}",
        f"- Added / removed / changed declarations: {len(added)} / {len(removed)} / {len(changed)}",
        f"- DEX string matches: {len(old_dex)} -> {len(new_dex)}",
        f"- JADX source-index lines: {len(old_src)} -> {len(new_src)}",
        f"- Theme-related APK paths: {len(old_res)} -> {len(new_res)}", "",
        "## Added components", "",
    ]
    if added:
        for kind, name in added:
            row = new[(kind, name)]
            lines.append(f"- {kind}: {name}; target={row.get('targetActivity') or '—'}; exported={row.get('exported')}; permission={row.get('permission') or '—'}")
    else:
        lines.append("- None found in the filtered component index.")

    lines += ["", "## Removed components", ""]
    if removed:
        for kind, name in removed:
            row = old[(kind, name)]
            lines.append(f"- {kind}: {name}; target={row.get('targetActivity') or '—'}; exported={row.get('exported')}; permission={row.get('permission') or '—'}")
    else:
        lines.append("- None found in the filtered component index.")

    lines += ["", "## Changed component declarations", ""]
    if changed:
        for (kind, name), diffs in changed:
            lines.append(f"### {kind}: {name}")
            for field in diffs:
                lines.append(f"- {field}: {old[(kind, name)].get(field) or '—'} -> {new[(kind, name)].get(field) or '—'}")
    else:
        lines.append("No declaration changes found in the filtered component index.")

    sections = [
        ("DEX strings only in newer version", new_dex - old_dex, 250),
        ("DEX strings only in older version", old_dex - new_dex, 250),
        ("JADX source-index lines only in newer version", new_src - old_src, 150),
        ("Theme-related archive paths only in newer version", new_res - old_res, 150),
    ]
    for title, values, limit in sections:
        lines += ["", f"## {title}", ""]
        lines.extend(f"- {value}" for value in sorted(values)[:limit])
        if not values:
            lines.append("- None.")

    lines += [
        "", "## Interpretation cautions", "",
        "- An intent filter or PackageManager resolution is not proof that a component is exported.",
        "- An exported alias does not prove that it imports a persistent local theme.",
        "- String matches are navigation clues, not proof that a code path is reachable.",
        "- Runtime import/apply behavior must be distinguished from temporary preview/composite behavior.",
        "- This comparison does not modify either APK or attempt to bypass DRM or license checks.", "",
    ]
    a.output.parent.mkdir(parents=True, exist_ok=True)
    a.output.write_text("\\n".join(lines), encoding="utf-8")
    print(f"Comparison written to {a.output}")
    print(f"Components added/removed/changed: {len(added)}/{len(removed)}/{len(changed)}")
    print(f"DEX strings only in newer: {len(new_dex - old_dex)}")

if __name__ == "__main__":
    main()
