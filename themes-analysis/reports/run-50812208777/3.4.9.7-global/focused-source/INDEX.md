# Focused Xiaomi Themes source extraction

JADX source files include local MTZ import, importer package, public screenshot alias, network helpers when matched, and local-resource routing.
A source match is a navigation clue; inspect call sites and runtime behavior before treating it as an exposed import API.

Selected files: 33

## com/android/thememanager/basemodule/unzip/b.java

- Selection: filename match
- Matched source lines: 3
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/b.java

Matched lines:

- L38: EventRecorder.a(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
- L40: LifeCycleRecorder.onTraceBegin(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
- L52: LifeCycleRecorder.onTraceEnd(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");

## com/android/thememanager/basemodule/unzip/c.java

- Selection: filename match
- Matched source lines: 2
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/c.java

Matched lines:

- L61: private static final String f60018n = "ThemeImportManager";
- L428: Log.d(f60018n, "IdleUpdateThemeTask:import completion and apply");

## com/android/thememanager/ThemeResourceTabActivity.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/ThemeResourceTabActivity.java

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

## com/android/thememanager/basemodule/unzip/ImportException.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/ImportException.java

## com/android/thememanager/basemodule/unzip/UpdateException.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/UpdateException.java

## com/android/thememanager/basemodule/unzip/a.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/a.java

## com/android/thememanager/basemodule/unzip/e.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/e.java

## com/android/thememanager/basemodule/unzip/g.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/g.java

## com/android/thememanager/basemodule/unzip/h.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/h.java

## com/android/thememanager/basemodule/unzip/model/Manifest.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/model/Manifest.java

## com/android/thememanager/basemodule/unzip/model/Update.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/model/Update.java

## com/android/thememanager/basemodule/unzip/model/UpdateBundle.java

- Selection: filename match
- Matched source lines: 0
- Saved as: full source
- Output: com/android/thememanager/basemodule/unzip/model/UpdateBundle.java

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

## com/android/thememanager/basemodule/ai/db/AIGenerateDao_Impl.java

- Selection: content match
- Matched source lines: 16
- Saved as: full source
- Output: com/android/thememanager/basemodule/ai/db/AIGenerateDao_Impl.java

Matched lines:

- L111: String str13 = entity.mtzUrl;
- L117: String str14 = entity.mtzLocalUrl;
- L252: String str13 = entity.mtzUrl;
- L258: String str14 = entity.mtzLocalUrl;
- L392: aIWallpaperBean.mtzUrl = null;
- L394: aIWallpaperBean.mtzUrl = fVarK0.P1(i18);
- L398: aIWallpaperBean.mtzLocalUrl = null;
- L400: aIWallpaperBean.mtzLocalUrl = fVarK0.P1(i19);
- L561: aIWallpaperBean.mtzUrl = null;
- L563: aIWallpaperBean.mtzUrl = fVarK0.P1(iD19);
- L566: aIWallpaperBean.mtzLocalUrl = null;
- L568: aIWallpaperBean.mtzLocalUrl = fVarK0.P1(iD20);
- L728: aIWallpaperBean.mtzUrl = null;
- L730: aIWallpaperBean.mtzUrl = fVarK0.P1(i18);
- L734: aIWallpaperBean.mtzLocalUrl = null;
- L736: aIWallpaperBean.mtzLocalUrl = fVarK0.P1(i19);

## com/android/thememanager/basemodule/model/ThemeFilePath.java

- Selection: content match
- Matched source lines: 6
- Saved as: full source
- Output: com/android/thememanager/basemodule/model/ThemeFilePath.java

Matched lines:

- L41: private static final String ASYNC_IMPORT_THEME_PATH;
- L280: ThemeFilePath themeFilePath = new ThemeFilePath("theme", getDOWNLOADED_THEME_PATH(), getMETA_THEME_PATH(), getCONTENT_THEME_PATH(), getRIGHTS_THEME_PATH(), getBUILDIN_IMAGE_THEME_PATH(), getASYNC_IMPORT_THEME_PATH(), ...
- L473: public final String getASYNC_IMPORT_THEME_PATH() {
- L475: String str = ThemeFilePath.ASYNC_IMPORT_THEME_PATH;
- L790: ASYNC_IMPORT_RESOURCE_PATH = str2 + "theme/.data/import/theme/";
- L791: ASYNC_IMPORT_THEME_PATH = str2 + "theme/.data/import/theme/";

## com/android/thememanager/wallpaper/ai/handle/progress/c.java

- Selection: content match
- Matched source lines: 5
- Saved as: full source
- Output: com/android/thememanager/wallpaper/ai/handle/progress/c.java

Matched lines:

- L80: String str = aIWallpaperBean.mtzLocalUrl;
- L149: resource.setContentPath(bean.mtzLocalUrl);
- L559: aIWallpaperBean2.mtzLocalUrl = file.getAbsolutePath();
- L592: String strA = aIWallpaperBean2.isBuildRearScreen() ? com.android.thememanager.util.b.a(aIWallpaperBean2.aesKey, aIWallpaperBean2.mtzUrl) : this.f85502l;
- L638: aIWallpaperBean2.mtzLocalUrl = file.getAbsolutePath();

## com/android/thememanager/basemodule/ai/db/AIWallpaperBean.java

- Selection: content match
- Matched source lines: 4
- Saved as: full source
- Output: com/android/thememanager/basemodule/ai/db/AIWallpaperBean.java

Matched lines:

- L267: aIWallpaperBean.mtzUrl = this.mtzUrl;
- L268: aIWallpaperBean.mtzLocalUrl = this.mtzLocalUrl;
- L331: if (TextUtils.equals(this.localIdentify, aIWallpaperBean.localIdentify) && TextUtils.equals(this.bizId, aIWallpaperBean.bizId) && TextUtils.equals(this.coverPicPath, aIWallpaperBean.coverPicPath) && TextUtils.equals(t...
- L340: int iHashCode = Objects.hashCode(this.localIdentify) + Objects.hashCode(this.bizId) + Objects.hashCode(this.coverPicPath) + Objects.hashCode(this.taskId) + Objects.hashCode(this.aesKey) + Objects.hashCode(this.state) ...

## com/android/thememanager/basemodule/resource/e.java

- Selection: content match
- Matched source lines: 3
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/e.java

Matched lines:

- L704: return ".mtz";
- L716: return ".mtz";
- L719: return ".mtz";

## com/android/thememanager/controller/cdk/b.java

- Selection: content match
- Matched source lines: 2
- Saved as: full source
- Output: com/android/thememanager/controller/cdk/b.java

Matched lines:

- L191: z8.a.h(b.f61337c, "onImportSuccessful: " + onlineId);
- L270: z8.a.h(f61337c, "onImportSuccessful: ");

## com/android/thememanager/theme/main/home/helper/s.java

- Selection: content match
- Matched source lines: 2
- Saved as: full source
- Output: com/android/thememanager/theme/main/home/helper/s.java

Matched lines:

- L86: Log.i("TabRevision", "ThemeResourceImportObserver onImportSuccessful");
- L100: Log.i("TabRevision", "ThemeResourceImportObserver init");

## com/android/thememanager/basemodule/ai/c.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/ai/c.java

Matched lines:

- L58: aiAcquireBean.mtzUrl = bb.b.f48581j;

## com/android/thememanager/basemodule/analysis/g.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/analysis/g.java

Matched lines:

- L7: public static final String Rt = ".mtz";

## com/android/thememanager/basemodule/resource/constants/c.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/constants/c.java

Matched lines:

- L86: public static final String sv = ".mtz";

## com/android/thememanager/basemodule/resource/constants/f.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/constants/f.java

Matched lines:

- L248: public static final String nC = ".mtz";

## com/android/thememanager/basemodule/resource/model/Resource.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/basemodule/resource/model/Resource.java

Matched lines:

- L26: public static final String CLASSIC_THEME_LOCAL_ID = "0";

## com/android/thememanager/mine/local/customize/a.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/mine/local/customize/a.java

Matched lines:

- L105: f71294n = str + "backup.mtz";

## com/android/thememanager/wallpaper/ai/handle/progress/g.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/wallpaper/ai/handle/progress/g.java

Matched lines:

- L239: aIWallpaperBean.mtzUrl = (list5 == null || (aiAcquireBean7 = list5.get(0)) == null) ? null : aiAcquireBean7.mtzUrl;

## com/android/thememanager/wallpaper/ai/handle/progress/h.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/wallpaper/ai/handle/progress/h.java

Matched lines:

- L228: aIWallpaperBean2.mtzUrl = (list9 == null || (aiAcquireBean6 = list9.get(0)) == null) ? null : aiAcquireBean6.mtzUrl;

## com/android/thememanager/wallpaper/ai/localres/a.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/wallpaper/ai/localres/a.java

Matched lines:

- L244: aIWallpaperBean.mtzLocalUrl = resLocalPath;

## com/android/thememanager/widget/viewmodel/g.java

- Selection: content match
- Matched source lines: 1
- Saved as: full source
- Output: com/android/thememanager/widget/viewmodel/g.java

Matched lines:

- L538: oVar.f86226f = f86319o + file2.getName() + ".mtz";
