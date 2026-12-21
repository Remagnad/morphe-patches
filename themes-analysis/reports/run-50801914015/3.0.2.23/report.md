# Xiaomi Themes APK — static analysis

> The original APK and complete JADX output are not included in this report bundle.

## APK

- File: `themes-3.0.2.23.apk`
- Size: 64,130,498 bytes
- SHA-256: `40e9db5dd465159b42d4c4a1931a7dae929e546d39ec8da5ed18b749bf349a4d`
- Package: `com.android.thememanager`
- Version name: `3.0.2.23-global`
- Version code: `3000223`
- minSdk: `27`
- targetSdk: `35`
- sharedUserId: `android.uid.theme`

## Manifest decoding

Decoded AndroidManifest.xml was found.

## Theme-related activities and aliases

| Type | Component | Alias target | Exported | Enabled | Permission |
|---|---|---|---|---|---|
| activity | `com.android.thememanager.tabs.ThemeTabListActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.ThemeResourceTabActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.theme.landing.OnlineLandingPageActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.v9.PurchasedOrFavoritedTabActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ThemeGlobalSearchActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.search.ThemeSearchActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.detail.theme.OnlineThemeDetailActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ThemeDetailActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.VideoDetailActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.WallpaperRecommendActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.WallpaperDetailActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.v9.WallpaperSubjectActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.ringtone.presetActivity.PresetRingtoneSettingsActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ThemeTabActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ThemeGateActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.others.ThirdPartyPickersActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ApplyThemeForScreenshot` | `—` | false | (manifest default) | `—` |
| activity-alias | `com.android.thememanager.ApplyThemeForScreenshot` | `com.android.thememanager.activity.ApplyThemeForScreenshot` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.DebugModeActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.StorageMigrationTipActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.theme.card.ImmersiveCardActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.subscription.AlbumListActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.subscription.WallpaperPreviewActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.subscription.AlbumDetailActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.util.ai.AIFromSettingsActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.ai.AiWallpaperListActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.ai.AiWallpaperListPickerActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.wallpaper.ai.AIWallpaperResumeActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.theme.landing.ResourcePageActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.widget.detail.WidgetDetailActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.appwidget.WidgetRouterActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.personalizedEditor.activity.WallpaperEffectDialogActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.settings.wallpaper.linkedpaper.LinkedWallPaperActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.pay.activity.PaymentMiniActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.pay.activity.PaymentIapActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ThemeSettingsActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.local.settings.ThemePreferenceActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.designer.home.DesignerActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.designer.followed.MyFollowActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.others.ResourceExchangeActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.local.customize.ComponentActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.download.DownloadManagerActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.superwallpaper.ui.SuperWallpaperListActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.superwallpaper.ui.SuperWallpaperListPickerActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.superwallpaper.ui.UnitySuperWallpaperDetailActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.settings.FontSettingsActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.settings.WallpaperSettingsPickerActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.settings.WallpaperSettingsActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.settings.wallpaper.WallpaperSystemActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.settings.wallpaper.settingsearch.SettingsSearchRouterActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.wallpaper.MySubscriptionActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.settings.wallpaper.external.WallpaperExternalPreviewActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.ad.appliedad.AppliedAdActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.ad.rewarded.GuaranteedAdActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.videoedit.VideoEditActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.NotificationMiddleActivity` | `—` | false | true | `—` |
| activity | `com.android.thememanager.basemodule.ui.CtaDialogActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.zeus.gmc.sdk.mobileads.columbus.ad.interstitialad.local.ColumbusLocalAdActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.xiaomi.billingclient.ui.ProxyBillingActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.miui.keyguard.editor.CommonEditorActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.miui.keyguard.editor.CommonDialogActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.miui.keyguard.editor.settings.HistoryActivity` | `—` | true | (manifest default) | `—` |

Full filtered component declarations: manifest-components.csv.

## Requested permissions of interest

- `android.miui.permission.SHELL`
- `android.permission.ACCESS_CACHE_FILESYSTEM`
- `android.permission.AMBIENT_WALLPAPER`
- `android.permission.BIND_WALLPAPER`
- `android.permission.READ_EXTERNAL_STORAGE`
- `android.permission.READ_WALLPAPER_INTERNAL`
- `android.permission.REQUEST_INSTALL_PACKAGES`
- `android.permission.SET_WALLPAPER`
- `android.permission.SET_WALLPAPER_COMPONENT`
- `android.permission.SET_WALLPAPER_HINTS`
- `android.permission.WRITE_EXTERNAL_STORAGE`
- `android.permission.WRITE_MEDIA_STORAGE`
- `com.android.launcher.permission.INSTALL_SHORTCUT`
- `com.android.thememanager.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`
- `com.android.thememanager.permission.get_wallpaper`
- `com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE`
- `com.miui.miwallpaper.permission.BROADCAST`
- `com.miui.powercenter.permission.POWER_COMMAND`
- `com.miui.systemAdSolution.LOCAL_AD_PROVIDER`
- `com.miui.systemAdSolution.adSwitch.PROVIDER`
- `com.miui.weather2.permission.WRITE_DB`
- `miui.keyguard.editor.WRITE_EDITOR_FILE`
- `miui.permission.ACCESS_ALARM_PROVIDER`
- `miui.permission.ALARM_RINGTONE_PICKER`
- `miui.permission.USE_INTERNAL_GENERAL_API`

## DEX string matches

Found 561 relevant printable DEX strings. See dex-keyword-hits.txt.

## JADX source index

Found 300 source-line references. See source-code-index.txt.
These are short location/index lines, not a full decompilation.

## APK resource paths

Found 12 theme/local/import/MTZ-related archive paths.
See resource-path-index.txt.

## Next inspection targets

1. Check manifest export state, alias target, permission, and intent filters for theme-related components.
2. Follow DEX/source references from ApplyThemeForScreenshot, support3.0, and the four legacy extras.
3. Locate local-catalog writes and distinguish persistent import from temporary preview/composite apply.
4. Identify any content-URI/file-picker entry point separate from the legacy Tester.
5. Do not infer external callability merely because PackageManager resolves an intent.
