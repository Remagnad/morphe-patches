# Samsung Calendar live-icon compatibility patch

The first device test remained static, so the original standalone hook is superseded. The revised implementation stays isolated to investigate/oneui.

## Revised implementation

- CalendarLiveIcon.java: runtime bridge to Samsung Calendar's native LiveIconLoader.getLiveIcon(Context), with logcat diagnostics.
- integrate_calendar_live_icon.py: modifies only a temporary Morphe source checkout during CI. It copies the helper into the launcher extension, adds Calendar package visibility to the target One UI Home APK manifest through the launcher's existing resourcePatch, and injects the hook into the existing systemPrivilegesPatch.
- The hook is part of the normal One UI Home compatibility patch. There is no separately selectable Calendar patch that can be left disabled.

## Why the first attempt likely stayed static

The Calendar loader calls PackageManager.getApplicationInfo("com.samsung.android.calendar", ...) and getResourcesForApplication(...). If package visibility hides Calendar from One UI Home, the loader catches NameNotFoundException and returns null; One UI Home then falls back to its ordinary static icon.

The first draft did not add Calendar to the patched launcher's package visibility list. Adding a queries element to the extension manifest would not solve this: the extension manifest is not merged into the target APK. The revised build edits the launcher's actual AndroidManifest.xml through the existing resource patch.

The first hook was also a standalone patch. The revised build integrates it into the required compatibility patch, removing the selection ambiguity.

## Hook behavior

- Only com.samsung.android.calendar is intercepted.
- The native Calendar renderer receives the original launcher context so it can use launcher density and theme settings.
- The result passes through One UI Home's existing getDecoratedIcon, preserving shortcut/profile badges.
- A null result falls through to the original launcher icon method.
- The hook is restricted to the analyzed One UI Home 15.1.03.75 code shape.

## Diagnostics

After applying the rebuilt patch, inspect logcat with:

```sh
adb logcat -s OneUiLiveIcon LiveIconLoader
```

Expected messages under OneUiLiveIcon:

- Samsung Calendar live-icon hook reached
- Samsung Calendar live icon loader is active; drawable=...
- LiveIconLoader returned no Drawable
- Could not load Samsung Calendar LiveIconLoader

The Calendar loader may also emit messages under LiveIconLoader.

## Build and device checks

The CI workflow builds the Morphe .mpp bundle using an isolated source overlay. It does not alter main, moscas-caidas, or mexicam-flys-rebirth.

A successful compile is not proof of runtime success. The revised patch still needs a device test for the current date, next-day refresh, themed icons, badges, and fallback behavior.