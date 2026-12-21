# Xiaomi Themes 3.4.9.7 Global — manifest and import surface

Static triage of the release APK. This maps declared entry points and code references; it does not prove runtime reachability or establish a vulnerability.

## Decoded package metadata

- Package: com.android.thememanager
- Version name: 3.4.9.7-global
- Version code: 3040907
- minSdk: 27
- targetSdk: 36
- Application-level permission: none declared
- Total manifest components: 214
- Explicitly exported components: 91
- Components with exported not declared: 54
- Content providers: 24

## Potential external import activities

- activity com.android.thememanager.tabs.ThemeTabListActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/tabs/ | scheme=http,host=zhuti.xiaomi.com,pathPrefix=/tabs/]
- activity com.rearScreen.activity.NfcPetDispatchActivity — permission android.permission.DISPATCH_NFC_MESSAGE; filter#1: actions=[android.nfc.action.NDEF_DISCOVERED] categories=[android.intent.category.DEFAULT] data=[mimeType=text/plain]
- activity com.android.thememanager.ThemeResourceTabActivity — permission none; filter#1: actions=[android.intent.action.MAIN] categories=[android.intent.category.DEFAULT; android.intent.category.LAUNCHER] data=[] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/mainpage | scheme=http,host=zhuti.xiaomi.com,path=/mainpage]
- activity com.android.thememanager.search.ThemeSearchActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/search]
- activity com.android.thememanager.activity.ThemeDetailActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,pathPrefix=/detail/ | scheme=http,host=m.zhuti.xiaomi.com,pathPrefix=/detail/ | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/detail/ | scheme=theme,host=m.zhuti.xiaomi.com,pathPrefix=/detail/] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.DEFAULT] data=[scheme=ViewLocalResource,host=view.local.resource,pathPattern=.*] || filter#3: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,path=/redeem | scheme=http,host=m.zhuti.xiaomi.com,pathPattern=/redeem | scheme=theme,host=zhuti.xiaomi.com,pathPattern=/redeem | scheme=theme,host=m.zhuti.xiaomi.com,pathPattern=/redeem]
- activity com.android.thememanager.wallpaper.VideoDetailActivity — permission none; filter#1: actions=[miui.intent.action.START_VIDEO_DETAIL] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/videoWallpaper | scheme=http,host=zhuti.xiaomi.com,path=/videoWallpaper]
- activity com.android.thememanager.activity.WallpaperDetailActivity — permission none; filter#1: actions=[miui.intent.action.START_WALLPAPER_DETAIL] categories=[android.intent.category.DEFAULT] data=[mimeType=image/* | mimeType=video/*] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/wallpaper/ | scheme=http,host=zhuti.xiaomi.com,path=/wallpaper | scheme=theme,host=zhuti.xiaomi.com,path=/imageWallpaper | scheme=http,host=zhuti.xiaomi.com,path=/imageWallpaper]
- activity com.android.thememanager.v9.WallpaperSubjectActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/wallpaperSubject | scheme=http,host=zhuti.xiaomi.com,path=/wallpaperSubject]
- activity com.android.thememanager.activity.ThemeTabActivity — permission none; filter#1: actions=[miui.intent.action.PICK_GADGET] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[miui.intent.action.RINGTONE_PICKER] categories=[android.intent.category.DEFAULT] data=[] || filter#3: actions=[android.intent.action.RINGTONE_PICKER] categories=[android.intent.category.DEFAULT] data=[] || filter#4: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/list | scheme=http,host=zhuti.xiaomi.com,path=/list | scheme=theme,host=zhuti.xiaomi.com,path=/settingsringtone] || filter#5: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/page | scheme=http,host=zhuti.xiaomi.com,path=/page] || filter#6: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/uipages/ | scheme=http,host=zhuti.xiaomi.com,pathPrefix=/uipages/ | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/uipages/subjects/ | scheme=http,host=zhuti.xiaomi.com,pathPrefix=/uipages/subjects/]
- activity com.android.thememanager.activity.ThemeGateActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/transfer]
- activity com.android.thememanager.wallpaper.subscription.AlbumDetailActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/subscripWallpaperAlbumDetail/]
- activity com.rearScreen.RearScreenDetailActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=http,host=m.zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=https,host=zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=https,host=m.zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=theme,host=m.zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.DEFAULT] data=[scheme=viewrearscreenlocal,host=view.local.resource,pathPattern=.*]
- activity com.android.thememanager.activity.ThemeSettingsActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/settingstheme | scheme=http,host=zhuti.xiaomi.com,path=/settingstheme]
- activity com.android.thememanager.mine.designer.home.DesignerActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,pathPrefix=/designer | scheme=http,host=m.zhuti.xiaomi.com,pathPrefix=/designer | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/designer | scheme=theme,host=m.zhuti.xiaomi.com,pathPrefix=/designer]
- activity com.android.thememanager.mine.local.customize.ComponentActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/customize]
- activity com.android.thememanager.mine.superwallpaper.ui.SuperWallpaperListPickerActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPattern=/superwallpaperlist]
- activity com.android.thememanager.mine.settings.FontSettingsActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/settingsfont]
- activity com.android.thememanager.settings.WallpaperSettingsActivity — permission none; filter#1: actions=[] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/settingswallpaper | scheme=http,host=zhuti.xiaomi.com,path=/settingswallpaper | scheme=theme,host=zhuti.xiaomi.com,path=/provisionwallpaper] || filter#3: actions=[miui.intent.action.THEME_WALLPAPER_PICKER_OUT_PAGE] categories=[android.intent.category.DEFAULT] data=[] || filter#4: actions=[miui.intent.action.OUT_WALLPAPER_PREVIEW] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.ad.pointsmall.PointsMallActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/pointsmall]
- activity com.theme.pet.adopter.PetAdoptDetail — permission none; filter#1: actions=[android.intent.action.EDIT; android.intent.action.VIEW; theme.intent.action.PET] categories=[android.intent.category.DEFAULT] data=[scheme=theme | host=pet | pathPrefix=/adopt | scheme=theme | host=pet | pathPrefix=/home]
- activity com.android.thememanager.videoedit.VideoEditActivity — permission none; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.DEFAULT] data=[]
- activity com.miui.keyguard.editor.CommonEditorActivity — permission none; filter#1: actions=[] categories=[android.intent.category.DEFAULT] data=[scheme=content | host=com.android.thememanager.fileprovider | host=com.miui.gallery.open] || filter#2: actions=[] categories=[android.intent.category.DEFAULT] data=[]
- activity com.miui.keyguard.editor.CommonDialogActivity — permission none; filter#1: actions=[] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[] categories=[android.intent.category.DEFAULT] data=[mimeType=*/*]

## Exported components (complete list)

- activity com.android.thememanager.tabs.ThemeTabListActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/tabs/ | scheme=http,host=zhuti.xiaomi.com,pathPrefix=/tabs/]
- activity com.rearScreen.activity.NfcPetDispatchActivity — permission android.permission.DISPATCH_NFC_MESSAGE; authorities —; filter#1: actions=[android.nfc.action.NDEF_DISCOVERED] categories=[android.intent.category.DEFAULT] data=[mimeType=text/plain]
- receiver com.rearScreen.receiver.NFCBroadcastReceiver — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities —; filter#1: actions=[com.miui.nfc.action.PHONECASE_OFF; com.miui.nfc.action.PHONECASE_ON] categories=[] data=[]
- activity com.android.thememanager.ThemeResourceTabActivity — permission none; authorities —; filter#1: actions=[android.intent.action.MAIN] categories=[android.intent.category.DEFAULT; android.intent.category.LAUNCHER] data=[] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/mainpage | scheme=http,host=zhuti.xiaomi.com,path=/mainpage]
- activity com.android.thememanager.activity.ThemeGlobalSearchActivity — permission none; authorities —; filter#1: actions=[android.intent.action.SEARCH] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.search.ThemeSearchActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/search]
- activity com.android.thememanager.activity.ThemeDetailActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,pathPrefix=/detail/ | scheme=http,host=m.zhuti.xiaomi.com,pathPrefix=/detail/ | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/detail/ | scheme=theme,host=m.zhuti.xiaomi.com,pathPrefix=/detail/] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.DEFAULT] data=[scheme=ViewLocalResource,host=view.local.resource,pathPattern=.*] || filter#3: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,path=/redeem | scheme=http,host=m.zhuti.xiaomi.com,pathPattern=/redeem | scheme=theme,host=zhuti.xiaomi.com,pathPattern=/redeem | scheme=theme,host=m.zhuti.xiaomi.com,pathPattern=/redeem]
- activity com.android.thememanager.wallpaper.VideoDetailActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.START_VIDEO_DETAIL] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/videoWallpaper | scheme=http,host=zhuti.xiaomi.com,path=/videoWallpaper]
- activity com.android.thememanager.wallpaper.WallpaperRecommendActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.WALLPAPER_RECOMMEND] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.activity.WallpaperDetailActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.START_WALLPAPER_DETAIL] categories=[android.intent.category.DEFAULT] data=[mimeType=image/* | mimeType=video/*] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/wallpaper/ | scheme=http,host=zhuti.xiaomi.com,path=/wallpaper | scheme=theme,host=zhuti.xiaomi.com,path=/imageWallpaper | scheme=http,host=zhuti.xiaomi.com,path=/imageWallpaper]
- activity com.android.thememanager.v9.WallpaperSubjectActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/wallpaperSubject | scheme=http,host=zhuti.xiaomi.com,path=/wallpaperSubject]
- activity com.android.thememanager.activity.ThemeTabActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.PICK_GADGET] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[miui.intent.action.RINGTONE_PICKER] categories=[android.intent.category.DEFAULT] data=[] || filter#3: actions=[android.intent.action.RINGTONE_PICKER] categories=[android.intent.category.DEFAULT] data=[] || filter#4: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/list | scheme=http,host=zhuti.xiaomi.com,path=/list | scheme=theme,host=zhuti.xiaomi.com,path=/settingsringtone] || filter#5: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/page | scheme=http,host=zhuti.xiaomi.com,path=/page] || filter#6: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/uipages/ | scheme=http,host=zhuti.xiaomi.com,pathPrefix=/uipages/ | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/uipages/subjects/ | scheme=http,host=zhuti.xiaomi.com,pathPrefix=/uipages/subjects/]
- activity com.android.thememanager.activity.ThemeGateActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/transfer]
- activity com.android.thememanager.wallpaper.subscription.AlbumDetailActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/subscripWallpaperAlbumDetail/]
- activity com.android.thememanager.util.ai.AIFromSettingsActivity — permission none; authorities —; filter#1: actions=[com.android.settings.action.AI_ENHANCED_SETTINGS] categories=[] data=[]
- activity com.android.thememanager.wallpaper.ai.AiWallpaperListActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.AI_WALLPAPER_LIST] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.wallpaper.ai.AiWallpaperListPickerActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.AI_WALLPAPER_PICKER_LIST] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.wallpaper.ai.AIWallpaperResumeActivity — permission none; authorities —; no intent filter
- activity com.android.thememanager.wallpaper.ai.AiRearScreenListActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.AI_REAR_WALLPAPER_LIST] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.activity.ai.AiRouterActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.AI_ROUTER] categories=[android.intent.category.DEFAULT] data=[]
- service com.android.thememanager.service.ThemeService — permission none; authorities —; filter#1: actions=[com.miui.service.THEMESERVICE] categories=[] data=[]
- service com.android.thememanager.cloudbackup.ThemeCloudBackupService — permission com.xiaomi.permission.CLOUD_MANAGER; authorities —; filter#1: actions=[miui.action.CLOUD_BACKUP_SETTINGS; miui.action.CLOUD_RESTORE_SETTINGS] categories=[] data=[]
- receiver com.android.thememanager.service.ThemeTaskReceiver — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities —; filter#1: actions=[android.provision.action.PROVISION_START; miui.intent.action.CLEAR_THEME_RUNTIME_DATA] categories=[] data=[]
- receiver com.android.thememanager.ThemeBugreportDumpReceiver — permission miui.permission.DUMP_CACHED_LOG; authorities —; filter#1: actions=[com.miui.core.intent.ACTION_DUMP_CACHED_LOG] categories=[] data=[]
- receiver com.android.thememanager.ResourceDownloadReceiver — permission none; authorities —; filter#1: actions=[android.intent.action.DOWNLOAD_COMPLETE] categories=[] data=[]
- receiver com.android.thememanager.basemodule.miuixcompat.AppReplacedReceiver — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities —; filter#1: actions=[com.miui.action.APP_REPLACED_ACTION_FOR_THEME] categories=[] data=[]
- provider com.android.thememanager.service.ThemeRuntimeDataProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.provider; no intent filter
- provider com.android.thememanager.maml.MamlDataProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.miui.maml.provider; no intent filter
- provider com.android.thememanager.service.ThemeProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.theme_provider; no intent filter
- provider com.android.thememanager.controller.RemoteIconProvider — permission none; authorities com.android.thememanager.icon; no intent filter
- provider com.android.thememanager.service.ThemeGlimProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.theme_provider_glim; no intent filter
- provider com.android.thememanager.service.ThemeOtaUpdateProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.otaupdate.provider; no intent filter
- provider com.android.thememanager.service.provider.SystemAdContentProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.splashAd; no intent filter
- provider com.android.thememanager.wallpaper.subscription.provider.AutoChangeWallpaperProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.theme_auto_change_wallpaper; no intent filter
- provider com.android.thememanager.wallpaper.WallpaperServiceProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.notify_theme_superwallpaper_restore_default; no intent filter
- provider com.android.thememanager.service.ThemeGlobalSearchProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.service.ThemeGlobalSearchProvider; no intent filter
- activity com.rearScreen.RearScreenListActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.rearscreen_list] categories=[android.intent.category.DEFAULT] data=[]
- activity com.rearScreen.RearScreenSettingActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.rearscreen_setting] categories=[android.intent.category.DEFAULT] data=[]
- activity com.rearScreen.RearScreenNewListActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.rearscreen_new_list] categories=[android.intent.category.DEFAULT] data=[]
- activity com.rearScreen.activity.RearScreenAodSettingActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.rearscreen_aod_setting] categories=[android.intent.category.DEFAULT] data=[]
- activity com.rearScreen.activity.RearScreenSystemWallpaperActivity — permission none; authorities —; no intent filter
- activity com.rearScreen.activity.RearScreenSubListActivity — permission none; authorities —; no intent filter
- activity com.rearScreen.RearScreenDetailActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=http,host=m.zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=https,host=zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=https,host=m.zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/ | scheme=theme,host=m.zhuti.xiaomi.com,pathPrefix=/rearScreenDetail/] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.DEFAULT] data=[scheme=viewrearscreenlocal,host=view.local.resource,pathPattern=.*]
- activity com.rearScreen.activity.RearScreenAIPendingActivity — permission none; authorities —; no intent filter
- activity com.rearScreen.aiapp.activity.RearScreenAiAppDetailActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.rearscreen_ai_app_detail] categories=[android.intent.category.DEFAULT] data=[]
- receiver com.android.thememanager.appwidget.provider.ThemeRecommendProvider_4x2 — permission none; authorities —; filter#1: actions=[android.appwidget.action.APPWIDGET_UPDATE; com.android.thememanager.action.APPWIDGET_CHANGE_DATA; miui.appwidget.action.APPWIDGET_UPDATE] categories=[] data=[]
- receiver com.android.thememanager.appwidget.provider.ThemePopularProvider_2x2 — permission none; authorities —; filter#1: actions=[android.appwidget.action.APPWIDGET_UPDATE; com.android.thememanager.action.APPWIDGET_CHANGE_DATA; miui.appwidget.action.APPWIDGET_UPDATE] categories=[] data=[]
- receiver com.android.thememanager.appwidget.provider.ThemeMoreProvider_4x2 — permission none; authorities —; filter#1: actions=[android.appwidget.action.APPWIDGET_UPDATE; com.android.thememanager.action.APPWIDGET_CHANGE_DATA; miui.appwidget.action.APPWIDGET_UPDATE] categories=[] data=[]
- receiver com.android.thememanager.appwidget.provider.RingtoneNewProvider_2x2 — permission none; authorities —; filter#1: actions=[android.appwidget.action.APPWIDGET_UPDATE; com.android.thememanager.action.APPWIDGET_CHANGE_DATA; miui.appwidget.action.APPWIDGET_UPDATE] categories=[] data=[]
- receiver com.android.thememanager.appwidget.provider.RingtoneAddProvider_2x2 — permission none; authorities —; filter#1: actions=[android.appwidget.action.APPWIDGET_UPDATE; com.android.thememanager.action.APPWIDGET_CHANGE_DATA; miui.appwidget.action.APPWIDGET_UPDATE] categories=[] data=[]
- activity com.personalizedEditor.activity.WallpaperEffectDialogActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.THEME_WALLPAPER_EDITOR_PREVIEW] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.mine.settings.wallpaper.linkedpaper.LinkedWallPaperActivity — permission none; authorities —; no intent filter
- service com.android.thememanager.basemodule.externalresourcedownload.service.ExternalResourceDownloadService — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities —; filter#1: actions=[miui.intent.action.EXTERNAL_RESOURCE_DOWNLOAD] categories=[] data=[]
- provider com.android.thememanager.service.OnlineProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.settings_onlinewallpaper_provider; no intent filter
- receiver com.android.thememanager.CotaSolutionOperatorReceiver — permission none; authorities —; filter#1: actions=[com.android.updater.action.COTA_CARRIER] categories=[] data=[]
- receiver com.rearScreen.receiver.AppCardRemovedReceiver — permission none; authorities —; filter#1: actions=[miui.intent.action.APP_CARD_REMOVED] categories=[] data=[]
- activity com.android.thememanager.activity.ThemeSettingsActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/settingstheme | scheme=http,host=zhuti.xiaomi.com,path=/settingstheme]
- activity com.android.thememanager.mine.designer.home.DesignerActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=http,host=zhuti.xiaomi.com,pathPrefix=/designer | scheme=http,host=m.zhuti.xiaomi.com,pathPrefix=/designer | scheme=theme,host=zhuti.xiaomi.com,pathPrefix=/designer | scheme=theme,host=m.zhuti.xiaomi.com,pathPrefix=/designer]
- activity com.android.thememanager.mine.local.customize.ComponentActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/customize]
- activity com.android.thememanager.mine.superwallpaper.ui.SuperWallpaperListPickerActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,pathPattern=/superwallpaperlist]
- activity com.android.thememanager.mine.settings.FontSettingsActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/settingsfont]
- activity com.android.thememanager.settings.WallpaperSettingsPickerActivity — permission none; authorities —; filter#1: actions=[miui.intent.action.THEME_WALLPAPER_PICKER_PAGE] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.settings.WallpaperSettingsActivity — permission none; authorities —; filter#1: actions=[] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/settingswallpaper | scheme=http,host=zhuti.xiaomi.com,path=/settingswallpaper | scheme=theme,host=zhuti.xiaomi.com,path=/provisionwallpaper] || filter#3: actions=[miui.intent.action.THEME_WALLPAPER_PICKER_OUT_PAGE] categories=[android.intent.category.DEFAULT] data=[] || filter#4: actions=[miui.intent.action.OUT_WALLPAPER_PREVIEW] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.mine.settings.wallpaper.WallpaperSystemActivity — permission none; authorities —; no intent filter
- provider com.android.thememanager.mine.settings.wallpaper.settingsearch.SettingsSearchProvider — permission none; authorities com.android.thememanager.thememanager_settings_search_provider; filter#1: actions=[miui.intent.action.SETTINGS_SEARCH_PROVIDER] categories=[] data=[]
- activity com.android.thememanager.mine.settings.wallpaper.settingsearch.SettingsSearchRouterActivity — permission none; authorities —; no intent filter
- provider com.android.thememanager.mine.settings.wallpaper.external.AodPreviewProvider — permission none; authorities com.android.thememanager.aod_preview_provider; no intent filter
- activity com.android.thememanager.mine.settings.wallpaper.external.WallpaperExternalPreviewActivity — permission none; authorities —; no intent filter
- activity com.android.thememanager.ad.pointsmall.PointsMallActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.BROWSABLE; android.intent.category.DEFAULT] data=[scheme=theme,host=zhuti.xiaomi.com,path=/pointsmall]
- activity com.android.thememanager.ad.pointsmall.PointsDetailActivity — permission none; authorities —; no intent filter
- activity com.theme.pet.utils.PetDebugActivity — permission none; authorities —; no intent filter
- activity com.theme.pet.adopter.PetAdoptDetail — permission none; authorities —; filter#1: actions=[android.intent.action.EDIT; android.intent.action.VIEW; theme.intent.action.PET] categories=[android.intent.category.DEFAULT] data=[scheme=theme | host=pet | pathPrefix=/adopt | scheme=theme | host=pet | pathPrefix=/home]
- provider com.theme.pet.maml.AiPetProvider — permission none; authorities com.android.thememanager.maml.expand.cloud.data; no intent filter
- provider com.theme.pet.maml.MamlTrackProvider — permission none; authorities com.android.thememanager.maml.expand.track; no intent filter
- activity com.android.thememanager.videoedit.VideoEditActivity — permission none; authorities —; filter#1: actions=[android.intent.action.VIEW] categories=[android.intent.category.DEFAULT] data=[]
- activity com.android.thememanager.pay.activity.PaymentMiniActivity — permission none; authorities —; no intent filter
- activity com.android.thememanager.basemodule.ui.CtaDialogActivity — permission none; authorities —; filter#1: actions=[miui.thememanager.ALL_CTA_AND_NETWORK] categories=[android.intent.category.DEFAULT] data=[]
- receiver com.android.thememanager.basemodule.resource.PriorityStorageBroadcastReceiver — permission none; authorities —; filter#1: actions=[miui.intent.action.PRIORITY_STORAGE] categories=[] data=[]
- service com.android.thememanager.basemodule.service.VideoWallpaperService — permission android.permission.BIND_WALLPAPER; authorities —; filter#1: actions=[android.service.wallpaper.WallpaperService] categories=[] data=[]
- service com.android.thememanager.basemodule.depthvideo.service.DepthVideoDownloadService — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities —; filter#1: actions=[miui.intent.action.DEPTH_VIDEO_DOWNLOAD] categories=[] data=[]
- provider com.android.thememanager.basemodule.miuixcompat.MiuixCheckProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.check_miui_version; no intent filter
- provider com.android.thememanager.basemodule.ai.AiSupportProvider — permission miui.permission.USE_INTERNAL_GENERAL_API; authorities com.android.thememanager.check_ai_support; no intent filter
- receiver com.market.sdk.DownloadCompleteReceiver — permission none; authorities —; filter#1: actions=[android.intent.action.DOWNLOAD_COMPLETE] categories=[] data=[]
- activity com.xiaomi.billingclient.ui.ProxyBillingActivity — permission none; authorities —; no intent filter
- receiver com.google.firebase.iid.FirebaseInstanceIdReceiver — permission com.google.android.c2dm.permission.SEND; authorities —; filter#1: actions=[com.google.android.c2dm.intent.RECEIVE] categories=[] data=[]
- service androidx.work.impl.background.systemjob.SystemJobService — permission android.permission.BIND_JOB_SERVICE; authorities —; no intent filter
- receiver androidx.work.impl.diagnostics.DiagnosticsReceiver — permission android.permission.DUMP; authorities —; filter#1: actions=[androidx.work.diagnostics.REQUEST_DIAGNOSTICS] categories=[] data=[]
- receiver androidx.profileinstaller.ProfileInstallReceiver — permission android.permission.DUMP; authorities —; filter#1: actions=[androidx.profileinstaller.action.INSTALL_PROFILE] categories=[] data=[] || filter#2: actions=[androidx.profileinstaller.action.SKIP_FILE] categories=[] data=[] || filter#3: actions=[androidx.profileinstaller.action.SAVE_PROFILE] categories=[] data=[] || filter#4: actions=[androidx.profileinstaller.action.BENCHMARK_OPERATION] categories=[] data=[]
- activity com.miui.keyguard.editor.CommonEditorActivity — permission none; authorities —; filter#1: actions=[] categories=[android.intent.category.DEFAULT] data=[scheme=content | host=com.android.thememanager.fileprovider | host=com.miui.gallery.open] || filter#2: actions=[] categories=[android.intent.category.DEFAULT] data=[]
- activity com.miui.keyguard.editor.CommonDialogActivity — permission none; authorities —; filter#1: actions=[] categories=[android.intent.category.DEFAULT] data=[] || filter#2: actions=[] categories=[android.intent.category.DEFAULT] data=[mimeType=*/*]
- activity com.miui.keyguard.editor.settings.HistoryActivity — permission none; authorities —; filter#1: actions=[miui.keyguard.editor.history] categories=[android.intent.category.DEFAULT] data=[]

## Provider and URI-grant surface

- com.android.thememanager.service.ThemeRuntimeDataProvider — exported true, authority com.android.thememanager.provider, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.maml.MamlDataProvider — exported true, authority com.miui.maml.provider, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.service.ThemeProvider — exported true, authority com.android.thememanager.theme_provider, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.controller.RemoteIconProvider — exported true, authority com.android.thememanager.icon, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.service.ThemeGlimProvider — exported true, authority com.android.thememanager.theme_provider_glim, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- androidx.core.content.FileProvider — exported false, authority com.android.thememanager.fileprovider, grantUriPermissions true, read permission —, write permission —, path permissions —
- com.android.thememanager.service.ThemeOtaUpdateProvider — exported true, authority com.android.thememanager.otaupdate.provider, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.service.provider.SystemAdContentProvider — exported true, authority com.android.thememanager.splashAd, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.wallpaper.subscription.provider.AutoChangeWallpaperProvider — exported true, authority com.android.thememanager.theme_auto_change_wallpaper, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.wallpaper.WallpaperServiceProvider — exported true, authority com.android.thememanager.notify_theme_superwallpaper_restore_default, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.service.ThemeGlobalSearchProvider — exported true, authority com.android.thememanager.service.ThemeGlobalSearchProvider, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.service.OnlineProvider — exported true, authority com.android.thememanager.settings_onlinewallpaper_provider, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.mine.settings.wallpaper.settingsearch.SettingsSearchProvider — exported true, authority com.android.thememanager.thememanager_settings_search_provider, grantUriPermissions true, read permission —, write permission —, path permissions —
- com.android.thememanager.mine.settings.wallpaper.external.AodPreviewProvider — exported true, authority com.android.thememanager.aod_preview_provider, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.theme.pet.maml.AiPetProvider — exported true, authority com.android.thememanager.maml.expand.cloud.data, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.theme.pet.maml.MamlTrackProvider — exported true, authority com.android.thememanager.maml.expand.track, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.basemodule.miuixcompat.MiuixCheckProvider — exported true, authority com.android.thememanager.check_miui_version, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.android.thememanager.basemodule.ai.AiSupportProvider — exported true, authority com.android.thememanager.check_ai_support, grantUriPermissions (not declared), read permission —, write permission —, path permissions —
- com.market.sdk.LazyFileProvider — exported false, authority com.android.thememanager.selfupdate.fileprovider, grantUriPermissions true, read permission —, write permission —, path permissions —

## Components whose exported value is not declared

The literal manifest value is preserved. Do not assume these are externally callable; effective behavior depends on component type, intent filters, and target SDK/platform rules.
- activity com.android.thememanager.theme.landing.OnlineLandingPageActivity — no intent filter
- activity com.android.thememanager.v9.PurchasedOrFavoritedTabActivity — no intent filter
- activity com.android.thememanager.activity.detail.theme.OnlineThemeDetailActivity — no intent filter
- activity com.android.thememanager.ringtone.presetActivity.PresetRingtoneSettingsActivity — no intent filter
- activity com.android.thememanager.mine.others.ThirdPartyPickersActivity — no intent filter
- activity com.miui.maml.MamlConfigSettings — no intent filter
- activity com.miui.maml.ThirdAppPicker — no intent filter
- activity com.android.thememanager.activity.StorageMigrationTipActivity — no intent filter
- activity com.android.thememanager.theme.card.ImmersiveCardActivity — no intent filter
- activity com.android.thememanager.wallpaper.subscription.AlbumListActivity — no intent filter
- activity com.android.thememanager.wallpaper.subscription.WallpaperPreviewActivity — no intent filter
- service com.android.thememanager.wallpaper.ai.core.AIWallpaperService — no intent filter
- activity com.android.thememanager.theme.landing.ResourcePageActivity — no intent filter
- service com.android.thememanager.service.ThemeSchedulerService — no intent filter
- activity com.android.thememanager.mine.local.settings.ThemePreferenceActivity — no intent filter
- activity com.android.thememanager.mine.others.ResourceExchangeActivity — no intent filter
- activity com.theme.pet.home.PetShortCutsDialogActivity — no intent filter
- service com.android.thememanager.basemodule.utils.floatingwindow.FloatingWindowService — no intent filter
- activity com.xiaomi.xout.XTranspantActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTCeilingLandingPageActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTLandingPageActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTPlayableLandingPageActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTVideoLandingPageLink2Activity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTDelegateActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTWebsiteActivity — no intent filter
- service com.bytedance.sdk.openadsdk.multipro.aidl.BinderPoolService — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTAppOpenAdActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTRewardVideoActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTRewardExpressVideoActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTFullScreenVideoActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTFullScreenExpressVideoActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTInterstitialActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTInterstitialExpressActivity — no intent filter
- activity com.bytedance.sdk.openadsdk.activity.TTAdActivity — no intent filter
- activity com.appharbr.sdk.configuration.dashboard.ui.DashboardActivity — no intent filter
- activity com.applovin.sdk.AppLovinWebViewActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerDetailActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerMultiAdActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerAdUnitsListActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerAdUnitWaterfallsListActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerAdUnitDetailActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerCmpNetworksListActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerTcfConsentStatusesListActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerTcfInfoListActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerTcfStringActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerTestLiveNetworkActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerTestModeNetworkActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerUnifiedFlowActivity — no intent filter
- activity com.applovin.mediation.MaxDebuggerWaterfallSegmentsActivity — no intent filter
- activity com.applovin.creative.MaxCreativeDebuggerActivity — no intent filter
- activity com.applovin.creative.MaxCreativeDebuggerDisplayedAdActivity — no intent filter
- service com.miui.global.module_push.jobservice.NotificationJobService — no intent filter
- activity com.zeus.gmc.sdk.mobileads.msa.adjump.AdJumperLoadingActivity — no intent filter

## Source-code triage

- Matching source files: 191
- Captured source lines: 757
- Detailed line index: source-import-surface.md
- Focused JADX files: sibling focused-source/ directory.

## Permissions

- Full list: uses-permissions.txt

## Follow-up priorities

1. Trace exported VIEW/GET_CONTENT/OPEN_DOCUMENT handlers to the real importer and determine whether the imported theme enters the local catalog.
2. Inspect provider authorities, exported state, URI grants, and path-permission rules; provider existence alone is not a vulnerability.
3. Trace ContentResolver/InputStream handling and ZIP/MTZ extraction, especially path normalization and archive-entry validation.
4. Trace database/catalog writes and success callbacks to distinguish persistent import from temporary preview or composite application.
5. Validate candidate behavior in an isolated test environment. No endpoint is labeled vulnerable solely from a string match or manifest declaration.

## Files

- component-surface.csv: all declared Activities, aliases, Services, Receivers, and Providers.
- uses-permissions.txt: requested and app-declared permissions.
- source-import-surface.md: source references around import, URI, file, archive, and persistence APIs.
- report.md: baseline package, component, DEX, and resource index.
- focused-source/INDEX.md: selected JADX source files.
