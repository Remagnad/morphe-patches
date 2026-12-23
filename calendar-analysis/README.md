# Samsung Calendar live-icon compatibility investigation

This directory contains the Samsung Calendar APK analysis and the revised compatibility integration for One UI Home 15.1.03.75.

## Findings

The APK declares `LiveIconSupport=true` and exposes `com.samsung.android.calendar.LiveIconLoader.getLiveIcon(Context)`. The loader draws the current day using Samsung's own resources and returns the themed or adaptive drawable.

See [findings.md](findings.md) for the decoded loader behavior and the reason the first test likely fell back to the static icon.

## Revised patch integration

The first standalone hook did not produce a dynamic icon in the device test. The replacement approach:

1. Adds an explicit `<queries><package android:name="com.samsung.android.calendar"/></queries>` declaration to the launcher extension manifest, because Calendar's loader queries its own package resources through PackageManager.
2. Injects the Calendar branch into the existing `systemPrivilegesPatch`, instead of shipping it as an independently selectable patch.
3. Preserves One UI Home's original cache, date formatter, daily refresh, shortcut decoration, and fallback.

See [patch-draft](patch-draft/README.md).

## Pinned Calendar APK

- Package: `com.samsung.android.calendar`
- Version: `12.5.06.5`
- Version code: `1250605000`
- Release asset: `Calendar/com.samsung.android.calendar_12.5.06.5-1250605000_minAPI33.arm64-v8a.armeabi-v7a.nodpi._apkmirror.com.apk`
- SHA-256: `c910586aa81b63ca1605ec06d1264fc1b4f9d37d1a90b4924e72b4fd38267707`

The workflow verifies this digest before decoding. The original APK is not committed to the repository or uploaded as an artifact.

## Workflows

- [Analyze Samsung Calendar APK](../.github/workflows/analyze-samsung-calendar.yml)
- [Build the revised live-icon patch](../.github/workflows/build-samsung-calendar-live-icon.yml)

The build uses a temporary read-only checkout of `main`, then applies only the investigation overlay before compiling. No commits are pushed to `main`, `moscas-caidas`, or `mexicam-flys-rebirth`.

## Status

The original implementation compiled but failed the device test. The revised package-visibility and central-patch integration is prepared for a new build and device test. Compilation and runtime behavior are tracked separately.
