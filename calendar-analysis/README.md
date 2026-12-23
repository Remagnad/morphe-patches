# Samsung Calendar live-icon compatibility investigation

This directory contains Samsung Calendar APK analysis and the revised One UI Home 15.1.03.75 compatibility integration.

## Findings

The Calendar APK declares `LiveIconSupport=true` and exposes `com.samsung.android.calendar.LiveIconLoader.getLiveIcon(Context)`. The native loader renders the current date using Samsung's own resources and styling.

## Revised integration

The original standalone-hook build remained static on device. The revised integration adds Calendar package visibility to the target One UI Home APK manifest and inserts the Calendar branch into the existing `systemPrivilegesPatch`.

The source baseline is **`mexicam-flys-rebirth` (clean / no-debug)**, not `main`. The workflow verifies that the existing Samsung Clock live-icon helper and hook are present before overlaying Calendar. The clean branch is checked out read-only; only a temporary Actions runner copy is modified.

See [patch-draft/README.md](patch-draft/README.md) for details.

## Workflows

- [Analyze Samsung Calendar APK](../.github/workflows/analyze-samsung-calendar.yml)
- [Build Calendar patch using mexicam-flys-rebirth](../.github/workflows/build-samsung-calendar-live-icon.yml)

No changes are pushed to `mexicam-flys-rebirth`, `moscas-caidas`, or `main`.

## Status

The initial implementation compiled but failed the device test. The revised integration is being built from the latest clean branch and still requires device verification.