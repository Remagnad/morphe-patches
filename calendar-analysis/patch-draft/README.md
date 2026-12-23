# Samsung Calendar live-icon compatibility patch

The first device test remained static, so the original standalone hook is superseded. The revised integration is still isolated to `investigate/oneui`.

## Revised implementation

- `CalendarLiveIcon.java`: runtime bridge to Samsung Calendar's native `LiveIconLoader.getLiveIcon(Context)`, with logcat diagnostics.
- `integrate_calendar_live_icon.py`: modifies only a temporary patcher checkout during CI. It copies the helper into the launcher extension, adds an explicit package-visibility query for Calendar, and injects the hook into the existing `systemPrivilegesPatch`.
- The hook is now part of the existing One UI Home compatibility patch. There is no separately selectable Calendar patch that can be accidentally left disabled.

## Why the first attempt likely stayed static

The Calendar loader itself calls `PackageManager.getApplicationInfo("com.samsung.android.calendar", ...)` and `getResourcesForApplication(...)`. The first build did not add Calendar to the extension manifest's `<queries>`, so Android package-visibility filtering could make the loader behave as though Calendar were not installed. The loader catches `NameNotFoundException` and returns `null`, after which One UI Home displays its ordinary static icon.

The initial hook was also delivered as a separate patch. The revised build inserts it into the same existing compatibility patch that is already required for the launcher, removing that selection ambiguity.

## Hook behavior

- Only `com.samsung.android.calendar` is intercepted.
- The native Calendar renderer is called with the original launcher context so it can use launcher density and theme settings.
- The result passes through One UI Home's existing `getDecoratedIcon`, preserving shortcut/profile badges.
- A `null` result falls through to the original launcher icon method.
- The injected hook is restricted to the analyzed One UI Home 15.1.03.75 code shape.

## Diagnostics

After applying the rebuilt patch, the launcher log should contain one of these messages under tag `OneUiLiveIcon`:

- `Samsung Calendar live-icon hook reached`
- `Samsung Calendar live icon loader is active; drawable=...`
- `LiveIconLoader returned no Drawable`
- `Could not load Samsung Calendar LiveIconLoader`

The native Calendar loader also logs the date it rendered under its own `LiveIconLoader` tag.

## Build and device checks

The CI workflow builds the complete Morphe `.mpp` bundle using an isolated source overlay. It does not alter `main`, `moscas-caidas`, or `mexicam-flys-rebirth`.

The revised patch still requires a device test for today's date, next-day refresh, themed icons, badges, and fallback behavior. A successful compile is not considered proof that the runtime hook works.
