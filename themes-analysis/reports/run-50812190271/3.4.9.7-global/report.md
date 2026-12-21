# Xiaomi Themes APK — static analysis

> The original APK and complete JADX output are not included in this report bundle.

## APK

- File: `Themes_3.4.9.7-global.apk`
- Size: 72,848,809 bytes
- SHA-256: `f5930c6cd961a78fcb9e16299a237d05673c4d28c7fc79378c610ed69ce6b331`
- Package: `com.android.thememanager`
- Version name: `3.4.9.7-global`
- Version code: `3040907`
- minSdk: `27`
- targetSdk: `36`
- sharedUserId: `android.uid.theme`

## Manifest decoding

Decoded AndroidManifest.xml was found.

## Theme-related activities and aliases

| Type | Component | Alias target | Exported | Enabled | Permission |
|---|---|---|---|---|---|
| activity | `com.android.thememanager.tabs.ThemeTabListActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.activity.NfcPetDispatchActivity` | `—` | true | (manifest default) | `android.permission.DISPATCH_NFC_MESSAGE` |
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
| activity | `com.android.thememanager.wallpaper.ai.AiRearScreenListActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ai.AiRouterActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.activity.ai.AiGroupPhotoActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.theme.landing.ResourcePageActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.widget.detail.WidgetDetailActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.android.thememanager.appwidget.WidgetRouterActivity` | `—` | false | (manifest default) | `—` |
| activity | `com.rearScreen.RearScreenListActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.RearScreenSettingActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.RearScreenNewListActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.activity.RearScreenAodSettingActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.activity.RearScreenSystemWallpaperActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.activity.RearScreenSubListActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.RearScreenDetailActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.activity.RearScreenAIPendingActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.rearScreen.aiapp.activity.RearScreenAiAppDetailActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.personalizedEditor.activity.WallpaperEffectDialogActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.mine.settings.wallpaper.linkedpaper.LinkedWallPaperActivity` | `—` | true | (manifest default) | `—` |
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
| activity | `com.android.thememanager.ad.pointsmall.PointsMallActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.ad.pointsmall.PointsDetailActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.theme.pet.utils.PetDebugActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.theme.pet.adopter.PetAdoptDetail` | `—` | true | (manifest default) | `—` |
| activity | `com.theme.pet.home.PetShortCutsDialogActivity` | `—` | (manifest default) | (manifest default) | `—` |
| activity | `com.android.thememanager.videoedit.VideoEditActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.pay.activity.PaymentMiniActivity` | `—` | true | (manifest default) | `—` |
| activity | `com.android.thememanager.pay.activity.PaymentIapActivity` | `—` | false | (manifest default) | `—` |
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
- `android.permission.INTERNAL_SYSTEM_WINDOW`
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
- `com.miui.calendar.permission.READ_CALENDAR`
- `com.miui.miwallpaper.permission.BROADCAST`
- `com.miui.permission.RECEIVE_NFC_PHONECASE`
- `com.miui.powercenter.permission.POWER_COMMAND`
- `com.miui.securitycenter.permission.WIDGET_PROVIDER`
- `com.miui.systemAdSolution.LOCAL_AD_PROVIDER`
- `com.miui.systemAdSolution.adSwitch.PROVIDER`
- `com.miui.weather2.permission.WRITE_DB`
- `com.xiaomi.permission.ACCESS_AON_INTERNAL`
- `miui.keyguard.editor.WRITE_EDITOR_FILE`
- `miui.permission.ACCESS_ALARM_PROVIDER`
- `miui.permission.ALARM_RINGTONE_PICKER`
- `miui.permission.EXTRA_NETWORK`
- `miui.permission.READ_STEPS`
- `miui.permission.USE_INTERNAL_GENERAL_API`
- `miui.permission.powerkeeper.HIDDEN_MODE_PROVIDER`
- `miui.permission.powerkeeper.POWER_DATA`
- `miui.personalassistant.ACCESS_PROVIDER`
- `miui.personalassistant.RECEIVE_TRANSPROXY_DATA`
- `miui.personalassistant.permission.READ_ASSISTANT_PROVIDER`
- `miui.personalassistant.permission.RECEIVE_TRANSPROXY_DATA`

## DEX string matches

Found 468 relevant printable DEX strings. See dex-keyword-hits.txt.

## JADX source index

Found 300 source-line references. See source-code-index.txt.
These are short location/index lines, not a full decompilation.

## APK resource paths

Found 9 theme/local/import/MTZ-related archive paths.
See resource-path-index.txt.

## Next inspection targets

1. Check manifest export state, alias target, permission, and intent filters for theme-related components.
2. Follow DEX/source references from ApplyThemeForScreenshot, support3.0, and the four legacy extras.
3. Locate local-catalog writes and distinguish persistent import from temporary preview/composite apply.
4. Identify any content-URI/file-picker entry point separate from the legacy Tester.
5. Do not infer external callability merely because PackageManager resolves an intent.
