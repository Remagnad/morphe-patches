#!/usr/bin/env python3
"""Audit Xiaomi Themes source for trust, network, scheduling and local import paths.

Static source triage only. Keyword hits are leads, not proof that a check is
executed or that an endpoint is vulnerable.
"""
from __future__ import annotations

import argparse
import re
from collections import defaultdict
from pathlib import Path

GROUPS = {
    "APP_SIGNATURE_AND_CERTIFICATE": [
        r"checkSignatures", r"checkUidSignatures", r"hasSigningCertificate",
        r"getSigningInfo", r"SigningInfo", r"GET_SIGNATURES",
        r"GET_SIGNING_CERTIFICATES", r"PackageInfo\.signatures",
        r"SigningCertificateHistory", r"getPackageArchiveInfo",
        r"X509Certificate", r"CertificateFactory", r"CertificatePinner",
        r"TrustManager", r"X509TrustManager", r"HostnameVerifier",
        r"SSLContext", r"MessageDigest", r"Signature\.getInstance",
        r"verify\s*\(", r"verifySignature", r"checkCertificate",
        r"getApkContentsSigners", r"getSigningCertificateHistory",
    ],
    "NETWORK_AND_BACKEND": [
        r"OkHttpClient", r"okhttp3", r"Retrofit", r"HttpURLConnection",
        r"HttpsURLConnection", r"URLConnection", r"Request\.Builder",
        r"Interceptor", r"Call\.Factory", r"SocketFactory",
        r"com\.thememanager\.network", r"com\.android\.thememanager\.network",
        r"BaseUrl", r"baseUrl", r"base_url", r"https?://",
        r"Xiaomi", r"zhuti\.xiaomi\.com", r"api\.mi\.com",
        r"Authorization", r"Bearer", r"access[_-]?token",
        r"CloudService", r"cloud\.xiaomi",
    ],
    "SCHEDULING_AND_REVALIDATION": [
        r"PeriodicWorkRequest", r"PeriodicSync", r"enqueueUniquePeriodicWork",
        r"enqueueUniqueWork", r"JobScheduler", r"JobInfo\.Builder",
        r"AlarmManager", r"setRepeating", r"setInexactRepeating",
        r"setExactAndAllowWhileIdle", r"scheduleAtFixedRate",
        r"scheduleWithFixedDelay", r"TimerTask", r"new Timer\s*\(",
        r"Handler.*postDelayed", r"postDelayed\s*\(",
        r"BOOT_COMPLETED", r"LOCKED_BOOT_COMPLETED",
        r"MY_PACKAGE_REPLACED", r"PACKAGE_REPLACED",
        r"Periodic", r"periodic", r"interval", r"expiry", r"expire",
        r"lastCheck", r"last_check", r"nextCheck", r"next_check",
        r"checkUpdate", r"checkLicense", r"validate.*Theme",
    ],
    "THEME_IMPORT_AND_PERSISTENCE": [
        r"ThemeImportManager", r"ThemeImportHandler", r"ThemeResourceImportObserver",
        r"ASYNC_IMPORT_THEME_PATH", r"CLASSIC_THEME_LOCAL_ID",
        r"importTheme", r"importMtz", r"importMTZ", r"ImportException",
        r"getLocalId", r"setLocalId", r"localIdentify", r"LocalResource",
        r"ThemeDetailActivity", r"ViewLocalResource",
        r"SQLiteDatabase", r"RoomDatabase", r"ContentValues",
        r"insertOrThrow", r"insertWithOnConflict", r"SharedPreferences",
        r"putBoolean", r"putLong", r"putString",
    ],
}
COMPILED = {name: [re.compile(p, re.I) for p in pats] for name, pats in GROUPS.items()}
SOURCE_SUFFIXES = {".java", ".kt", ".smali"}

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--jadx-dir", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    root = args.jadx_dir.resolve() / "sources"
    out = args.output.resolve()
    if not root.is_dir():
        parser.error(f"JADX source directory not found: {root}")
    out.mkdir(parents=True, exist_ok=True)

    files = [p for p in root.rglob("*") if p.is_file() and p.suffix.lower() in SOURCE_SUFFIXES]
    package_files = [p for p in files if "com/android/thememanager" in p.relative_to(root).as_posix().lower()]
    scanned = package_files if package_files else files
    sections = []
    counts = {}
    for group, patterns in COMPILED.items():
        hits = []
        total = 0
        for path in scanned[:50000]:
            try:
                lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
            except OSError:
                continue
            rel = path.relative_to(root).as_posix()
            for no, line in enumerate(lines, 1):
                matched = [pat.pattern for pat in patterns if pat.search(line)]
                if not matched:
                    continue
                total += 1
                compact = " ".join(line.strip().split())
                if len(compact) > 280:
                    compact = compact[:277] + "..."
                hits.append(f"- {rel}:{no} [{', '.join(matched)}] {compact}")
                if len(hits) >= 1200:
                    break
            if len(hits) >= 1200:
                break
        counts[group] = total
        sections += [f"## {group}", "", f"Matching source lines captured: {total}", ""]
        sections.extend(hits if hits else ["- No source matches found by these patterns."])
        sections.append("")

    summary = [
        "# Xiaomi Themes 3.4.9.7 Global — trust, network, schedule and local-import audit",
        "",
        "Static JADX source scan. A string or call-site match does not establish reachability, execution frequency, successful validation, or vulnerability.",
        "",
        f"- Source files available: {len(files)}",
        f"- Package-scoped files scanned: {len(scanned)}",
        "",
        "## Match summary",
        "",
    ]
    summary.extend(f"- {group}: {counts[group]} matching lines" for group in GROUPS)
    summary += [
        "",
        "## Interpretation checklist",
        "",
        "- For signature checks, follow callers and determine whether they run at install, startup, import, apply, or periodically.",
        "- For network calls, distinguish browsing/download/account operations from local theme apply.",
        "- For recurring checks, confirm a WorkManager periodic request, JobScheduler job, repeating alarm, timer, or boot-triggered scheduling path; a one-off Handler delay is not automatically periodic.",
        "- For local persistence, confirm the resource is written into the local catalog and can be loaded without a backend response.",
        "- Absence of a keyword hit is not proof of absence; obfuscated/reflected/native code may require further analysis.",
        "",
        "Detailed matches follow. Source paths and line numbers refer to JADX output.",
        "",
    ] + sections
    (out / "trust-network-schedule-audit.md").write_text("\n".join(summary) + "\n", encoding="utf-8")
    print(f"Scanned {len(scanned)} source files.")
    for group, count in counts.items():
        print(f"{group}: {count} matched source lines")
    print(f"Report: {out / 'trust-network-schedule-audit.md'}")

if __name__ == "__main__":
    main()
