#!/usr/bin/env python3
"""Focused manifest and source-surface analysis for Xiaomi Themes APKs."""
from __future__ import annotations
import argparse
import csv
import re
from collections import Counter
from pathlib import Path
import xml.etree.ElementTree as ET

ANDROID = "{http://schemas.android.com/apk/res/android}"
COMPONENT_TAGS = {"activity", "activity-alias", "service", "receiver", "provider"}
SOURCE_SUFFIXES = {".java", ".kt", ".smali"}
IMPORT_PATTERNS = [re.compile(p, re.I) for p in (
    r"\.mtz\b", r"ThemeImport", r"ImportTheme", r"importTheme", r"importMtz",
    r"importMTZ", r"ASYNC_IMPORT_THEME_PATH", r"CLASSIC_THEME_LOCAL_ID",
    r"ApplyThemeForScreenshot", r"support3\.0", r"theme_file_path",
    r"ACTION_VIEW", r"ACTION_GET_CONTENT", r"ACTION_OPEN_DOCUMENT",
    r"getContentResolver", r"ContentResolver", r"FileProvider",
    r"openInputStream", r"openFileDescriptor", r"grantUriPermission",
    r"ZipInputStream", r"ZipFile", r"extractTo", r"canonicalPath",
    r"getCanonicalFile", r"getCanonicalPath", r"LocalResource",
    r"local.{0,40}theme", r"theme.{0,40}local",
    r"ContentValues", r"SQLiteDatabase", r"insertOrThrow",
    r"ASYNC_IMPORT", r"IMPORT_THEME",
)]

def a(node: ET.Element, name: str) -> str:
    return node.attrib.get(ANDROID + name, "") if node is not None else ""

def shown(value: str) -> str:
    return value if value else "(not declared)"

def filter_details(node: ET.Element) -> str:
    parts = []
    for index, fil in enumerate(node.findall("intent-filter"), 1):
        actions = sorted({a(x, "name") for x in fil.findall("action") if a(x, "name")})
        cats = sorted({a(x, "name") for x in fil.findall("category") if a(x, "name")})
        datas = []
        for data in fil.findall("data"):
            attrs = []
            for key in ("scheme", "host", "port", "mimeType", "path", "pathPrefix", "pathPattern", "ssp", "sspPrefix"):
                value = a(data, key)
                if value:
                    attrs.append(f"{key}={value}")
            if attrs:
                datas.append(",".join(attrs))
        parts.append(
            f"filter#{index}: actions=[{'; '.join(actions)}] "
            f"categories=[{'; '.join(cats)}] data=[{' | '.join(datas)}]"
        )
    return " || ".join(parts)

def collect_manifest(manifest: Path):
    root = ET.parse(manifest).getroot()
    sdk = root.find("uses-sdk")
    app = root.find("application")
    meta = {
        "package": root.attrib.get("package", ""),
        "versionName": a(root, "versionName"),
        "versionCode": a(root, "versionCode"),
        "minSdk": a(sdk, "minSdkVersion"),
        "targetSdk": a(sdk, "targetSdkVersion"),
        "applicationPermission": a(app, "permission"),
    }
    uses = sorted({
        a(x, "name") for x in root
        if x.tag in {"uses-permission", "uses-permission-sdk-23", "uses-permission-sdk-m"}
        and a(x, "name")
    })
    declared = sorted({
        a(x, "name") + (" [protectionLevel=" + a(x, "protectionLevel") + "]" if a(x, "protectionLevel") else "")
        for x in root if x.tag == "permission" and a(x, "name")
    })
    components = []
    if app is not None:
        for node in app.iter():
            if node.tag not in COMPONENT_TAGS:
                continue
            row = {
                "type": node.tag, "name": a(node, "name"),
                "targetActivity": a(node, "targetActivity"),
                "exported": shown(a(node, "exported")),
                "enabled": shown(a(node, "enabled")),
                "permission": a(node, "permission") or a(app, "permission"),
                "readPermission": a(node, "readPermission"),
                "writePermission": a(node, "writePermission"),
                "authorities": a(node, "authorities"),
                "grantUriPermissions": shown(a(node, "grantUriPermissions")),
                "directBootAware": shown(a(node, "directBootAware")),
                "process": a(node, "process"),
                "initOrder": a(node, "initOrder"),
                "intentFilters": filter_details(node),
            }
            path_perms = []
            for pp in node.findall("path-permission"):
                bits = [f"{key}={a(pp,key)}" for key in
                        ("path", "pathPrefix", "pathPattern", "permission", "readPermission", "writePermission") if a(pp,key)]
                if bits:
                    path_perms.append(",".join(bits))
            row["pathPermissions"] = " | ".join(path_perms)
            components.append(row)
    return meta, uses, declared, components

def scan_sources(source_root: Path, out: Path):
    all_files = [p for p in source_root.rglob("*") if p.is_file() and p.suffix.lower() in SOURCE_SUFFIXES]
    app_files = [p for p in all_files if "com/android/thememanager" in p.relative_to(source_root).as_posix().lower()]
    selected = app_files if app_files else all_files
    counts = Counter()
    file_rows, line_rows = [], []
    for path in selected[:30000]:
        try:
            lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        except OSError:
            continue
        rel = path.relative_to(source_root).as_posix()
        hits = 0
        for number, line in enumerate(lines, 1):
            matches = [p.pattern for p in IMPORT_PATTERNS if p.search(line)]
            if not matches:
                continue
            hits += 1
            counts.update(matches)
            compact = " ".join(line.strip().split())
            if len(compact) > 260:
                compact = compact[:257] + "..."
            line_rows.append(f"{rel}:{number} | {', '.join(matches)} | {compact}")
            if len(line_rows) >= 900:
                break
        if hits:
            file_rows.append((hits, rel))
        if len(line_rows) >= 900:
            break
    file_rows.sort(reverse=True)
    index = [
        "# Source references related to MTZ import and Android file intake", "",
        f"Source root: {source_root}",
        f"Files scanned: {min(len(selected), 30000)}",
        f"Matched source files: {len(file_rows)}",
        f"Captured matching lines: {len(line_rows)}", "",
        "## Highest-density source files", "",
    ]
    index.extend(f"- {count} hits — {name}" for count, name in file_rows[:100])
    index += ["", "## Matching source lines", ""]
    index.extend(f"- {line}" for line in line_rows)
    (out / "source-import-surface.md").write_text("\n".join(index) + "\n", encoding="utf-8")
    return file_rows, line_rows, counts

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--jadx-dir", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    jd, out = args.jadx_dir.resolve(), args.output.resolve()
    manifest = next((p for p in (jd / "resources/AndroidManifest.xml", jd / "AndroidManifest.xml") if p.is_file()), None)
    if manifest is None:
        parser.error(f"Decoded AndroidManifest.xml not found under {jd}")
    source_root = jd / "sources"
    if not source_root.is_dir():
        parser.error(f"JADX sources directory not found under {jd}")
    out.mkdir(parents=True, exist_ok=True)
    meta, uses, declared, components = collect_manifest(manifest)
    file_rows, line_rows, _ = scan_sources(source_root, out)

    fields = ["type", "name", "targetActivity", "exported", "enabled", "permission",
              "readPermission", "writePermission", "authorities", "grantUriPermissions",
              "directBootAware", "process", "initOrder", "intentFilters", "pathPermissions"]
    with (out / "component-surface.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields)
        writer.writeheader()
        writer.writerows(components)
    permission_lines = ["Requested permissions:"] + uses + ["", "Declared app permissions:"] + declared
    (out / "uses-permissions.txt").write_text("\n".join(permission_lines) + "\n", encoding="utf-8")

    exported = [c for c in components if c["exported"] == "true"]
    undeclared = [c for c in components if c["exported"] == "(not declared)"]
    providers = [c for c in components if c["type"] == "provider"]
    import_routes = []
    for c in exported:
        filters = c["intentFilters"].lower()
        if c["type"] in {"activity", "activity-alias"} and any(token in filters for token in (
            "android.intent.action.view", "android.intent.action.get_content",
            "android.intent.action.open_document", "mimetype=", "scheme=content", "scheme=file"
        )):
            import_routes.append(c)
    provider_candidates = [c for c in providers if c["exported"] == "true" or c["grantUriPermissions"] == "true"]

    report = [
        "# Xiaomi Themes 3.4.9.7 Global — manifest and import surface", "",
        "Static triage of the release APK. This maps declared entry points and code references; it does not prove runtime reachability or establish a vulnerability.", "",
        "## Decoded package metadata", "",
        f"- Package: {meta['package'] or 'not declared'}",
        f"- Version name: {meta['versionName'] or 'not declared'}",
        f"- Version code: {meta['versionCode'] or 'not declared'}",
        f"- minSdk: {meta['minSdk'] or 'not declared'}",
        f"- targetSdk: {meta['targetSdk'] or 'not declared'}",
        f"- Application-level permission: {meta['applicationPermission'] or 'none declared'}",
        f"- Total manifest components: {len(components)}",
        f"- Explicitly exported components: {len(exported)}",
        f"- Components with exported not declared: {len(undeclared)}",
        f"- Content providers: {len(providers)}", "",
        "## Potential external import activities", "",
    ]
    if import_routes:
        report.extend(f"- {c['type']} {c['name']} — permission {c['permission'] or 'none'}; {c['intentFilters']}" for c in import_routes)
    else:
        report.append("No explicitly exported activity/alias matched VIEW/GET_CONTENT/OPEN_DOCUMENT, MIME, file-scheme, or content-scheme filters.")
    report += ["", "## Exported components (complete list)", ""]
    if exported:
        report.extend(
            f"- {c['type']} {c['name']} — permission {c['permission'] or 'none'}; "
            f"authorities {c['authorities'] or '—'}; {c['intentFilters'] or 'no intent filter'}"
            for c in exported
        )
    else:
        report.append("No components explicitly declared android:exported=true.")
    report += ["", "## Provider and URI-grant surface", ""]
    if provider_candidates:
        report.extend(
            f"- {c['name']} — exported {c['exported']}, authority {c['authorities'] or '—'}, "
            f"grantUriPermissions {c['grantUriPermissions']}, read permission {c['readPermission'] or '—'}, "
            f"write permission {c['writePermission'] or '—'}, path permissions {c['pathPermissions'] or '—'}"
            for c in provider_candidates
        )
    else:
        report.append("No provider declared exported or grantUriPermissions=true.")
    report += [
        "", "## Components whose exported value is not declared", "",
        "The literal manifest value is preserved. Do not assume these are externally callable; effective behavior depends on component type, intent filters, and target SDK/platform rules.",
    ]
    report.extend(f"- {c['type']} {c['name']} — {c['intentFilters'] or 'no intent filter'}" for c in undeclared[:150])
    if not undeclared:
        report.append("- None.")
    report += [
        "", "## Source-code triage", "",
        f"- Matching source files: {len(file_rows)}",
        f"- Captured source lines: {len(line_rows)}",
        "- Detailed line index: source-import-surface.md",
        "- Focused JADX files: sibling focused-source/ directory.",
        "", "## Permissions", "",
        "- Full list: uses-permissions.txt",
        "", "## Follow-up priorities", "",
        "1. Trace exported VIEW/GET_CONTENT/OPEN_DOCUMENT handlers to the real importer and determine whether the imported theme enters the local catalog.",
        "2. Inspect provider authorities, exported state, URI grants, and path-permission rules; provider existence alone is not a vulnerability.",
        "3. Trace ContentResolver/InputStream handling and ZIP/MTZ extraction, especially path normalization and archive-entry validation.",
        "4. Trace database/catalog writes and success callbacks to distinguish persistent import from temporary preview or composite application.",
        "5. Validate candidate behavior in an isolated test environment. No endpoint is labeled vulnerable solely from a string match or manifest declaration.",
        "", "## Files", "",
        "- component-surface.csv: all declared Activities, aliases, Services, Receivers, and Providers.",
        "- uses-permissions.txt: requested and app-declared permissions.",
        "- source-import-surface.md: source references around import, URI, file, archive, and persistence APIs.",
        "- report.md: baseline package, component, DEX, and resource index.",
        "- focused-source/INDEX.md: selected JADX source files.", "",
    ]
    (out / "surface-review.md").write_text("\n".join(report), encoding="utf-8")
    print(f"Components: {len(components)}; exported: {len(exported)}; providers: {len(providers)}")
    print(f"Potential import activities: {len(import_routes)}")
    print(f"Matched source files/lines: {len(file_rows)}/{len(line_rows)}")

if __name__ == "__main__":
    main()
