# Samsung Calendar dynamic-icon analysis

## Result

The Calendar APK contains a native live-icon implementation. No custom date renderer is needed in One UI Home.

- Package: \`com.samsung.android.calendar\`
- Version: \`12.5.06.5\`
- Version code: \`1250605000\`
- minSdk / targetSdk: \`33 / 34\`
- APK SHA-256: \`c910586aa81b63ca1605ec06d1264fc1b4f9d37d1a90b4924e72b4fd38267707\`
- Release asset: \`Calendar/com.samsung.android.calendar_12.5.06.5-1250605000_minAPI33.arm64-v8a.armeabi-v7a.nodpi._apkmirror.com.apk\`

The GitHub Actions workflow downloaded this exact asset and verified the SHA-256 before decoding.

## Manifest evidence

The decoded manifest declares:

- Application icon: \`@mipmap/ic_launcher_calendar\`
- Metadata: \`LiveIconSupport=true\`

This is explicit support metadata, not an inference from the resources.

## Native loader

The APK exposes this public method:

\`\`\`java
com.samsung.android.calendar.LiveIconLoader.getLiveIcon(Context)
\`\`\`

Exact signature:

\`\`\`smali
.method public static getLiveIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
\`\`\`

The loader's behavior is:

1. It retrieves Calendar's own \`Resources\` through the supplied context's \`PackageManager\` and \`getResourcesForApplication()\`.
2. It initializes launcher metrics using the supplied context. It reads the current Samsung app-icon theme from \`Settings.System\` and measures launcher icon dimensions.
3. It reads the current day of month using \`Calendar.getInstance().get(Calendar.DAY_OF_MONTH)\`.
4. It draws the day number using Calendar's own typeface and icon layout.
5. It returns a ready-to-use drawable:
   - with no active Samsung icon theme: an \`AdaptiveIconDrawable\` with background, foreground and monochrome layers;
   - with a Samsung app-icon theme active: a \`BitmapDrawable\` composed with the themed Calendar background.

The icon renderer is \`p584yk.C8160a\` in this APK. The relevant live resources include:

- \`mipmap/ic_calendar_foreground_live\`
- \`mipmap/ic_calendar_monochrome_live\`
- \`mipmap/ic_calendar_background\`
- \`mipmap/s_planner_bg\` (themed path)

The loader is therefore the correct source of truth for Calendar's dynamic icon. Recreating the date text in the launcher would duplicate Samsung's typeface, layout, theme selection and drawable composition.

## One UI Home integration point

The analyzed One UI Home 15.1.03.75 source already recognizes \`com.samsung.android.calendar\` as \`LiveIconSupplier.Type.CALENDAR\`. Its formatter is \`dd\`; the cache is keyed by user and the existing update path requests a new icon when that date key changes.

The current \`getIconFromLauncherApps(Context, ComponentKey)\` method obtains the drawable through:

\`\`\`java
LauncherActivityInfo.semGetBadgedIconForIconTray(iconDensity)
\`\`\`

It then applies \`getDecoratedIcon(...)\` to preserve the launcher's app-shortcut badge. The missing piece is only the Calendar-specific source drawable.

## Compatibility patch design

The draft in [patch-draft](patch-draft/README.md) follows the proven Samsung Clock compatibility pattern:

1. Use the launcher's context to call \`createPackageContext("com.samsung.android.calendar", CONTEXT_INCLUDE_CODE | CONTEXT_IGNORE_SECURITY)\`.
2. Load \`com.samsung.android.calendar.LiveIconLoader\` with that package context's class loader.
3. Reflectively invoke its exact public method \`getLiveIcon(Context)\`, passing the original launcher context. This is important: the loader needs the launcher's density and theme environment, while it independently fetches Calendar's resources.
4. When a drawable is returned, pass it through One UI Home's existing \`getDecoratedIcon(...)\` method and return it.
5. If the package, class, method or drawable is unavailable, return \`null\` from the helper and fall through to the existing \`semGetBadgedIconForIconTray()\` route.

No changes are needed to \`Type.CALENDAR\`, the \`dd\` formatter, the timer, or the cache invalidation logic.

## GitHub Actions analysis

- Workflow: [Analyze Samsung Calendar APK](../.github/workflows/analyze-samsung-calendar.yml)
- Successful run: [51263515582](https://github.com/Remagnad/morphe-patches/actions/runs/51263515582)
- Artifact: \`samsung-calendar-analysis-2\` (retained until 2027-01-22)

APKTool decoded the manifest, resources and smali successfully. JADX exited with code 3 but retained partial decompilation; the loader source was independently confirmed in both JADX output and APKTool smali. The report indexed 1,024 resource candidates, 434 source files with relevant search hits and copied 64 strong source files.

## Validation status

- [x] Correct release APK located.
- [x] SHA-256 verified by GitHub Actions.
- [x] Manifest metadata \`LiveIconSupport=true\` confirmed.
- [x] Public loader and exact method descriptor confirmed.
- [x] Drawable return path and dynamic date rendering inspected.
- [x] One UI Home's existing Calendar classification and daily cache path confirmed.
- [x] Isolated compatibility patch draft added.
- [ ] Patcher integration build.
- [ ] Test on the target One UI Home build and device.
- [ ] Verify midnight refresh, themed icons, badges, and fallback behavior.

The patch is a source-level draft; it has not yet been built into a patched APK or device-tested.
## Why the first device test could remain static

Inspection of LiveIconLoader.getLiveIcon(Context) confirms that the loader obtains Calendar resources by calling PackageManager.getApplicationInfo("com.samsung.android.calendar", 8192), then getResourcesForApplication(...). If Android's package-visibility filter hides Calendar from One UI Home, the loader catches NameNotFoundException and returns null. The first helper would then fall through to the platform icon without crashing, which is consistent with the static result.

The initial integration also shipped the Calendar hook as a separate Morphe patch. The revised approach integrates the hook into the existing systemPrivilegesPatch, so it is applied with the normal launcher compatibility patch.

A key manifest detail was corrected during this revision: the extension's .mpe manifest is not merged into the One UI Home APK. Therefore, the package-visibility entry is now added to the target launcher manifest by extending the existing resourcesPatch block, using its DOM document("AndroidManifest.xml") API.

## Revised validation

- [x] Confirmed the Calendar loader uses PackageManager to query its own package resources.
- [x] Moved the hook into the existing launcher compatibility patch.
- [x] Added a build-time integration script that edits only the temporary CI checkout.
- [x] Added runtime diagnostics under the OneUiLiveIcon log tag.
- [x] Moved package visibility into the actual target One UI Home APK manifest resource patch (not the .mpe extension manifest).
- [ ] Compile revised integration.
- [ ] Confirm the patched APK manifest includes the Calendar package query.
- [ ] Confirm runtime log shows the hook was reached and the loader returned a Drawable.
- [ ] Confirm date refresh, theme handling, badges, and static fallback.

The revised build must not be treated as verified until the runtime test passes.