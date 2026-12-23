# Samsung Calendar live-icon compatibility patch

The Calendar hook remains isolated on `investigate/oneui`. Its CI build must use `mexicam-flys-rebirth` as the source baseline, not `main`.

## Build base

- Source branch: `mexicam-flys-rebirth` (clean / no-debug).
- The branch is checked out read-only into a temporary GitHub Actions runner directory.
- The integration script verifies that the already integrated Samsung Clock live-icon helper and hook exist before adding Calendar. This prevents an accidental build on `main` or an incomplete baseline.
- Only the temporary checkout is modified; no commits are pushed to `mexicam-flys-rebirth`, `moscas-caidas`, or `main`.

## Revised implementation

- `CalendarLiveIcon.java`: runtime bridge to Samsung Calendar's native `LiveIconLoader.getLiveIcon(Context)`, with logcat diagnostics.
- `integrate_calendar_live_icon.py`: copies the Calendar helper into the temporary launcher extension, adds Calendar package visibility to the target One UI Home APK manifest through the launcher's `resourcePatch`, and injects the hook into the existing `systemPrivilegesPatch`.
- The hook is part of the normal One UI Home compatibility patch. It is not a separately selectable patch.

## Why the first attempt likely stayed static

The Calendar loader calls `PackageManager.getApplicationInfo("com.samsung.android.calendar", ...)` and `getResourcesForApplication(...)`. If package visibility hides Calendar from One UI Home, the loader returns `null`, after which One UI Home falls back to its ordinary static icon.

The first implementation did not add Calendar to the patched launcher's package visibility list. Adding `<queries>` to the extension manifest would not solve this because the extension manifest is not merged into the target APK. The revised build edits the actual One UI Home manifest via the existing resource patch.

## Diagnostics

After applying a rebuilt patch, inspect logcat with:

```sh
adb logcat -s OneUiLiveIcon LiveIconLoader
```

Expected messages under `OneUiLiveIcon`: `Samsung Calendar live-icon hook reached` and, on success, `Samsung Calendar live icon loader is active; drawable=...`.

## Validation

A successful compile proves only that the patch bundle builds. Device testing must still verify the dynamic date, next-day refresh, themed icon background, badges, and fallback behavior.