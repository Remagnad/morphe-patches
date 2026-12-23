# Samsung Calendar live-icon compatibility patch

The Calendar integration remains isolated to `investigate/oneui`. Its CI build uses `mexicam-flys-rebirth` as the source baseline, not `main`.

## Build base

- Source branch: `mexicam-flys-rebirth` (clean / no-debug).
- The branch is checked out read-only into a temporary GitHub Actions runner directory.
- The integration script verifies that the existing Samsung Clock live-icon helper and hook are present before adding Calendar.
- The script also rejects debug logging in the Calendar helper.
- Only the temporary checkout is modified; no changes are pushed to `mexicam-flys-rebirth`, `moscas-caidas`, or `main`.

## Integration

- `CalendarLiveIcon.java` calls Samsung Calendar's native `LiveIconLoader.getLiveIcon(Context)` and returns null if unavailable, following the clean branch's helper style.
- `integrate_calendar_live_icon.py` copies the helper into the temporary launcher extension, adds Calendar package visibility to the target One UI Home APK manifest through the existing `resourcePatch`, and injects the Calendar hook into `systemPrivilegesPatch`.
- The Calendar hook is part of the normal One UI Home compatibility patch; it is not a separately selectable patch.

## Why the first attempt likely stayed static

The Calendar loader calls `PackageManager.getApplicationInfo("com.samsung.android.calendar", ...)` and `getResourcesForApplication(...)`. If package visibility hides Calendar from One UI Home, the loader returns null and One UI Home falls back to its ordinary static icon.

The extension manifest is not merged into the target APK. The revised build therefore adds the package query to the actual One UI Home manifest through its existing resource patch.

## Validation

A successful compile proves only that the patch bundle builds. Device testing must still verify the dynamic date, next-day refresh, themed icon background, badges, and fallback behavior.