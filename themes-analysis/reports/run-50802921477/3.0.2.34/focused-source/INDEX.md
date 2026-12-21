# Focused Xiaomi Themes source extraction

Only JADX-decompiled source files related to local MTZ import, the public screenshot alias, or local-resource routing are included.
A source match is a navigation clue; inspect call sites and runtime behavior before treating it as an exposed import API.

Selected files: 19

## com/android/thememanager/activity/ApplyThemeForScreenshot.java

- Selection: filename match
- Matched source lines: 11
- Saved as: full source
- Output: com/android/thememanager/activity/ApplyThemeForScreenshot.java

Matched lines:

- L67: private static final String f35417k = "theme_file_path";
- L70: private static final String f35418l = "theme_apply_flags";
- L73: private static final String f35419m = "theme_remove_flags";
- L76: private static final String f35420n = "api_called_from";
- L197: if (TextUtils.isEmpty(str) || !str.startsWith("/sdcard") || !str.endsWith(".mtz")) {
- L203: this.f35435b = strSubstring.substring(0, strSubstring.lastIndexOf(".mtz"));
- L274: if (TextUtils.isEmpty(str) || !str.startsWith("/sdcard") || !str.endsWith(".mtz")) {
- L281: String strSubstring2 = strSubstring.substring(0, strSubstring.lastIndexOf(".mtz"));
- L312: Cursor cursorQuery = b3.a.b().getContentResolver().query(MediaStore.Files.getContentUri("external"), null, "(owner_package_name LIKE '%com.android.themamanager%' OR _display_name LIKE '" + str + "%.mtz' )", null, null);
- L429: private static final String f35446c = "/sdcard/Android/data/com.android.thememanager/files/snapshot/tmp.mtz";
- L716: map.put("apply_directly_api_called_from", this.f35430f);

## com/android/thememanager/ThemeResourceTabActivity.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/ThemeResourceTabActivity.java

## com/android/thememanager/activity/LocalResourceDetailFragment.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/activity/LocalResourceDetailFragment.java

## com/android/thememanager/activity/ThemeDetailActivity.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/activity/ThemeDetailActivity.java

## com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/activity/detail/theme/OnlineThemeDetailActivity.java

## com/android/thememanager/mine/others/ResourceExchangeActivity.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/mine/others/ResourceExchangeActivity.java

## com/android/thememanager/mine/others/ThirdPartyPickersActivity.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/mine/others/ThirdPartyPickersActivity.java

## com/android/thememanager/basemodule/model/ThemeFilePath.java

- Selection: content match
- Matched source lines: 6
- Saved as: full source
- Output: com/android/thememanager/basemodule/model/ThemeFilePath.java

Matched lines:

- L39: private static final String ASYNC_IMPORT_THEME_PATH;
- L277: ThemeFilePath themeFilePath = new ThemeFilePath("theme", getDOWNLOADED_THEME_PATH(), getMETA_THEME_PATH(), getCONTENT_THEME_PATH(), getRIGHTS_THEME_PATH(), getBUILDIN_IMAGE_THEME_PATH(), getASYNC_IMPORT_THEME_PATH(), ...
- L470: public final String getASYNC_IMPORT_THEME_PATH() {
- L472: String str = ThemeFilePath.ASYNC_IMPORT_THEME_PATH;
- L787: ASYNC_IMPORT_RESOURCE_PATH = str2 + "theme/.data/import/theme/";
- L788: ASYNC_IMPORT_THEME_PATH = str2 + "theme/.data/import/theme/";

## com/android/thememanager/basemodule/resource/ResourceHelper.java

- Selection: content match
- Matched source lines: 3
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/ResourceHelper.java

Matched lines:

- L693: return ".mtz";
- L705: return ".mtz";
- L708: return ".mtz";

## com/android/thememanager/basemodule/unzip/b.java

- Selection: content match
- Matched source lines: 3
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/b.java

Matched lines:

- L36: EventRecorder.a(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
- L38: LifeCycleRecorder.onTraceBegin(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
- L50: LifeCycleRecorder.onTraceEnd(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");

## com/android/thememanager/basemodule/unzip/c.java

- Selection: content match
- Matched source lines: 2
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/c.java

Matched lines:

- L60: private static final String f41626n = "ThemeImportManager";
- L419: Log.d(f41626n, "IdleUpdateThemeTask:import completion and apply");

## com/android/thememanager/controller/cdk/MiCoinCdkMgr.java

- Selection: content match
- Matched source lines: 2
- Saved as: full source
- Output: com/android/thememanager/controller/cdk/MiCoinCdkMgr.java

Matched lines:

- L187: l7.a.h(MiCoinCdkMgr.f42743c, "onImportSuccessful: " + onlineId);
- L240: l7.a.h(f42743c, "onImportSuccessful: ");

## com/android/thememanager/theme/main/home/helper/n.java

- Selection: content match
- Matched source lines: 2
- Saved as: full source
- Output: com/android/thememanager/theme/main/home/helper/n.java

Matched lines:

- L81: Log.i("TabRevision", "ThemeResourceImportObserver onImportSuccessful");
- L95: Log.i("TabRevision", "ThemeResourceImportObserver init");

## com/android/thememanager/basemodule/analysis/d.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/analysis/d.java

Matched lines:

- L23: public static final String qj = ".mtz";

## com/android/thememanager/basemodule/resource/constants/ThemeResourceConstants.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/constants/ThemeResourceConstants.java

Matched lines:

- L258: public static final String rr = ".mtz";

## com/android/thememanager/basemodule/resource/constants/c.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/constants/c.java

Matched lines:

- L26: public static final String Ok = ".mtz";

## com/android/thememanager/basemodule/resource/model/Resource.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/model/Resource.java

Matched lines:

- L23: public static final String CLASSIC_THEME_LOCAL_ID = "0";

## com/android/thememanager/mine/local/customize/a.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/mine/local/customize/a.java

Matched lines:

- L98: f51533n = str + "backup.mtz";

## com/android/thememanager/widget/viewmodel/WidgetHistoryViewModel.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/widget/viewmodel/WidgetHistoryViewModel.java

Matched lines:

- L154: mVar.f64857f = f64915h + file2.getName() + ".mtz";
