#!/usr/bin/env python3
"""Extract focused Xiaomi Themes decompiled sources for import-path analysis."""
from __future__ import annotations
import argparse
import re
from pathlib import Path

NAME_HINTS = (
    "ThemeImportManager",
    "ThemeImportHandler",
    "ThemeResourceImportObserver",
    "ApplyThemeForScreenshot",
    "ThemeResourceTabActivity",
    "ThemeDetailActivity",
    "LocalResourceDetailFragment",
    "ThirdPartyPickersActivity",
    "ResourceExchangeActivity",
    "ThemeImport",
    "ImportTheme",
)
PATTERN = re.compile(
    r"ASYNC_IMPORT_THEME_PATH|CLASSIC_THEME_LOCAL_ID|"
    r"ThemeImportManager|ThemeImportHandler|ThemeResourceImportObserver|"
    r"theme_file_path|api_called_from|apply_directly_api_called_from|"
    r"theme_apply_flags|theme_remove_flags|"
    r"theme/\.data/import/theme/|ViewLocalResource|"
    r"onImportSuccessful|import completion and apply|"
    r"importTheme|importMtz|importMTZ|\.mtz",
    re.IGNORECASE,
)
SOURCE_SUFFIXES = {".java", ".kt", ".smali"}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--jadx-dir", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()

    source_root = args.jadx_dir.resolve() / "sources"
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    if not source_root.is_dir():
        parser.error(f"JADX source directory not found: {source_root}")

    candidates = []
    for path in source_root.rglob("*"):
        if not path.is_file() or path.suffix.lower() not in SOURCE_SUFFIXES:
            continue
        rel = path.relative_to(source_root)
        if "com/android/thememanager" not in rel.as_posix():
            continue
        name_hit = any(h.lower() in path.name.lower() for h in NAME_HINTS)
        path_hint = any(h in rel.as_posix().lower() for h in (
            "com/android/thememanager/basemodule/unzip/",
            "com/android/thememanager/basemodule/network/",
            "com/android/thememanager/network/",
        ))
        try:
            content = path.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        matches = [(i, line.rstrip()) for i, line in enumerate(content.splitlines(), 1) if PATTERN.search(line)]
        if name_hit or path_hint or matches:
            candidates.append((name_hit or path_hint, len(matches), path, rel, content, matches))

    candidates.sort(key=lambda x: (not x[0], -x[1], x[3].as_posix()))
    candidates = candidates[:80]
    index = [
        "# Focused Xiaomi Themes source extraction",
        "",
        "JADX source files include local MTZ import, importer package, public screenshot alias, network helpers when matched, and local-resource routing.",
        "A source match is a navigation clue; inspect call sites and runtime behavior before treating it as an exposed import API.",
        "",
        f"Selected files: {len(candidates)}",
        "",
    ]

    for name_hit, match_count, path, rel, content, matches in candidates:
        destination = output / rel
        destination.parent.mkdir(parents=True, exist_ok=True)
        if len(content.encode("utf-8")) <= 180_000:
            destination.write_text(content, encoding="utf-8")
            kind = "full source"
        else:
            lines = content.splitlines()
            selected = set()
            for line_no, _ in matches:
                selected.update(range(max(1, line_no - 28), min(len(lines), line_no + 28) + 1))
            excerpt = [
                f"// Excerpts from {rel.as_posix()} (large source file; original lines preserved below)",
                "",
            ]
            last = 0
            for number in sorted(selected):
                if number > last + 1:
                    excerpt.append(f"// ... omitted lines {last + 1}-{number - 1} ...")
                excerpt.append(f"{number}: {lines[number - 1]}")
                last = number
            destination.write_text("\n".join(excerpt) + "\n", encoding="utf-8")
            kind = "context excerpts"

        index += [
            f"## {rel.as_posix()}",
            "",
            f"- Selection: {'filename match' if name_hit else 'content match'}",
            f"- Matched source lines: {match_count}",
            f"- Saved as: {kind}",
            f"- Output: {rel.as_posix()}",
            "",
        ]
        if matches:
            index += ["Matched lines:", ""]
            for number, line in matches[:80]:
                compact = " ".join(line.strip().split())
                if len(compact) > 220:
                    compact = compact[:217] + "..."
                index.append(f"- L{number}: {compact}")
            index.append("")

    (output / "INDEX.md").write_text("\n".join(index), encoding="utf-8")
    print(f"Focused source files extracted: {len(candidates)}")
    print(f"Index: {output / 'INDEX.md'}")


if __name__ == "__main__":
    main()
