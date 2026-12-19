#!/usr/bin/env python3
from __future__ import annotations

import hashlib
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ANDROID = "{http://schemas.android.com/apk/res/android}"
TERMS = re.compile(
    r"LiveIconSupport|LiveIcon|ClockIcon|getLiveIcon|drawResourceWithDegree|"
    r"current_sec_appicon_theme_package|mClockHourHand|mClockMinuteHand|"
    r"semGetBadgedIconForIconTray|LauncherApps|TIME_SET|TIMEZONE_CHANGED|"
    r"TIME_TICK|DATE_CHANGED|BOOT_COMPLETED|clock_adaptive|clock_analog|"
    r"ic_launcher_clock|clockpackage|ClockPackageApplication|IconTray",
    re.IGNORECASE,
)
RESOURCE_NAME = re.compile(r"clock|launcher|adaptive|icon", re.IGNORECASE)


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def read_apktool_metadata(path: Path) -> dict[str, str]:
    if not path.exists():
        return {}
    text = path.read_text(encoding="utf-8", errors="ignore")
    values: dict[str, str] = {}
    for key in ("versionName", "versionCode", "minSdkVersion", "targetSdkVersion"):
        match = re.search(rf"(?m)^\\s*{key}:\\s*['\"]?([^'\"]+)['\"]?\\s*$", text)
        if match:
            values[key] = match.group(1).strip()
    return values


def read_manifest(path: Path, apktool_yml: Path) -> tuple[str, list[str]]:
    if not path.exists():
        return "Manifest not found in APKTool output.\\n", []
    try:
        root = ET.parse(path).getroot()
    except ET.ParseError as exc:
        return f"Could not parse decoded manifest: {exc}\\n", []

    tool = read_apktool_metadata(apktool_yml)
    app = root.find("application")
    package = root.attrib.get("package", "(unknown)")
    version = root.attrib.get(ANDROID + "versionName", tool.get("versionName", "(unknown)"))
    code = root.attrib.get(ANDROID + "versionCode", tool.get("versionCode", "(unknown)"))
    min_sdk = tool.get("minSdkVersion", "(unknown)")
    target_sdk = tool.get("targetSdkVersion", "(unknown)")
    lines = [
        f"- Package: `{package}`",
        f"- Version: `{version}`",
        f"- Version code: `{code}`",
        f"- minSdk / targetSdk: `{min_sdk}` / `{target_sdk}`",
        "",
        "## Manifest components and metadata",
    ]
    components = []
    if app is not None:
        for child in list(app):
            tag = child.tag.split("}")[-1]
            name = child.attrib.get(ANDROID + "name", "")
            if tag in {"activity", "activity-alias", "service", "receiver", "provider"}:
                details = [f"{tag}: {name}"]
                for filt in child.findall("intent-filter"):
                    actions = [x.attrib.get(ANDROID + "name", "") for x in filt.findall("action")]
                    cats = [x.attrib.get(ANDROID + "name", "") for x in filt.findall("category")]
                    if actions or cats:
                        details.append("  actions=" + ",".join(actions) + " categories=" + ",".join(cats))
                components.extend(details)
            elif tag in {"meta-data", "property"}:
                key = child.attrib.get(ANDROID + "name", "")
                value = child.attrib.get(ANDROID + "value", "")
                resource = child.attrib.get(ANDROID + "resource", "")
                if re.search(r"clock|liveicon|launcher|icon", key + value + resource, re.I):
                    components.append(f"{tag}: {key} value={value} resource={resource}")
    lines.extend(components or ["(no application components or clock-related metadata found)"])
    return "\\n".join(lines) + "\\n", [package, version, code, min_sdk, target_sdk]


def main() -> int:
    if len(sys.argv) != 3:
        print("Usage: summarize.py APK OUTPUT_DIR", file=sys.stderr)
        return 2
    apk = Path(sys.argv[1])
    out = Path(sys.argv[2])
    sources = out / "jadx" / "sources"
    smali = out / "apktool"
    manifest_text, metadata = read_manifest(smali / "AndroidManifest.xml", smali / "apktool.yml")

    (out / "manifest-relevant.txt").write_text(manifest_text, encoding="utf-8")

    resource_roots = [smali / "res", out / "jadx" / "resources"]
    resource_hits: list[str] = []
    for root in resource_roots:
        if root.exists():
            for path in sorted(root.rglob("*")):
                if path.is_file() and RESOURCE_NAME.search(path.name):
                    resource_hits.append(str(path.relative_to(out)))
    (out / "resource-candidates.txt").write_text(
        "\\n".join(resource_hits) + ("\\n" if resource_hits else "(none found)\\n"),
        encoding="utf-8",
    )

    source_hits: list[str] = []
    scan_roots = [sources, smali / "smali", smali / "smali_classes2", smali / "smali_classes3", smali / "smali_classes4", smali / "smali_classes5"]
    for root in scan_roots:
        if not root.exists():
            continue
        for path in root.rglob("*"):
            if not path.is_file() or path.suffix.lower() not in {".java", ".kt", ".smali", ".xml"}:
                continue
            try:
                if path.stat().st_size > 2_000_000:
                    continue
                content = path.read_text(encoding="utf-8", errors="ignore")
            except OSError:
                continue
            hits = []
            for number, line in enumerate(content.splitlines(), 1):
                if TERMS.search(line):
                    hits.append(f"{number}: {line.strip()[:500]}")
                    if len(hits) >= 80:
                        hits.append("(per-file hit cap reached)")
                        break
            if hits:
                source_hits.append(f"## {path.relative_to(out)}\\n" + "\\n".join(hits))
    (out / "source-search-results.txt").write_text(
        "\\n\\n".join(source_hits) if source_hits else "(no source hits found)\\n",
        encoding="utf-8",
    )

    # Preserve the precise Samsung live-icon implementation as a short standalone source extract.
    live_icon_files = [
        sources / "com/sec/android/app/clockpackage/LiveIconLoader.java",
        sources / "com/sec/android/app/clockpackage/common/util/LiveIconUtil.java",
    ]
    extracts = []
    for path in live_icon_files:
        if path.is_file():
            extracts.append(f"## {path.relative_to(out)}\\n" + path.read_text(encoding="utf-8", errors="ignore"))
    (out / "live-icon-implementation.txt").write_text(
        "\\n\\n".join(extracts) if extracts else "(JADX did not produce LiveIconLoader / LiveIconUtil source)\\n",
        encoding="utf-8",
    )

    apk_sha = sha256(apk)
    jadx_status = (out / "jadx-exit-code.txt").read_text().strip() if (out / "jadx-exit-code.txt").exists() else "unknown"
    size = apk.stat().st_size
    pkg, version, code, min_sdk, target_sdk = metadata if metadata else ("unknown", "unknown", "unknown", "unknown", "unknown")
    report = [
        "# Samsung Clock APK analysis",
        "",
        f"- APK SHA-256: `{apk_sha}`",
        f"- APK size: {size:,} bytes",
        f"- Package: `{pkg}`",
        f"- Version: `{version}`",
        f"- Version code: `{code}`",
        f"- minSdk / targetSdk: `{min_sdk}` / `{target_sdk}`",
        "- APKTool: decoded successfully (workflow fails if decoding fails)",
        f"- JADX exit code: `{jadx_status}` (a non-zero code can still leave useful partial Java output)",
        "",
        "## Analysis targets",
        "",
        "- Clock-related manifest metadata and exported components.",
        "- Broadcast receivers and intent filters that may respond to time, timezone or boot changes.",
        "- Live-icon declarations and Samsung launcher icon-tray integration.",
        "- Adaptive/launcher clock drawable resources, layered assets and icon XML.",
        "- Source and smali references to live-icon APIs, clock package hooks and time-change broadcasts.",
        "",
        "## Generated indexes",
        "",
        "- `manifest-relevant.txt`",
        "- `resource-candidates.txt`",
        "- `source-search-results.txt`",
        "- `live-icon-implementation.txt`",
        "- `apktool/`",
        "- `jadx/`",
        "",
        "The full decoded analysis is diagnostic material; it does not patch or alter the APK.",
    ]
    (out / "report.md").write_text("\\n".join(report) + "\\n", encoding="utf-8")
    print((out / "report.md").read_text(encoding="utf-8"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
