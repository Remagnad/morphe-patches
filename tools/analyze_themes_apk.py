#!/usr/bin/env python3
"""Compact static-analysis indexer for a Xiaomi Themes APK."""
from __future__ import annotations
import argparse, csv, hashlib, re, zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

A = "{http://schemas.android.com/apk/res/android}"
DEX_PATTERNS = [re.compile(p, re.I) for p in (
    r"ApplyThemeForScreenshot", r"support3\.0", r"theme_file_path",
    r"api_called_from", r"theme_apply_flags", r"theme_remove_flags",
    r"ThemeResourceTabActivity", r"ThemeDetailActivity", r"MineResourceTabActivity",
    r"\.mtz\b", r"import.{0,48}theme", r"theme.{0,48}import",
    r"local.{0,48}theme", r"theme.{0,48}local", r"backup.{0,48}theme",
    r"theme.{0,48}backup", r"resource.{0,48}theme", r"theme.{0,48}resource",
)]
SRC_PATTERNS = [re.compile(p, re.I) for p in (
    r"ApplyThemeForScreenshot", r"support3\.0", r"theme_file_path",
    r"api_called_from", r"theme_apply_flags", r"theme_remove_flags", r"\.mtz\b",
    r"import.{0,64}theme", r"theme.{0,64}import", r"local.{0,64}theme",
    r"theme.{0,64}local", r"ThemeResourceTabActivity", r"ThemeDetailActivity",
    r"MineResourceTabActivity", r"FileProvider", r"ContentResolver", r"content://",
)]
RES_PATTERN = re.compile(r"(mtz|theme|import|local|resource|backup)", re.I)

def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()

def attr(node, name):
    return node.attrib.get(A + name)

def read_manifest(jadx_dir: Path):
    paths = [jadx_dir / "resources/AndroidManifest.xml", jadx_dir / "AndroidManifest.xml"]
    manifest = next((p for p in paths if p.is_file()), None)
    if manifest is None:
        return {}, [], [], None
    try:
        root = ET.parse(manifest).getroot()
    except ET.ParseError as exc:
        return {}, [], [], f"Manifest parse failed: {exc}"
    info = {
        "package": root.attrib.get("package", ""),
        "versionCode": attr(root, "versionCode") or "",
        "versionName": attr(root, "versionName") or "",
        "sharedUserId": attr(root, "sharedUserId") or "",
    }
    sdk = root.find("uses-sdk")
    if sdk is not None:
        info["minSdkVersion"] = attr(sdk, "minSdkVersion") or ""
        info["targetSdkVersion"] = attr(sdk, "targetSdkVersion") or ""
    perms = []
    for node in root:
        if node.tag in ("uses-permission", "uses-permission-sdk-23", "permission"):
            if attr(node, "name"):
                perms.append(attr(node, "name"))
    comps = []
    for app in root.findall("application"):
        for node in app.iter():
            if node.tag not in ("activity", "activity-alias", "service", "receiver", "provider"):
                continue
            name, target = attr(node, "name") or "", attr(node, "targetActivity") or ""
            exported, enabled = attr(node, "exported"), attr(node, "enabled")
            permission = attr(node, "permission") or attr(app, "permission") or ""
            actions, cats, data_specs = [], [], []
            for fil in node.findall("intent-filter"):
                actions += [attr(x, "name") for x in fil.findall("action") if attr(x, "name")]
                cats += [attr(x, "name") for x in fil.findall("category") if attr(x, "name")]
                for data in fil.findall("data"):
                    parts = [f"{k}={attr(data,k)}" for k in ("scheme","host","mimeType","path","pathPrefix","pathPattern") if attr(data,k)]
                    if parts:
                        data_specs.append(", ".join(parts))
            combined = " ".join((name, target, " ".join(actions), " ".join(cats)))
            if re.search(r"theme|resource|local|import|mtz|apply|backup|file", combined, re.I) or exported == "true":
                comps.append({
                    "type": node.tag, "name": name, "targetActivity": target,
                    "exported": exported if exported is not None else "(manifest default)",
                    "enabled": enabled if enabled is not None else "(manifest default)",
                    "permission": permission, "actions": "; ".join(sorted(set(actions))),
                    "categories": "; ".join(sorted(set(cats))), "data": "; ".join(data_specs),
                })
    return info, comps, sorted(set(perms)), None

def dex_hits(apk: Path):
    hits = []
    with zipfile.ZipFile(apk) as z:
        dexes = sorted(n for n in z.namelist() if re.fullmatch(r"classes(?:\d+)?\.dex", n))
        for name in dexes:
            seen = set()
            for m in re.finditer(rb"[\x20-\x7e]{4,}", z.read(name)):
                value = m.group().decode("ascii", "replace").strip()
                if value and value not in seen and any(p.search(value) for p in DEX_PATTERNS):
                    seen.add(value)
                    hits.append(f"[{name}] {value}")
    return hits

def source_hits(jadx_dir: Path):
    root, hits = jadx_dir / "sources", []
    if not root.is_dir():
        return hits
    for path in sorted(root.rglob("*")):
        if not path.is_file() or path.suffix.lower() not in (".java", ".kt", ".smali"):
            continue
        try:
            lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        except OSError:
            continue
        rel = path.relative_to(jadx_dir).as_posix()
        for no, line in enumerate(lines, 1):
            matches = sorted({p.pattern for p in SRC_PATTERNS if p.search(line)})
            if not matches:
                continue
            compact = " ".join(line.strip().split())
            if len(compact) > 240:
                compact = compact[:237] + "..."
            hits.append(f"{rel}:{no} | {', '.join(matches)} | {compact}")
            if len(hits) >= 300:
                return hits
    return hits

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apk", required=True, type=Path)
    ap.add_argument("--jadx-dir", required=True, type=Path)
    ap.add_argument("--output", required=True, type=Path)
    args = ap.parse_args()
    apk, jd, out = args.apk.resolve(), args.jadx_dir.resolve(), args.output.resolve()
    if not apk.is_file() or not zipfile.is_zipfile(apk):
        ap.error("Input is missing or is not a valid APK/ZIP.")
    out.mkdir(parents=True, exist_ok=True)
    info, comps, perms, err = read_manifest(jd)
    dh, sh = dex_hits(apk), source_hits(jd)
    with zipfile.ZipFile(apk) as z:
        resource_paths = [n for n in z.namelist() if RES_PATTERN.search(n)][:600]
    digest = sha256_file(apk)
    fields = ["type","name","targetActivity","exported","enabled","permission","actions","categories","data"]
    with (out / "manifest-components.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fields); w.writeheader(); w.writerows(comps)
    (out / "dex-keyword-hits.txt").write_text("\n".join(dh) + ("\n" if dh else ""), encoding="utf-8")
    (out / "source-code-index.txt").write_text("\n".join(sh) + ("\n" if sh else ""), encoding="utf-8")
    (out / "resource-path-index.txt").write_text("\n".join(resource_paths) + ("\n" if resource_paths else ""), encoding="utf-8")
    manifest = jd / "resources/AndroidManifest.xml"
    if not manifest.is_file():
        manifest = jd / "AndroidManifest.xml"
    if manifest.is_file():
        (out / "AndroidManifest.xml").write_bytes(manifest.read_bytes())
    rows = []
    for c in comps:
        if c["type"] in ("activity", "activity-alias"):
            rows.append(f"| {c['type']} | `{c['name']}` | `{c['targetActivity'] or '—'}` | {c['exported']} | {c['enabled']} | `{c['permission'] or '—'}` |")
    interest_perms = [p for p in perms if re.search(r"theme|miui|storage|file|install|backup|wallpaper|internal", p, re.I)][:100]
    report = [
        "# Xiaomi Themes APK — static analysis", "",
        "> The original APK and complete JADX output are not included in this report bundle.", "",
        "## APK", "",
        f"- File: `{apk.name}`",
        f"- Size: {apk.stat().st_size:,} bytes",
        f"- SHA-256: `{digest}`",
        f"- Package: `{info.get('package') or 'not decoded'}`",
        f"- Version name: `{info.get('versionName') or 'not decoded'}`",
        f"- Version code: `{info.get('versionCode') or 'not decoded'}`",
        f"- minSdk: `{info.get('minSdkVersion') or 'not decoded'}`",
        f"- targetSdk: `{info.get('targetSdkVersion') or 'not decoded'}`",
        f"- sharedUserId: `{info.get('sharedUserId') or 'none declared'}`", "",
        "## Manifest decoding", "", err or ("Decoded AndroidManifest.xml was found." if info else "No readable decoded manifest found."), "",
        "## Theme-related activities and aliases", "",
        "| Type | Component | Alias target | Exported | Enabled | Permission |",
        "|---|---|---|---|---|---|",
        *(rows or ["| — | No matching components found | — | — | — | — |"]),
        "", "Full filtered component declarations: manifest-components.csv.", "",
        "## Requested permissions of interest", "",
        *[f"- `{p}`" for p in interest_perms], "",
        "## DEX string matches", "", f"Found {len(dh)} relevant printable DEX strings. See dex-keyword-hits.txt.", "",
        "## JADX source index", "", f"Found {len(sh)} source-line references. See source-code-index.txt.",
        "These are short location/index lines, not a full decompilation.", "",
        "## APK resource paths", "", f"Found {len(resource_paths)} theme/local/import/MTZ-related archive paths.",
        "See resource-path-index.txt.", "",
        "## Next inspection targets", "",
        "1. Check manifest export state, alias target, permission, and intent filters for theme-related components.",
        "2. Follow DEX/source references from ApplyThemeForScreenshot, support3.0, and the four legacy extras.",
        "3. Locate local-catalog writes and distinguish persistent import from temporary preview/composite apply.",
        "4. Identify any content-URI/file-picker entry point separate from the legacy Tester.",
        "5. Do not infer external callability merely because PackageManager resolves an intent.", "",
    ]
    (out / "report.md").write_text("\n".join(report).replace("`", chr(96)), encoding="utf-8")
    (out / "apk-sha256.txt").write_text(f"{digest}  {apk.name}\n", encoding="utf-8")
    print(f"Analysis written to {out}")
    print(f"APK SHA-256: {digest}")
    print(f"Package/version: {info.get('package', '?')} / {info.get('versionName', '?')}")
    print(f"Manifest components: {len(comps)}; DEX hits: {len(dh)}; source index hits: {len(sh)}")

if __name__ == "__main__":
    main()
