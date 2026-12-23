# Samsung Calendar live-icon compatibility patch (draft)

This is the isolated implementation draft derived from the APK analysis. It does not alter the production patch sources or any release branch.

## Files

- \`CalendarLiveIcon.java\`: runtime bridge to Calendar's own \`LiveIconLoader.getLiveIcon(Context)\`.
- \`SamsungCalendarLiveIconPatch.kt\`: bytecode hook for One UI Home's \`LiveIconSupplier$Companion.getIconFromLauncherApps(Context, ComponentKey)\`.

## Integration destinations

When the draft is ready to be integrated into a build:

1. Copy \`CalendarLiveIcon.java\` to:
   \`extensions/samsunglauncher/src/main/java/org/ungoogled/samsunglauncher/CalendarLiveIcon.java\`
2. Copy \`SamsungCalendarLiveIconPatch.kt\` to:
   \`patches/src/main/kotlin/org/ungoogled/patches/samsunglauncher/misc/SamsungCalendarLiveIconPatch.kt\`

The patch depends on the existing \`enableNonOneUiPatch\`, which already builds and attaches the \`samsunglauncher.mpe\` extension. The helper must be included in that extension before building.

## Hook behavior

The bytecode hook is deliberately narrow:

- Only \`com.samsung.android.calendar\` is intercepted.
- The result from Calendar's native loader passes through the launcher's existing \`getDecoratedIcon\`, preserving the user/profile badge.
- A \`null\` result falls through to the pre-existing launcher icon retrieval. Other apps and the Clock path are not replaced.
- It targets the analyzed One UI Home \`15.1.03.75\` method shape and fails with a clear error on another version instead of silently patching the wrong method.

## Build and device checks still required

This draft is not yet compiled as part of the Morphe patcher and is not device-tested. Before promoting it, build One UI Home 15.1.03.75 and check:

1. Calendar shows today's date, not the static APK icon.
2. The date changes after the existing daily refresh (including after Home has been backgrounded).
3. A Samsung icon theme uses the themed Calendar background correctly.
4. Profile/app-shortcut badges remain present.
5. If the Calendar package or loader is missing, the launcher falls back to the original icon and does not crash.

The separate analysis folder and workflow are intentionally kept on \`investigate/oneui\`.


## Reproducible build workflow

Workflow: \`.github/workflows/build-samsung-calendar-live-icon.yml\`

The investigation branch deliberately has no Gradle patcher source tree. The build workflow therefore checks out \`main\` read-only into a temporary GitHub Actions workspace, checks out \`investigate/oneui\` alongside it, overlays only the two draft source files, and runs the repository's normal \`./gradlew :patches:buildAndroid clean --no-daemon\` command.

The resulting \`patches-*.mpp\` file is uploaded as a 30-day artifact for testing. This is a build-only overlay: it does not commit or push anything to \`main\`, \`moscas-caidas\`, or \`mexicam-flys-rebirth\`.
