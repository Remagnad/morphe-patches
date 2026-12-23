#!/usr/bin/env python3
from __future__ import annotations

import hashlib
import re
import shutil
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ANDROID = "{http://schemas.android.com/apk/res/android}"

SEARCH_TERMS = re.compile(
    r"LiveIconSupport|LiveIconLoader|LiveIconUtil|LiveIcon|DynamicIcon|dynamic_icon|"
    r"CalendarIcon|calendar_icon|DateIcon|date_icon|semGetBadgedIconForIconTray|"
    r"getLiveIcon|drawCalendar|CalendarDate|DateChanged|ACTION_DATE_CHANGED|"
    r"DATE_CHANGED|TIME_SET|TIMEZONE_CHANGED|TIME_TICK|BOOT_COMPLETED|"
    r"DAY_OF_MONTH|Calendar\.getInstance|LocalDate|SimpleDateFormat|"
    r"current.*date|date.*current|calendar.*drawable|drawable.*calendar|"
    r"icon.*calendar|calendar.*icon|launcher.*icon|icon.*launcher",
    re.IGNORECASE,
)

STRONG_TERMS = re.compile(
    r"LiveIconSupport|LiveIconLoader|LiveIconUtil|LiveIcon|DynamicIcon|dynamic_icon|"
    r"CalendarIcon|calendar_icon|DateIcon|date_icon|semGetBadgedIconForIconTray|"
    r"getLiveIcon|drawCalendar|CalendarDate|ACTION_DATE_CHANGED|DATE_CHANGED",
    re.IGNORECASE,
)

RESOURCE_NAME = re.compile(
    r"calendar|calander|date|day|live.?icon|dynamic.?icon|ic_launcher|launcher.?icon",
    re.IGNORECASE,
)


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def read_apktool_metadata(path: Path) -> dict[str, str]:
    if not path.exists():
        return {}
    text = path.read_text(encoding="utf-8", errors="ignore")
    result: dict[str, str] = {}
    for key in ("versionName", "versionCode", "minSdkVersion", "targetSdkVersion"):
        match = re.search(rf"(?m)^[ \t]*{key}:[ \t]*([^\r\n#]+?)[ \t]*$", text)
        if match:
            result[key] = match.group(1).strip().strip("'\"")
    return result


def parse_manifest(path: Path, apktool_yml: Path) -> tuple[str, dict[str, str]]:
    if not path.exists():
        return "AndroidManifest.xml not found in APKTool output.\n", {}

    try:
        root = ET.parse(path).getroot()
    except ET.ParseError as error:
        return f"Could not parse decoded manifest: {error}\n", {}

    metadata = read_apktool_metadata(apktool_yml)
    app = root.find("application")
    values = {
        "package": root.attrib.get("package", "(unknown)"),
        "versionName": root.attrib.get(ANDROID + "versionName", metadata.get("versionName", "(unknown)")),
        "versionCode": root.attrib.get(ANDROID + "versionCode", metadata.get("versionCode", "(unknown)")),
        "minSdkVersion": metadata.get("minSdkVersion", "(unknown)"),
        "targetSdkVersion": metadata.get("targetSdkVersion", "(unknown)"),
        "applicationIcon": app.attrib.get(ANDROID + "icon", "(not declared)") if app is not None else "(no application element)",
        "applicationRoundIcon": app.attrib.get(ANDROID + "roundIcon", "(not declared)") if app is not None else "(no application element)",
        "applicationLabel": app.attrib.get(ANDROID + "label", "(not declared)") if app is not None else "(no application element)",
    }

    lines = [
        "# Decoded Android manifest",
        "",
        f"- Package: {values['package']}",
        f"- Version: {values['versionName']}",
        f"- Version code: {values['versionCode']}",
        f"- minSdk / targetSdk: {values['minSdkVersion']} / {values['targetSdkVersion']}",
        f"- Application icon: {values['applicationIcon']}",
        f"- Application round icon: {values['applicationRoundIcon']}",
        f"- Application label: {values['applicationLabel']}",
        "",
        "## Permissions",
    ]
    permissions = []
    for node in list(root):
        tag = node.tag.split("}")[-1]
        if tag.startswith("uses-permission"):
            permissions.append(node.attrib.get(ANDROID + "name", "(unnamed)"))
    lines.extend(permissions or ["(none found)"])

    lines.extend(["", "## Application components and intent filters"])
    components = []
    if app is not None:
        for child in list(app):
            tag = child.tag.split("}")[-1]
            name = child.attrib.get(ANDROID + "name", "")
            if tag in {"activity", "activity-alias", "service", "receiver", "provider"}:
                exported = child.attrib.get(ANDROID + "exported", "(default)")
                enabled = child.attrib.get(ANDROID + "enabled", "(default)")
                details = [f"{tag}: {name} exported={exported} enabled={enabled}"]
                for intent_filter in child.findall("intent-filter"):
                    actions = [x.attrib.get(ANDROID + "name", "") for x in intent_filter.findall("action")]
                    categories = [x.attrib.get(ANDROID + "name", "") for x in intent_filter.findall("category")]
                    data = []
                    for item in intent_filter.findall("data"):
                        data.append(" ".join(f"{k.split('}')[-1]}={v}" for k, v in item.attrib.items()))
                    details.append(
                        "  actions=" + ",".join(actions) +
                        " categories=" + ",".join(categories) +
                        (" data=" + ";".join(data) if data else "")
                    )
                components.extend(details)
            elif tag in {"meta-data", "property"}:
                key = child.attrib.get(ANDROID + "name", "")
                value = child.attrib.get(ANDROID + "value", "")
                resource = child.attrib.get(ANDROID + "resource", "")
                if re.search(r"calendar|live.?icon|dynamic.?icon|launcher|icon|date", key + value + resource, re.I):
                    components.append(f"{tag}: {key} value={value} resource={resource}")
    lines.extend(components or ["(no components or calendar/live-icon metadata found)"])
    lines.extend(["", "## Manifest attributes that may affect icon retrieval"])
    interesting = []
    if app is not None:
        for key, value in sorted(app.attrib.items()):
            local = key.split("}")[-1]
            if re.search(r"icon|label|enabled|directBoot|extractNative", local, re.I):
                interesting.append(f"- {local}: {value}")
    lines.extend(interesting or ["(none found)"])
    return "\n".join(lines) + "\n", values


def scan_resources(roots: list[Path], out: Path) -> list[str]:
    hits = []
    for root in roots:
        if not root.exists():
            continue
        for path in sorted(root.rglob("*")):
            if path.is_file() and RESOURCE_NAME.search(path.name):
                hits.append(f"{path.relative_to(root.parent)}")
    unique = list(dict.fromkeys(hits))
    (out / "resource-candidates.txt").write_text(
        "\n".join(unique[:3000]) + ("\n" if unique else "(none found)\n"),
        encoding="utf-8",
    )
    return unique


def scan_sources(source_roots: list[tuple[str, Path]], out: Path) -> tuple[list[str], list[str]]:
    matches: list[str] = []
    strong_files: list[str] = []
    target_root = out / "targeted-sources"
    target_root.mkdir(parents=True, exist_ok=True)

    for label, root in source_roots:
        if not root.exists():
            continue
        for path in sorted(root.rglob("*")):
            if not path.is_file() or path.suffix.lower() not in {".java", ".kt", ".smali", ".xml"}:
                continue
            try:
                if path.stat().st_size > 2_000_000:
                    continue
                content = path.read_text(encoding="utf-8", errors="ignore")
            except OSError:
                continue

            found = []
            for line_number, line in enumerate(content.splitlines(), 1):
                if SEARCH_TERMS.search(line):
                    found.append(f"{line_number}: {line.strip()[:700]}")
                    if len(found) >= 60:
                        found.append("(per-file match cap reached)")
                        break

            if found:
                relative = f"{label}/{path.relative_to(root)}"
                matches.append(f"## {relative}\n" + "\n".join(found))

            if STRONG_TERMS.search(content) and len(strong_files) < 120:
                relative = path.relative_to(root)
                destination = target_root / label / relative
                destination.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(path, destination)
                strong_files.append(f"{label}/{relative}")

    (out / "source-search-results.txt").write_text(
        "\n\n".join(matches[:700]) if matches else "(no source/smali matches found)\n",
        encoding="utf-8",
    )
    (out / "strong-source-index.txt").write_text(
        "\n".join(strong_files) + ("\n" if strong_files else "(no strong-source matches found)\n"),
        encoding="utf-8",
    )
    return matches, strong_files


def main() -> int:
    if len(sys.argv) != 5:
        print("Usage: summarize.py APK OUTPUT_DIR APKTOOL_DIR JADX_DIR", file=sys.stderr)
        return 2

    apk = Path(sys.argv[1])
    out = Path(sys.argv[2])
    apktool = Path(sys.argv[3])
    jadx = Path(sys.argv[4])
    out.mkdir(parents=True, exist_ok=True)

    manifest_text, metadata = parse_manifest(apktool / "AndroidManifest.xml", apktool / "apktool.yml")
    (out / "manifest-relevant.txt").write_text(manifest_text, encoding="utf-8")

    resource_hits = scan_resources([apktool / "res", jadx / "resources"], out)
    source_roots = [
        ("jadx", jadx / "sources"),
        ("smali", apktool / "smali"),
    ]
    for number in range(2, 13):
        source_roots.append((f"smali_classes{number}", apktool / f"smali_classes{number}"))
    match_blocks, strong_files = scan_sources(source_roots, out)

    apk_hash = sha256(apk)
    apk_size = apk.stat().st_size
    jadx_status = (out / "jadx-exit-code.txt").read_text().strip() if (out / "jadx-exit-code.txt").exists() else "unknown"
    package = metadata.get("package", "(unknown)")
    version = metadata.get("versionName", "(unknown)")
    version_code = metadata.get("versionCode", "(unknown)")
    min_sdk = metadata.get("minSdkVersion", "(unknown)")
    target_sdk = metadata.get("targetSdkVersion", "(unknown)")

    report = [
        "# Samsung Calendar APK analysis",
        "",
        f"- APK SHA-256: {apk_hash}",
        f"- APK size: {apk_size:,} bytes",
        f"- Package: {package}",
        f"- Version: {version}",
        f"- Version code: {version_code}",
        f"- minSdk / targetSdk: {min_sdk} / {target_sdk}",
        "- APKTool: decoded successfully (the workflow stops if resource/manifest decoding fails)",
        f"- JADX exit code: {jadx_status} (partial source output may remain useful after a non-zero exit)",
        "",
        "## Generated indexes",
        "",
        f"- Resource candidates: {len(resource_hits)}",
        f"- Source files with search hits: {len(match_blocks)}",
        f"- Strong source files copied: {len(strong_files)}",
        "- manifest-relevant.txt",
        "- resource-candidates.txt",
        "- source-search-results.txt",
        "- strong-source-index.txt",
        "- targeted-sources/",
        "- apktool.log and jadx.log",
        "",
        "## Important scope note",
        "",
        "This is a diagnostic decode only. It does not modify the Samsung Calendar APK or establish that a launcher-side compatibility hook works on-device.",
        "",
        "The key comparison is whether Calendar exposes a Samsung-owned live-icon entry point comparable to Clock's LiveIconLoader.getLiveIcon(...), or whether its date tile is assembled through another class/resource pathway.",
    ]
    (out / "report.md").write_text("\n".join(report) + "\n", encoding="utf-8")
    print((out / "report.md").read_text(encoding="utf-8"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
