# Samsung Clock APK analysis

This directory is the dedicated analysis area for Samsung Clock **12.4.02.38**.

The existing One UI Home investigation is kept alongside this work:
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier.java`
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$createTimer$2.java`
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1.java`
- `../relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/IconView.java`
- `../report.md`

## Main finding

The Clock APK has its own public live-icon entry point, `com.sec.android.app.clockpackage.LiveIconLoader.getLiveIcon(Context, int, Resources)`. It delegates to `LiveIconUtil`, which loads the Clock's separated dial/hour/minute assets and draws the hands at the current time whenever called.

The One UI Home analysis already shows a minute-aligned refresh timer, but its current refresh path asks `semGetBadgedIconForIconTray()` for the icon again. The next experiment should call the Clock's own loader for this package and keep the existing badge + bitmap pipeline, with the proprietary icon-tray call as fallback.

Read [findings.md](findings.md) for evidence, exact resource names, rotation math, the current Home refresh path, and the caveat that reflective cross-package loading still needs device testing.

## GitHub Actions

Workflow: `.github/workflows/analyze-samsung-clock.yml`

It downloads the pinned APK from the repository's `clock` release, verifies its SHA-256, decodes resources and smali with APKTool, decompiles DEX with JADX, and uploads a temporary analysis artifact. The artifact contains the report, search indexes, key source extracts and the full decode archive. The original APK is not copied into the artifact.

The workflow runs on pushes to `investigate/oneui` that touch this directory or its workflow, and can also be started manually from Actions.

## Pinned input

- Package: `com.sec.android.app.clockpackage`
- Version: `12.4.02.38`
- Version code: `1240238100`
- minSdk / targetSdk: `35 / 35`
- APK SHA-256: `a4e4472501d770dd1ff09e0187bbf67202b1c39af24bdfcb3ebe47d25829fdc1`

The analysis is diagnostic only. It does not modify the APK or claim that the dynamic-icon issue is fixed.
