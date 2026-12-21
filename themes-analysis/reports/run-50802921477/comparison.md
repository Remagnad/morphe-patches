# Xiaomi Themes 3.0.2.23 vs 3.0.2.34

Static comparison of the two APKs published in the repository release.
This identifies structural and string-level differences; it does not by itself prove runtime behavior.

## Summary

- Components indexed in 3.0.2.23: 105
- Components indexed in 3.0.2.34: 105
- Added / removed / changed declarations: 0 / 0 / 0
- DEX string matches: 561 -> 561
- JADX source-index lines: 300 -> 300
- Theme-related APK paths: 12 -> 12

## Added components

- None found in the filtered component index.

## Removed components

- None found in the filtered component index.

## Changed component declarations

No declaration changes found in the filtered component index.

## DEX strings only in newer version

- None.

## DEX strings only in older version

- None.

## JADX source-index lines only in newer version

- sources/com/android/thememanager/R.java:18988 | theme.{0,64}local | public static final int theme_settings_local = 0x7f0e03db;
- sources/com/android/thememanager/R.java:19159 | theme.{0,64}local | public static final int theme_update_local_resource_notifaction = 0x7f130041;
- sources/com/android/thememanager/R.java:20903 | local.{0,64}theme | public static final int present_local_themes = 0x7f15067e;
- sources/com/android/thememanager/R.java:20904 | local.{0,64}theme | public static final int present_local_themes_subtitle = 0x7f15067f;
- sources/com/android/thememanager/R.java:21445 | theme.{0,64}import | public static final int theme_import_from_sdcard = 0x7f15088e;
- sources/com/android/thememanager/R.java:23037 | theme.{0,64}local | public static final int ThemeDetailLocal = 0x7f1604f1;
- sources/com/android/thememanager/R.java:9977 | theme.{0,64}import, theme.{0,64}local | public static final int theme_local_import_btn_text_size = 0x7f071099;

## Theme-related archive paths only in newer version

- None.

## Interpretation cautions

- An intent filter or PackageManager resolution is not proof that a component is exported.
- An exported alias does not prove that it imports a persistent local theme.
- String matches are navigation clues, not proof that a code path is reachable.
- Runtime import/apply behavior must be distinguished from temporary preview/composite behavior.
- This comparison does not modify either APK or attempt to bypass DRM or license checks.
