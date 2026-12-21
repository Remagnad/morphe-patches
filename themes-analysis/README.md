# Xiaomi Themes APK research workspace

This folder stores static-analysis reports for the Xiaomi Themes APK installed on the phone.

The APK itself is intentionally not committed to this public repository. The workflow downloads it from a user-supplied HTTPS URL, analyzes it on an ephemeral GitHub runner, and discards the original APK afterwards.

## Pull the installed APK

With USB debugging enabled:

    mkdir -p ~/Downloads/themes-analysis
    adb pull /product/app/MIUIThemeManagerGlobal/MIUIThemeManagerGlobal.apk ~/Downloads/themes-analysis/MIUIThemeManagerGlobal.apk
    sha256sum ~/Downloads/themes-analysis/MIUIThemeManagerGlobal.apk

Do not commit Xiaomi's proprietary APK or publish it as a repository artifact. Use a trusted file host that gives you a direct HTTPS download URL.

## Start an analysis

1. Copy analysis-request.example.json to analysis-request.json.
2. Set apk_url to a direct HTTPS download link.
3. Optionally set expected_sha256 to the value from sha256sum.
4. Commit themes-analysis/analysis-request.json to the pastel-de-flango branch.
5. The Analyze Xiaomi Themes APK workflow downloads and analyzes the APK.
6. The report is archived under reports/ and also uploaded as a GitHub Actions artifact.

Example request:

    {
      "apk_url": "https://example.org/direct-download/MIUIThemeManagerGlobal.apk",
      "expected_sha256": ""
    }

Downloads above 250 MB are rejected. The workflow checks that the download is an APK/ZIP and verifies the optional SHA-256.

## What is collected

- APK SHA-256 and file size.
- Package/version and SDK metadata from the decoded manifest.
- Theme-related activities, activity aliases, services, receivers, providers, intent filters, and permissions.
- DEX string matches for Tester actions/extras, MTZ, local-library, import, and backup terms.
- Short source-location references from JADX output.
- Theme/import/local/resource-related archive paths.

The full APK and complete decompiled source are not archived. The reports are indexes for targeted investigation, not a claim that every obfuscated path has been understood.

A resolved intent is not proof that an activity is exported. The report distinguishes component existence, external callability, persistent local-catalog import, and temporary preview/composite application. No APK modification, signature bypass, DRM patching, or license manipulation is performed.
