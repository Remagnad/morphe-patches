# Samsung Clock Live Icon — source findings

Analysis input: Samsung Clock `12.4.02.38`, package `com.sec.android.app.clockpackage`.

## Confirmed in the APK

### Public entry point

The Clock APK exposes a public static wrapper:

`com.sec.android.app.clockpackage.LiveIconLoader.getLiveIcon(Context, int, Resources)`

Its implementation delegates directly to:

`com.sec.android.app.clockpackage.common.util.LiveIconUtil.getLiveIcon(Context, int, Resources)`

The method returns a `Drawable`. The wrapper is present in `classes2`; the utility is present in `classes5`. The class and method are public, so a launcher-side reflective call is technically possible to investigate without changing the Clock APK.

### How Samsung builds the icon

When `themeRes == null`, `LiveIconUtil.getLiveIcon()` obtains the Clock package's own Resources and loads these assets:

- `mipmap/clock_adaptive_bg_default`
- `mipmap/clock_adaptive_dial_default`
- `mipmap/clock_color_dial_default` (monochrome layer source)
- `mipmap/clock_adaptive_hour_default`
- `mipmap/clock_adaptive_min_default`

It returns an `AdaptiveIconDrawable` with the separate background, foreground and monochrome layers.

The foreground is produced by `getDrawable()`, which calls `overlayDraw()`. Its drawing strategy reads `Calendar.getInstance(Locale.getDefault())` on every invocation:

- Hour hand angle: `hourOfDay * 30 + minute * 0.5` degrees.
- Minute hand angle: `minute * 6` degrees.

It draws each hand resource onto the dial canvas and returns the result as a `BitmapDrawable` (or updates a mutable bitmap drawable). So this isn't an animated drawable that advances itself: **each call to `getLiveIcon()` generates a fresh snapshot from the current time**.

For a custom icon theme, `setClockResources()` switches to `mipmap/clock_bg`, `mipmap/clock_hour_hand` and `mipmap/clock_minute_hand`, using the package named by the system setting `current_sec_appicon_theme_package`.

### Manifest signal

The Clock manifest contains:

`<meta-data android:name="LiveIconSupport" android:value="true"/>`

The regular adaptive icon declared by the application still points at `@mipmap/clock_adaptive_fg`, the pre-composed static foreground. The separate resources and `LiveIconLoader` are the Samsung-specific live-icon path.

### Time-change receivers

The Clock APK declares several widget receivers for `TIME_SET`, `TIMEZONE_CHANGED` and `TIME_TICK`. Those filters are primarily widget update paths.

The app's `SystemBroadcastReceiver` handles `TIME_SET` by restarting relevant timer state and saving stopwatch preferences. In the inspected handler, it does not invalidate One UI Home's live-icon bitmap cache or request a launcher icon refresh.

## Cross-check against the existing One UI Home analysis

The already-decoded One UI Home 15.1.03.75 source shows a separate refresh loop:

1. `Launcher.onResume()` calls `LiveIconSupplier.Companion.createTimer()`; `onPause()` cancels it.
2. The timer emits a `LocalDateTime` update aligned to minute boundaries.
3. `LiveIconSupplier` checks the `HH:mm` value and, when it changes, asks for the Clock icon again.
4. Its current `getIconFromLauncherApps()` implementation calls `LauncherApps.resolveActivity(...).semGetBadgedIconForIconTray(iconDensity)`.
5. It converts the returned drawable to a bitmap and stores that bitmap in a map keyed by icon type and user.

This means One UI Home already has a minute-based refresh mechanism. The unresolved boundary is the Samsung icon-tray API: on a non-One-UI ROM, that proprietary call may fall back to an ordinary cached package icon rather than invoking the Clock's live-icon loader. Reinstalling the Clock invalidates package icon state, which is consistent with the user's observation that the displayed hand changes after reinstall.

## Best next implementation to test

For the Clock package only, intercept the current `getIconFromLauncherApps(Context, ComponentKey)` path and try this order:

1. Load `com.sec.android.app.clockpackage.LiveIconLoader` from a package context created for the Clock APK.
2. Reflectively invoke its public static `getLiveIcon(Context, int, Resources)` with the launcher context, flag `0`, and `null` theme resources.
3. Keep One UI Home's existing badge decoration and bitmap conversion around the returned drawable.
4. Fall back to the existing `semGetBadgedIconForIconTray()` path if package loading, reflection or drawable generation fails.

That would reuse Samsung's own asset selection, theme handling and hand-angle calculations, while using the launcher's existing minute timer to request a new snapshot. It should be tested on the actual Xiaomi/Android 16 device before being considered functional.

## Important limitation

This analysis proves that the method and its implementation exist in the Clock APK. It does **not** yet prove that reflective loading from the patched launcher will succeed on the target Android build. The next patch must log the reflection/loading result and retain the old API as a safe fallback.

## Source locations in this branch

- `relevant-sources/jadx/sources/com/sec/android/app/clockpackage/LiveIconLoader.java`
- `relevant-sources/jadx/sources/com/sec/android/app/clockpackage/common/util/LiveIconUtil.java`
- `relevant-sources/jadx/sources/com/sec/android/app/clockpackage/receivers/SystemBroadcastReceiver.java`
- `relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier.java`
- `relevant-sources/jadx/sources/com/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$createTimer$2.java`
- `relevant-sources/jadx/sources/com/sec/android/app/launcher/Launcher.java`
