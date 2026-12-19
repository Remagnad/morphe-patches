# Samsung Clock APK analysis

This directory is the dedicated analysis area for Samsung Clock **12.4.02.38**.

The existing One UI Home investigation is kept alongside this work:
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier.java`
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$createTimer$2.java`
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1.java`
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/IconView.java`
- `../report.md`

## GitHub Actions

Workflow: `.github/workflows/analyze-samsung-clock.yml`

It downloads the pinned APK from the repository's `clock` release, verifies its SHA-256, decodes resources and smali with APKTool, decompiles DEX with JADX, then uploads a temporary analysis artifact. The artifact contains the report, search indexes, decoded resources and source output. The original APK is not copied into the artifact.

The workflow runs on pushes to `investigate/oneui` that touch this directory or its workflow, and can also be started manually from Actions.

## Pinned input

- Package: `com.sec.android.app.clockpackage`
- Version: `12.4.02.38`
- Version code: `1240238100`
- APK SHA-256: `a4e4472501d770dd1ff09e0187bbf67202b1c39af24bdfcb3ebe47d25829fdc1`

The analysis is diagnostic only. It does not modify the APK or claim that the dynamic-icon issue is fixed.
