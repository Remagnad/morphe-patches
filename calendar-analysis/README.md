# Samsung Calendar live-icon compatibility investigation

This directory contains Samsung Calendar APK analysis and the revised One UI Home 15.1.03.75 compatibility integration.

## Findings

The APK declares LiveIconSupport=true and exposes com.samsung.android.calendar.LiveIconLoader.getLiveIcon(Context). The loader draws the current day using Samsung's own resources and returns the themed or adaptive drawable.

See findings.md for the decoded loader behavior and the analysis of why the first device test may have fallen back to the static icon.

## Revised integration

The first standalone hook did not produce a dynamic icon in the device test. The replacement:

1. Adds a queries/package entry for com.samsung.android.calendar to the target One UI Home APK manifest through its existing resourcePatch. The .mpe extension manifest is not merged into the target APK.
2. Injects the Calendar hook into the existing systemPrivilegesPatch, instead of shipping it as an independently selectable patch.
3. Preserves One UI Home's original cache, date formatter, daily refresh, shortcut decoration, and static fallback.

See patch-draft/README.md.

## Pinned Calendar APK

- Package: com.samsung.android.calendar
- Version: 12.5.06.5
- Version code: 1250605000
- Release asset: Calendar/com.samsung.android.calendar_12.5.06.5-1250605000_minAPI33.arm64-v8a.armeabi-v7a.nodpi._apkmirror.com.apk
- SHA-256: c910586aa81b63ca1605ec06d1264fc1b4f9d37d1a90b4924e72b4fd38267707

The analysis workflow verifies this digest before decoding. The original APK is not committed or uploaded as an artifact.

## Workflows

- Analyze Samsung Calendar APK: ../.github/workflows/analyze-samsung-calendar.yml
- Build the revised live-icon patch: ../.github/workflows/build-samsung-calendar-live-icon.yml

The build uses a temporary checkout of main and applies the investigation overlay before compiling. No commits are pushed to main, moscas-caidas, or mexicam-flys-rebirth.

## Status

The original implementation compiled but failed the device test. The revised target-manifest and central-patch integration is being validated separately; a successful build still needs device verification.