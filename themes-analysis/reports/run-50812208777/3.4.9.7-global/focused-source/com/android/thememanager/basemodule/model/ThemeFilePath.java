package com.android.thememanager.basemodule.model;

import android.content.Context;
import androidx.core.app.y;
import com.android.thememanager.basemodule.analysis.i;
import com.android.thememanager.basemodule.resource.a;
import com.android.thememanager.basemodule.resource.constants.b;
import com.android.thememanager.basemodule.resource.constants.c;
import com.android.thememanager.basemodule.resource.h;
import com.android.thememanager.basemodule.utils.u1;
import com.android.thememanager.basemodule.utils.wallpaper.c0;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.SourceDebugExtension;
import mg.l;
import mg.m;
import miuix.core.util.f;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes7.dex */
public final class ThemeFilePath {

    @l
    private static ThemeFilePath ALARM = null;

    @l
    private static final String ASYNC_IMPORT_BOOT_AUDIO_PATH;

    @l
    private static final String ASYNC_IMPORT_RESOURCE_PATH;

    @l
    private static final String ASYNC_IMPORT_THEME_PATH;

    @l
    private static final String BUILDIN_IMAGE_BOOT_AUDIO_PATH;

    @l
    public static final String BUILDIN_IMAGE_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @l
    private static final String BUILDIN_IMAGE_RESOURCE_PATH;

    @l
    public static final String BUILDIN_IMAGE_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/preview/theme/";

    @l
    private static final String BUILDIN_IMAGE_THEME_PATH;

    @l
    public static final String BUILDIN_IMAGE_THEME_RELATIVE_PATH_NAME = "theme/.data/preview/theme/";

    @l
    private static ThemeFilePath BootAudio = null;

    @l
    private static final String CONTENT_BOOT_AUDIO_PATH;

    @l
    public static final String CONTENT_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @l
    private static final String CONTENT_RESOURCE_PATH;

    @l
    public static final String CONTENT_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/content/";

    @l
    private static final String CONTENT_THEME_PATH;

    @l
    public static final String CONTENT_THEME_RELATIVE_PATH_NAME = "theme/.data/content/theme/";

    @l
    public static final Companion Companion;

    @l
    private static final String DOWNLOADED_BOOT_AUDIO_PATH;

    @l
    public static final String DOWNLOADED_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @l
    private static final String DOWNLOADED_LOCKSCREEN_PATH;

    @l
    private static final String DOWNLOADED_RESOURCE_PATH;

    @l
    public static final String DOWNLOADED_RESOURCE_RELATIVE_PATH_NAME = "theme/.download/";

    @l
    private static final String DOWNLOADED_THEME_PATH;

    @l
    public static final String DOWNLOADED_THEME_RELATIVE_PATH_NAME = "theme/.download/";

    @l
    private static final String DOWNLOADED_WALLPAPER_PATH;

    @l
    private static ThemeFilePath LOCKSCREEN = null;

    @l
    private static final String META_BOOT_AUDIO_PATH;

    @l
    public static final String META_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @l
    private static final String META_RESOURCE_PATH;

    @l
    public static final String META_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/meta/";

    @l
    private static final String META_THEME_PATH;

    @l
    public static final String META_THEME_RELATIVE_PATH_NAME = "theme/.data/meta/theme/";

    @l
    private static ThemeFilePath Mask = null;

    @l
    private static ThemeFilePath NOTIFICATION = null;

    @l
    private static final String RIGHTS_BOOT_AUDIO_PATH;

    @l
    private static final String RIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME;

    @l
    private static final String RIGHTS_RESOURCE_PATH;

    @l
    public static final String RIGHTS_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/rights/theme/";

    @l
    private static final String RIGHTS_THEME_PATH;

    @l
    public static final String RIGHTS_THEME_RELATIVE_PATH_NAME = "theme/.data/rights/theme/";

    @l
    private static ThemeFilePath RINGTONE = null;

    @l
    public static final String USER_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/meta/";

    @l
    public static final String USER_THEME_RELATIVE_PATH_NAME = "theme/.data/meta/theme/";

    @m
    private static ThemeFilePath WALLPAPER;

    @l
    private static final HashMap<String, ThemeFilePath> otherAudio;

    @l
    private static final HashMap<String, ThemeFilePath> others;

    @l
    private final String asyncImportFolder;

    @l
    private final String buildInImageFolder;

    @l
    private final String buildInImageRelativeFolderName;

    @m
    private String cachePath;

    @m
    private String codePath;

    @l
    private final String contentFolder;

    @l
    private final String contentRelativeFolderName;

    @l
    private final String downloadFolder;

    @l
    private final String downloadRelativeFolderName;

    @l
    private List<String> dynamicSourceFolders;

    @l
    private final String metaFolder;

    @l
    private final String metaRelativeFolderName;

    @m
    private String miuiPath;

    @l
    private final String resourceCode;

    @l
    private final String rightsFolder;

    @l
    private final String rightsRelativeFolderName;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @SourceDebugExtension({"SMAP\nThemeFilePath.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ThemeFilePath.kt\ncom/android/thememanager/basemodule/model/ThemeFilePath$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,648:1\n1#2:649\n381#3,7:650\n381#3,7:657\n1863#4,2:664\n1863#4,2:666\n*S KotlinDebug\n*F\n+ 1 ThemeFilePath.kt\ncom/android/thememanager/basemodule/model/ThemeFilePath$Companion\n*L\n412#1:650,7\n419#1:657,7\n644#1:664,2\n645#1:666,2\n*E\n"})
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createAlarmPath() {
            MethodRecorder.i(1373);
            String DOWNLOADED_ALARM_PATH = b.f59328m;
            Intrinsics.checkNotNullExpressionValue(DOWNLOADED_ALARM_PATH, "DOWNLOADED_ALARM_PATH");
            String META_ALARM_PATH = b.f59340v;
            Intrinsics.checkNotNullExpressionValue(META_ALARM_PATH, "META_ALARM_PATH");
            String CONTENT_ALARM_PATH = b.B;
            Intrinsics.checkNotNullExpressionValue(CONTENT_ALARM_PATH, "CONTENT_ALARM_PATH");
            String RIGHTS_ALARM_PATH = b.G;
            Intrinsics.checkNotNullExpressionValue(RIGHTS_ALARM_PATH, "RIGHTS_ALARM_PATH");
            String BUILDIN_IMAGE_ALARM_PATH = b.L;
            Intrinsics.checkNotNullExpressionValue(BUILDIN_IMAGE_ALARM_PATH, "BUILDIN_IMAGE_ALARM_PATH");
            String ASYNC_IMPORT_ALARM_PATH = b.Q;
            Intrinsics.checkNotNullExpressionValue(ASYNC_IMPORT_ALARM_PATH, "ASYNC_IMPORT_ALARM_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath(y.K0, DOWNLOADED_ALARM_PATH, META_ALARM_PATH, CONTENT_ALARM_PATH, RIGHTS_ALARM_PATH, BUILDIN_IMAGE_ALARM_PATH, ASYNC_IMPORT_ALARM_PATH, b.f59320i, b.f59320i, b.f59320i, b.f59320i, b.f59320i, CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1373);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createBootAudioPath() {
            MethodRecorder.i(1375);
            ThemeFilePath themeFilePath = new ThemeFilePath("bootaudio", getDOWNLOADED_BOOT_AUDIO_PATH(), getMETA_BOOT_AUDIO_PATH(), getCONTENT_BOOT_AUDIO_PATH(), getRIGHTS_BOOT_AUDIO_PATH(), getBUILDIN_IMAGE_BOOT_AUDIO_PATH(), getASYNC_IMPORT_BOOT_AUDIO_PATH(), "ringtone/", "ringtone/", "ringtone/", getRIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME(), "ringtone/", CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1375);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createLockscreenPath() {
            MethodRecorder.i(1370);
            String downloaded_lockscreen_path = getDOWNLOADED_LOCKSCREEN_PATH();
            String META_LOCKSCREEN_PATH = b.f59337s;
            Intrinsics.checkNotNullExpressionValue(META_LOCKSCREEN_PATH, "META_LOCKSCREEN_PATH");
            String CONTENT_LOCKSCREEN_PATH = b.f59343y;
            Intrinsics.checkNotNullExpressionValue(CONTENT_LOCKSCREEN_PATH, "CONTENT_LOCKSCREEN_PATH");
            String RIGHTS_LOCKSCREEN_PATH = b.D;
            Intrinsics.checkNotNullExpressionValue(RIGHTS_LOCKSCREEN_PATH, "RIGHTS_LOCKSCREEN_PATH");
            String BUILDIN_IMAGE_LOCKSCREEN_PATH = b.I;
            Intrinsics.checkNotNullExpressionValue(BUILDIN_IMAGE_LOCKSCREEN_PATH, "BUILDIN_IMAGE_LOCKSCREEN_PATH");
            String ASYNC_IMPORT_LOCKSCREEN_PATH = b.N;
            Intrinsics.checkNotNullExpressionValue(ASYNC_IMPORT_LOCKSCREEN_PATH, "ASYNC_IMPORT_LOCKSCREEN_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath("lockscreen", downloaded_lockscreen_path, META_LOCKSCREEN_PATH, CONTENT_LOCKSCREEN_PATH, RIGHTS_LOCKSCREEN_PATH, BUILDIN_IMAGE_LOCKSCREEN_PATH, ASYNC_IMPORT_LOCKSCREEN_PATH, b.f59318h, b.f59318h, b.f59318h, b.f59318h, b.f59318h, CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1370);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createMaskPath() {
            MethodRecorder.i(1376);
            ThemeFilePath themeFilePath = new ThemeFilePath("theme", getDOWNLOADED_THEME_PATH(), getMETA_THEME_PATH(), getCONTENT_THEME_PATH(), getRIGHTS_THEME_PATH(), getBUILDIN_IMAGE_THEME_PATH(), getASYNC_IMPORT_THEME_PATH(), "theme/.download/", "theme/.data/meta/theme/", ThemeFilePath.CONTENT_THEME_RELATIVE_PATH_NAME, "theme/.data/rights/theme/", "theme/.data/preview/theme/", CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1376);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createNotificationPath() {
            MethodRecorder.i(1372);
            String DOWNLOADED_NOTIFICATION_PATH = b.f59326l;
            Intrinsics.checkNotNullExpressionValue(DOWNLOADED_NOTIFICATION_PATH, "DOWNLOADED_NOTIFICATION_PATH");
            String META_NOTIFICATION_PATH = b.f59339u;
            Intrinsics.checkNotNullExpressionValue(META_NOTIFICATION_PATH, "META_NOTIFICATION_PATH");
            String CONTENT_NOTIFICATION_PATH = b.A;
            Intrinsics.checkNotNullExpressionValue(CONTENT_NOTIFICATION_PATH, "CONTENT_NOTIFICATION_PATH");
            String RIGHTS_NOTIFICATION_PATH = b.F;
            Intrinsics.checkNotNullExpressionValue(RIGHTS_NOTIFICATION_PATH, "RIGHTS_NOTIFICATION_PATH");
            String BUILDIN_IMAGE_NOTIFICATION_PATH = b.K;
            Intrinsics.checkNotNullExpressionValue(BUILDIN_IMAGE_NOTIFICATION_PATH, "BUILDIN_IMAGE_NOTIFICATION_PATH");
            String ASYNC_IMPORT_NOTIFICATION_PATH = b.P;
            Intrinsics.checkNotNullExpressionValue(ASYNC_IMPORT_NOTIFICATION_PATH, "ASYNC_IMPORT_NOTIFICATION_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath(i.f58339n3, DOWNLOADED_NOTIFICATION_PATH, META_NOTIFICATION_PATH, CONTENT_NOTIFICATION_PATH, RIGHTS_NOTIFICATION_PATH, BUILDIN_IMAGE_NOTIFICATION_PATH, ASYNC_IMPORT_NOTIFICATION_PATH, b.f59320i, b.f59320i, b.f59320i, b.f59320i, b.f59320i, CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1372);
            return themeFilePath;
        }

        private final ThemeFilePath createOtherAudioPath(String str) {
            MethodRecorder.i(1374);
            String DOWNLOADED_RINGTONE_PATH = b.f59324k;
            Intrinsics.checkNotNullExpressionValue(DOWNLOADED_RINGTONE_PATH, "DOWNLOADED_RINGTONE_PATH");
            String META_RINGTONE_PATH = b.f59338t;
            Intrinsics.checkNotNullExpressionValue(META_RINGTONE_PATH, "META_RINGTONE_PATH");
            String CONTENT_RINGTONE_PATH = b.f59344z;
            Intrinsics.checkNotNullExpressionValue(CONTENT_RINGTONE_PATH, "CONTENT_RINGTONE_PATH");
            String RIGHTS_RINGTONE_PATH = b.E;
            Intrinsics.checkNotNullExpressionValue(RIGHTS_RINGTONE_PATH, "RIGHTS_RINGTONE_PATH");
            String BUILDIN_IMAGE_RINGTONE_PATH = b.J;
            Intrinsics.checkNotNullExpressionValue(BUILDIN_IMAGE_RINGTONE_PATH, "BUILDIN_IMAGE_RINGTONE_PATH");
            String ASYNC_IMPORT_RINGTONE_PATH = b.O;
            Intrinsics.checkNotNullExpressionValue(ASYNC_IMPORT_RINGTONE_PATH, "ASYNC_IMPORT_RINGTONE_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath(str, DOWNLOADED_RINGTONE_PATH, META_RINGTONE_PATH, CONTENT_RINGTONE_PATH, RIGHTS_RINGTONE_PATH, BUILDIN_IMAGE_RINGTONE_PATH, ASYNC_IMPORT_RINGTONE_PATH, b.f59320i, b.f59320i, b.f59320i, b.f59320i, b.f59320i, CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1374);
            return themeFilePath;
        }

        private final ThemeFilePath createOtherPath(String str) {
            MethodRecorder.i(1377);
            String strK = f.k(str);
            ThemeFilePath themeFilePath = new ThemeFilePath(str, getDOWNLOADED_RESOURCE_PATH(), getMETA_RESOURCE_PATH() + strK, getCONTENT_RESOURCE_PATH() + strK, getRIGHTS_RESOURCE_PATH(), getBUILDIN_IMAGE_RESOURCE_PATH(), getASYNC_IMPORT_RESOURCE_PATH(), "theme/.download/", "theme/.data/meta/" + strK, ThemeFilePath.CONTENT_RESOURCE_RELATIVE_PATH_NAME + strK, "theme/.data/rights/theme/", "theme/.data/preview/theme/", CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1377);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createRingtonePath() {
            MethodRecorder.i(1371);
            String DOWNLOADED_RINGTONE_PATH = b.f59324k;
            Intrinsics.checkNotNullExpressionValue(DOWNLOADED_RINGTONE_PATH, "DOWNLOADED_RINGTONE_PATH");
            String META_RINGTONE_PATH = b.f59338t;
            Intrinsics.checkNotNullExpressionValue(META_RINGTONE_PATH, "META_RINGTONE_PATH");
            String CONTENT_RINGTONE_PATH = b.f59344z;
            Intrinsics.checkNotNullExpressionValue(CONTENT_RINGTONE_PATH, "CONTENT_RINGTONE_PATH");
            String RIGHTS_RINGTONE_PATH = b.E;
            Intrinsics.checkNotNullExpressionValue(RIGHTS_RINGTONE_PATH, "RIGHTS_RINGTONE_PATH");
            String BUILDIN_IMAGE_RINGTONE_PATH = b.J;
            Intrinsics.checkNotNullExpressionValue(BUILDIN_IMAGE_RINGTONE_PATH, "BUILDIN_IMAGE_RINGTONE_PATH");
            String ASYNC_IMPORT_RINGTONE_PATH = b.O;
            Intrinsics.checkNotNullExpressionValue(ASYNC_IMPORT_RINGTONE_PATH, "ASYNC_IMPORT_RINGTONE_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath("ringtone", DOWNLOADED_RINGTONE_PATH, META_RINGTONE_PATH, CONTENT_RINGTONE_PATH, RIGHTS_RINGTONE_PATH, BUILDIN_IMAGE_RINGTONE_PATH, ASYNC_IMPORT_RINGTONE_PATH, b.f59320i, b.f59320i, b.f59320i, b.f59320i, b.f59320i, CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1371);
            return themeFilePath;
        }

        private final ThemeFilePath createWallpaperPath() {
            MethodRecorder.i(1369);
            String downloaded_wallpaper_path = getDOWNLOADED_WALLPAPER_PATH();
            String META_WALLPAPER_PATH = b.f59336r;
            Intrinsics.checkNotNullExpressionValue(META_WALLPAPER_PATH, "META_WALLPAPER_PATH");
            String CONTENT_WALLPAPER_PATH = b.f59342x;
            Intrinsics.checkNotNullExpressionValue(CONTENT_WALLPAPER_PATH, "CONTENT_WALLPAPER_PATH");
            String RIGHTS_WALLPAPER_PATH = b.C;
            Intrinsics.checkNotNullExpressionValue(RIGHTS_WALLPAPER_PATH, "RIGHTS_WALLPAPER_PATH");
            String BUILDIN_IMAGE_WALLPAPER_PATH = b.H;
            Intrinsics.checkNotNullExpressionValue(BUILDIN_IMAGE_WALLPAPER_PATH, "BUILDIN_IMAGE_WALLPAPER_PATH");
            String ASYNC_IMPORT_WALLPAPER_PATH = b.M;
            Intrinsics.checkNotNullExpressionValue(ASYNC_IMPORT_WALLPAPER_PATH, "ASYNC_IMPORT_WALLPAPER_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath("wallpaper", downloaded_wallpaper_path, META_WALLPAPER_PATH, CONTENT_WALLPAPER_PATH, RIGHTS_WALLPAPER_PATH, BUILDIN_IMAGE_WALLPAPER_PATH, ASYNC_IMPORT_WALLPAPER_PATH, b.f59318h, b.f59318h, b.f59318h, b.f59318h, b.f59318h, CollectionsKt.emptyList());
            themeFilePath.refresh();
            MethodRecorder.o(1369);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void setSourceFolderByPriorityStorage(List<String> list, String str, String str2) {
            MethodRecorder.i(1378);
            if (!h.h()) {
                list.add(str);
            } else if (h.e()) {
                list.add(str2);
                list.add(str);
            } else {
                list.add(str);
                list.add(str2);
            }
            MethodRecorder.o(1378);
        }

        @l
        public final ThemeFilePath get(@l String resourceCode) {
            ThemeFilePath mask;
            MethodRecorder.i(1368);
            Intrinsics.checkNotNullParameter(resourceCode, "resourceCode");
            if (Intrinsics.areEqual("wallpaper", resourceCode)) {
                if (getWALLPAPER() == null) {
                    ThemeFilePath themeFilePathCreateWallpaperPath = createWallpaperPath();
                    themeFilePathCreateWallpaperPath.refresh();
                    setWALLPAPER(themeFilePathCreateWallpaperPath);
                }
                mask = getWALLPAPER();
                Intrinsics.checkNotNull(mask);
                mask.refresh();
            } else if (Intrinsics.areEqual("lockscreen", resourceCode)) {
                mask = getLOCKSCREEN();
                mask.refresh();
            } else if (Intrinsics.areEqual("ringtone", resourceCode)) {
                mask = getRINGTONE();
                mask.refresh();
            } else if (Intrinsics.areEqual(i.f58339n3, resourceCode)) {
                mask = getNOTIFICATION();
                mask.refresh();
            } else if (Intrinsics.areEqual(y.K0, resourceCode)) {
                mask = getALARM();
                mask.refresh();
            } else if (Intrinsics.areEqual("bootaudio", resourceCode)) {
                mask = getBootAudio();
                mask.refresh();
            } else if (Intrinsics.areEqual("theme", resourceCode)) {
                mask = getMask();
                mask.refresh();
            } else if (a.d(resourceCode)) {
                HashMap<String, ThemeFilePath> otherAudio = getOtherAudio();
                ThemeFilePath themeFilePathCreateOtherAudioPath = otherAudio.get(resourceCode);
                if (themeFilePathCreateOtherAudioPath == null) {
                    themeFilePathCreateOtherAudioPath = ThemeFilePath.Companion.createOtherAudioPath(resourceCode);
                    themeFilePathCreateOtherAudioPath.dynamicSourceFolders = themeFilePathCreateOtherAudioPath.refreshOtherAudioPaths();
                    otherAudio.put(resourceCode, themeFilePathCreateOtherAudioPath);
                }
                mask = themeFilePathCreateOtherAudioPath;
                mask.refresh();
            } else {
                HashMap<String, ThemeFilePath> others = getOthers();
                ThemeFilePath themeFilePathCreateOtherPath = others.get(resourceCode);
                if (themeFilePathCreateOtherPath == null) {
                    themeFilePathCreateOtherPath = ThemeFilePath.Companion.createOtherPath(resourceCode);
                    themeFilePathCreateOtherPath.dynamicSourceFolders = themeFilePathCreateOtherPath.refreshOtherPaths();
                    others.put(resourceCode, themeFilePathCreateOtherPath);
                }
                mask = themeFilePathCreateOtherPath;
                mask.refresh();
            }
            MethodRecorder.o(1368);
            return mask;
        }

        @l
        public final ThemeFilePath getALARM() {
            MethodRecorder.i(1360);
            ThemeFilePath themeFilePath = ThemeFilePath.ALARM;
            MethodRecorder.o(1360);
            return themeFilePath;
        }

        @l
        public final String getASYNC_IMPORT_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1351);
            String str = ThemeFilePath.ASYNC_IMPORT_BOOT_AUDIO_PATH;
            MethodRecorder.o(1351);
            return str;
        }

        @l
        public final String getASYNC_IMPORT_RESOURCE_PATH() {
            MethodRecorder.i(1349);
            String str = ThemeFilePath.ASYNC_IMPORT_RESOURCE_PATH;
            MethodRecorder.o(1349);
            return str;
        }

        @l
        public final String getASYNC_IMPORT_THEME_PATH() {
            MethodRecorder.i(1350);
            String str = ThemeFilePath.ASYNC_IMPORT_THEME_PATH;
            MethodRecorder.o(1350);
            return str;
        }

        @l
        public final String getBUILDIN_IMAGE_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1348);
            String str = ThemeFilePath.BUILDIN_IMAGE_BOOT_AUDIO_PATH;
            MethodRecorder.o(1348);
            return str;
        }

        @l
        public final String getBUILDIN_IMAGE_RESOURCE_PATH() {
            MethodRecorder.i(1346);
            String str = ThemeFilePath.BUILDIN_IMAGE_RESOURCE_PATH;
            MethodRecorder.o(1346);
            return str;
        }

        @l
        public final String getBUILDIN_IMAGE_THEME_PATH() {
            MethodRecorder.i(1347);
            String str = ThemeFilePath.BUILDIN_IMAGE_THEME_PATH;
            MethodRecorder.o(1347);
            return str;
        }

        @l
        public final ThemeFilePath getBootAudio() {
            MethodRecorder.i(1362);
            ThemeFilePath themeFilePath = ThemeFilePath.BootAudio;
            MethodRecorder.o(1362);
            return themeFilePath;
        }

        @l
        public final String getCONTENT_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1341);
            String str = ThemeFilePath.CONTENT_BOOT_AUDIO_PATH;
            MethodRecorder.o(1341);
            return str;
        }

        @l
        public final String getCONTENT_RESOURCE_PATH() {
            MethodRecorder.i(1339);
            String str = ThemeFilePath.CONTENT_RESOURCE_PATH;
            MethodRecorder.o(1339);
            return str;
        }

        @l
        public final String getCONTENT_THEME_PATH() {
            MethodRecorder.i(1340);
            String str = ThemeFilePath.CONTENT_THEME_PATH;
            MethodRecorder.o(1340);
            return str;
        }

        @l
        public final String getDOWNLOADED_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1335);
            String str = ThemeFilePath.DOWNLOADED_BOOT_AUDIO_PATH;
            MethodRecorder.o(1335);
            return str;
        }

        @l
        public final String getDOWNLOADED_LOCKSCREEN_PATH() {
            MethodRecorder.i(1332);
            String str = ThemeFilePath.DOWNLOADED_LOCKSCREEN_PATH;
            MethodRecorder.o(1332);
            return str;
        }

        @l
        public final String getDOWNLOADED_RESOURCE_PATH() {
            MethodRecorder.i(1333);
            String str = ThemeFilePath.DOWNLOADED_RESOURCE_PATH;
            MethodRecorder.o(1333);
            return str;
        }

        @l
        public final String getDOWNLOADED_THEME_PATH() {
            MethodRecorder.i(1334);
            String str = ThemeFilePath.DOWNLOADED_THEME_PATH;
            MethodRecorder.o(1334);
            return str;
        }

        @l
        public final String getDOWNLOADED_WALLPAPER_PATH() {
            MethodRecorder.i(1331);
            String str = ThemeFilePath.DOWNLOADED_WALLPAPER_PATH;
            MethodRecorder.o(1331);
            return str;
        }

        @l
        public final ThemeFilePath getLOCKSCREEN() {
            MethodRecorder.i(1354);
            ThemeFilePath themeFilePath = ThemeFilePath.LOCKSCREEN;
            MethodRecorder.o(1354);
            return themeFilePath;
        }

        @l
        public final String getMETA_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1338);
            String str = ThemeFilePath.META_BOOT_AUDIO_PATH;
            MethodRecorder.o(1338);
            return str;
        }

        @l
        public final String getMETA_RESOURCE_PATH() {
            MethodRecorder.i(1336);
            String str = ThemeFilePath.META_RESOURCE_PATH;
            MethodRecorder.o(1336);
            return str;
        }

        @l
        public final String getMETA_THEME_PATH() {
            MethodRecorder.i(1337);
            String str = ThemeFilePath.META_THEME_PATH;
            MethodRecorder.o(1337);
            return str;
        }

        @l
        public final ThemeFilePath getMask() {
            MethodRecorder.i(1364);
            ThemeFilePath themeFilePath = ThemeFilePath.Mask;
            MethodRecorder.o(1364);
            return themeFilePath;
        }

        @l
        public final ThemeFilePath getNOTIFICATION() {
            MethodRecorder.i(1358);
            ThemeFilePath themeFilePath = ThemeFilePath.NOTIFICATION;
            MethodRecorder.o(1358);
            return themeFilePath;
        }

        @l
        public final HashMap<String, ThemeFilePath> getOtherAudio() {
            MethodRecorder.i(1367);
            HashMap<String, ThemeFilePath> map = ThemeFilePath.otherAudio;
            MethodRecorder.o(1367);
            return map;
        }

        @l
        public final HashMap<String, ThemeFilePath> getOthers() {
            MethodRecorder.i(1366);
            HashMap<String, ThemeFilePath> map = ThemeFilePath.others;
            MethodRecorder.o(1366);
            return map;
        }

        @l
        public final String getRIGHTS_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1344);
            String str = ThemeFilePath.RIGHTS_BOOT_AUDIO_PATH;
            MethodRecorder.o(1344);
            return str;
        }

        @l
        public final String getRIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME() {
            MethodRecorder.i(1345);
            String str = ThemeFilePath.RIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME;
            MethodRecorder.o(1345);
            return str;
        }

        @l
        public final String getRIGHTS_RESOURCE_PATH() {
            MethodRecorder.i(1342);
            String str = ThemeFilePath.RIGHTS_RESOURCE_PATH;
            MethodRecorder.o(1342);
            return str;
        }

        @l
        public final String getRIGHTS_THEME_PATH() {
            MethodRecorder.i(1343);
            String str = ThemeFilePath.RIGHTS_THEME_PATH;
            MethodRecorder.o(1343);
            return str;
        }

        @l
        public final ThemeFilePath getRINGTONE() {
            MethodRecorder.i(1356);
            ThemeFilePath themeFilePath = ThemeFilePath.RINGTONE;
            MethodRecorder.o(1356);
            return themeFilePath;
        }

        @m
        public final ThemeFilePath getWALLPAPER() {
            MethodRecorder.i(1352);
            ThemeFilePath themeFilePath = ThemeFilePath.WALLPAPER;
            MethodRecorder.o(1352);
            return themeFilePath;
        }

        public final void refreshAll() {
            MethodRecorder.i(1379);
            ThemeFilePath wallpaper = getWALLPAPER();
            if (wallpaper != null) {
                wallpaper.refresh();
            }
            getLOCKSCREEN().refresh();
            getRINGTONE().refresh();
            getNOTIFICATION().refresh();
            getALARM().refresh();
            getBootAudio().refresh();
            getMask().refresh();
            Collection<ThemeFilePath> collectionValues = getOthers().values();
            Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
            Iterator<T> it = collectionValues.iterator();
            while (it.hasNext()) {
                ((ThemeFilePath) it.next()).refresh();
            }
            Collection<ThemeFilePath> collectionValues2 = getOtherAudio().values();
            Intrinsics.checkNotNullExpressionValue(collectionValues2, "<get-values>(...)");
            Iterator<T> it2 = collectionValues2.iterator();
            while (it2.hasNext()) {
                ((ThemeFilePath) it2.next()).refresh();
            }
            MethodRecorder.o(1379);
        }

        public final void setALARM(@l ThemeFilePath themeFilePath) {
            MethodRecorder.i(1361);
            Intrinsics.checkNotNullParameter(themeFilePath, "<set-?>");
            ThemeFilePath.ALARM = themeFilePath;
            MethodRecorder.o(1361);
        }

        public final void setBootAudio(@l ThemeFilePath themeFilePath) {
            MethodRecorder.i(1363);
            Intrinsics.checkNotNullParameter(themeFilePath, "<set-?>");
            ThemeFilePath.BootAudio = themeFilePath;
            MethodRecorder.o(1363);
        }

        public final void setLOCKSCREEN(@l ThemeFilePath themeFilePath) {
            MethodRecorder.i(1355);
            Intrinsics.checkNotNullParameter(themeFilePath, "<set-?>");
            ThemeFilePath.LOCKSCREEN = themeFilePath;
            MethodRecorder.o(1355);
        }

        public final void setMask(@l ThemeFilePath themeFilePath) {
            MethodRecorder.i(1365);
            Intrinsics.checkNotNullParameter(themeFilePath, "<set-?>");
            ThemeFilePath.Mask = themeFilePath;
            MethodRecorder.o(1365);
        }

        public final void setNOTIFICATION(@l ThemeFilePath themeFilePath) {
            MethodRecorder.i(1359);
            Intrinsics.checkNotNullParameter(themeFilePath, "<set-?>");
            ThemeFilePath.NOTIFICATION = themeFilePath;
            MethodRecorder.o(1359);
        }

        public final void setRINGTONE(@l ThemeFilePath themeFilePath) {
            MethodRecorder.i(1357);
            Intrinsics.checkNotNullParameter(themeFilePath, "<set-?>");
            ThemeFilePath.RINGTONE = themeFilePath;
            MethodRecorder.o(1357);
        }

        public final void setWALLPAPER(@m ThemeFilePath themeFilePath) {
            MethodRecorder.i(1353);
            ThemeFilePath.WALLPAPER = themeFilePath;
            MethodRecorder.o(1353);
        }

        private Companion() {
        }
    }

    static {
        Companion companion = new Companion(null);
        Companion = companion;
        String str = b.f59310d;
        DOWNLOADED_WALLPAPER_PATH = str + b.f59318h;
        DOWNLOADED_LOCKSCREEN_PATH = str + b.f59318h;
        DOWNLOADED_RESOURCE_PATH = str + "theme/.download/";
        DOWNLOADED_THEME_PATH = str + "theme/.download/";
        DOWNLOADED_BOOT_AUDIO_PATH = str + "ringtone/";
        META_RESOURCE_PATH = str + "theme/.data/meta/";
        META_THEME_PATH = str + "theme/.data/meta/theme/";
        META_BOOT_AUDIO_PATH = str + "ringtone/";
        CONTENT_RESOURCE_PATH = str + CONTENT_RESOURCE_RELATIVE_PATH_NAME;
        CONTENT_THEME_PATH = str + CONTENT_THEME_RELATIVE_PATH_NAME;
        CONTENT_BOOT_AUDIO_PATH = str + "ringtone/";
        RIGHTS_RESOURCE_PATH = str + "theme/.data/rights/theme/";
        RIGHTS_THEME_PATH = str + "theme/.data/rights/theme/";
        RIGHTS_BOOT_AUDIO_PATH = str + "ringtone/";
        RIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME = str + "ringtone/";
        BUILDIN_IMAGE_RESOURCE_PATH = str + "theme/.data/preview/theme/";
        BUILDIN_IMAGE_THEME_PATH = str + "theme/.data/preview/theme/";
        BUILDIN_IMAGE_BOOT_AUDIO_PATH = str + "ringtone/";
        String str2 = b.f59304a;
        ASYNC_IMPORT_RESOURCE_PATH = str2 + "theme/.data/import/theme/";
        ASYNC_IMPORT_THEME_PATH = str2 + "theme/.data/import/theme/";
        ASYNC_IMPORT_BOOT_AUDIO_PATH = str2 + "ringtone/";
        LOCKSCREEN = companion.createLockscreenPath();
        RINGTONE = companion.createRingtonePath();
        NOTIFICATION = companion.createNotificationPath();
        ALARM = companion.createAlarmPath();
        BootAudio = companion.createBootAudioPath();
        Mask = companion.createMaskPath();
        others = new HashMap<>();
        otherAudio = new HashMap<>();
    }

    public ThemeFilePath(@l String resourceCode, @l String downloadFolder, @l String metaFolder, @l String contentFolder, @l String rightsFolder, @l String buildInImageFolder, @l String asyncImportFolder, @l String downloadRelativeFolderName, @l String metaRelativeFolderName, @l String contentRelativeFolderName, @l String rightsRelativeFolderName, @l String buildInImageRelativeFolderName, @l List<String> dynamicSourceFolders) {
        Intrinsics.checkNotNullParameter(resourceCode, "resourceCode");
        Intrinsics.checkNotNullParameter(downloadFolder, "downloadFolder");
        Intrinsics.checkNotNullParameter(metaFolder, "metaFolder");
        Intrinsics.checkNotNullParameter(contentFolder, "contentFolder");
        Intrinsics.checkNotNullParameter(rightsFolder, "rightsFolder");
        Intrinsics.checkNotNullParameter(buildInImageFolder, "buildInImageFolder");
        Intrinsics.checkNotNullParameter(asyncImportFolder, "asyncImportFolder");
        Intrinsics.checkNotNullParameter(downloadRelativeFolderName, "downloadRelativeFolderName");
        Intrinsics.checkNotNullParameter(metaRelativeFolderName, "metaRelativeFolderName");
        Intrinsics.checkNotNullParameter(contentRelativeFolderName, "contentRelativeFolderName");
        Intrinsics.checkNotNullParameter(rightsRelativeFolderName, "rightsRelativeFolderName");
        Intrinsics.checkNotNullParameter(buildInImageRelativeFolderName, "buildInImageRelativeFolderName");
        Intrinsics.checkNotNullParameter(dynamicSourceFolders, "dynamicSourceFolders");
        this.resourceCode = resourceCode;
        this.downloadFolder = downloadFolder;
        this.metaFolder = metaFolder;
        this.contentFolder = contentFolder;
        this.rightsFolder = rightsFolder;
        this.buildInImageFolder = buildInImageFolder;
        this.asyncImportFolder = asyncImportFolder;
        this.downloadRelativeFolderName = downloadRelativeFolderName;
        this.metaRelativeFolderName = metaRelativeFolderName;
        this.contentRelativeFolderName = contentRelativeFolderName;
        this.rightsRelativeFolderName = rightsRelativeFolderName;
        this.buildInImageRelativeFolderName = buildInImageRelativeFolderName;
        this.dynamicSourceFolders = dynamicSourceFolders;
        Context contextB = m3.a.b();
        this.miuiPath = b.f59304a;
        this.cachePath = f.k(u1.a(contextB).getAbsolutePath());
        this.codePath = f.k(resourceCode);
    }

    private final List<String> refreshAlarmPaths() {
        MethodRecorder.i(1227);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f59304a;
        String str2 = str + b.f59320i;
        String str3 = b.f59308c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f59320i);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Ou));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Mu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Nu));
        arrayList.add(c.Gu);
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.Fu);
        MethodRecorder.o(1227);
        return arrayList;
    }

    private final List<String> refreshBootAudioPaths() {
        MethodRecorder.i(1229);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f59304a;
        String str2 = str + b.f59320i;
        String str3 = b.f59308c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f59320i);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(com.android.thememanager.basemodule.resource.constants.f.VB));
        arrayList.add("/system/media/audio/ringtones/");
        MethodRecorder.o(1229);
        return arrayList;
    }

    private final List<String> refreshLockscreenPaths() {
        MethodRecorder.i(1224);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f59304a;
        String str2 = str + b.f59318h;
        String str3 = b.f59308c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f59318h);
        companion.setSourceFolderByPriorityStorage(arrayList, str + b.f59314f, str3 + b.f59314f);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Lu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Ku));
        arrayList.add(c.uu);
        arrayList.add(c.tu);
        MethodRecorder.o(1224);
        return arrayList;
    }

    private final List<String> refreshMaskPaths() {
        MethodRecorder.i(1230);
        ArrayList arrayList = new ArrayList();
        arrayList.add(com.android.thememanager.basemodule.resource.constants.f.PB);
        arrayList.add(com.android.thememanager.basemodule.resource.constants.f.YB);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(com.android.thememanager.basemodule.resource.constants.f.UB));
        Companion.setSourceFolderByPriorityStorage(arrayList, b.f59304a + "theme/.data/meta/theme/", b.f59308c + "theme/.data/meta/theme/");
        MethodRecorder.o(1230);
        return arrayList;
    }

    private final List<String> refreshNotificationPaths() {
        MethodRecorder.i(1226);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f59304a;
        String str2 = str + b.f59320i;
        String str3 = b.f59308c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f59320i);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Nu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Mu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Ou));
        arrayList.add(c.Fu);
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.Gu);
        MethodRecorder.o(1226);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> refreshOtherAudioPaths() {
        MethodRecorder.i(1228);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f59304a;
        String str2 = str + b.f59320i;
        String str3 = b.f59308c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f59320i);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Mu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Nu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Ou));
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.Fu);
        arrayList.add(c.Gu);
        MethodRecorder.o(1228);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> refreshOtherPaths() {
        MethodRecorder.i(1231);
        ArrayList arrayList = new ArrayList();
        String strK = f.k(this.resourceCode);
        arrayList.add(com.android.thememanager.basemodule.resource.constants.f.OB + strK);
        arrayList.add(com.android.thememanager.basemodule.resource.constants.f.XB + strK);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(com.android.thememanager.basemodule.resource.constants.f.TB + strK));
        Companion.setSourceFolderByPriorityStorage(arrayList, b.f59304a + "theme/.data/meta/" + strK, b.f59308c + "theme/.data/meta/" + strK);
        MethodRecorder.o(1231);
        return arrayList;
    }

    private final List<String> refreshRingtonePaths() {
        MethodRecorder.i(1225);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f59304a;
        String str2 = str + b.f59320i;
        String str3 = b.f59308c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f59320i);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Mu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Nu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Ou));
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.Fu);
        arrayList.add(c.Gu);
        MethodRecorder.o(1225);
        return arrayList;
    }

    private final List<String> refreshWallpaperPaths() {
        MethodRecorder.i(1223);
        ArrayList arrayList = new ArrayList();
        if (com.android.thememanager.basemodule.utils.device.h.h()) {
            arrayList.add(c.Qu);
        }
        Companion companion = Companion;
        String str = b.f59304a;
        String str2 = str + b.f59318h;
        String str3 = b.f59308c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f59318h);
        companion.setSourceFolderByPriorityStorage(arrayList, str + b.f59314f, str3 + b.f59314f);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Lu));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.q(c.Ku));
        arrayList.add(c.uu);
        arrayList.add(c.tu);
        File fileG = c0.g();
        if (fileG != null && fileG.exists()) {
            arrayList.add(fileG.getAbsolutePath());
        }
        arrayList.add(c.wu);
        if (k3.f.f177018b.d().getShowThemeWallpaper()) {
            arrayList.add(str + "theme/.data/content/wallpaper/");
            arrayList.add(str + "theme/.data/content/lockscreen/");
        }
        MethodRecorder.o(1223);
        return arrayList;
    }

    @l
    public final String getAsyncImportFolder() {
        MethodRecorder.i(1203);
        String str = this.asyncImportFolder;
        MethodRecorder.o(1203);
        return str;
    }

    @l
    public final String getBaseDataCacheFolder() {
        MethodRecorder.i(1213);
        String str = this.cachePath + this.codePath;
        MethodRecorder.o(1213);
        return str;
    }

    @l
    public final String getBaseDataFolder() {
        MethodRecorder.i(1211);
        String str = this.miuiPath + this.codePath + c.Tu;
        MethodRecorder.o(1211);
        return str;
    }

    @l
    public final String getBaseImageCacheFolder() {
        MethodRecorder.i(1214);
        String str = this.miuiPath + c.Ru + this.codePath;
        MethodRecorder.o(1214);
        return str;
    }

    @l
    public final String getBuildInImageFolder() {
        MethodRecorder.i(1202);
        String str = this.buildInImageFolder;
        MethodRecorder.o(1202);
        return str;
    }

    @l
    public final String getBuildInImageRelativeFolderName() {
        MethodRecorder.i(1208);
        String str = this.buildInImageRelativeFolderName;
        MethodRecorder.o(1208);
        return str;
    }

    @l
    public final String getContentFolder() {
        MethodRecorder.i(com.miui.keyguardtemplate.a.f130758f);
        String str = this.contentFolder;
        MethodRecorder.o(com.miui.keyguardtemplate.a.f130758f);
        return str;
    }

    @l
    public final String getContentRelativeFolderName() {
        MethodRecorder.i(1206);
        String str = this.contentRelativeFolderName;
        MethodRecorder.o(1206);
        return str;
    }

    @l
    public final String getDetailCacheFolder() {
        MethodRecorder.i(1216);
        String str = getBaseDataCacheFolder() + c.av;
        MethodRecorder.o(1216);
        return str;
    }

    @l
    public final String getDownloadFolder() {
        MethodRecorder.i(1198);
        String str = this.downloadFolder;
        MethodRecorder.o(1198);
        return str;
    }

    @l
    public final String getDownloadRelativeFolderName() {
        MethodRecorder.i(1204);
        String str = this.downloadRelativeFolderName;
        MethodRecorder.o(1204);
        return str;
    }

    @l
    public final String getListCacheFolder() {
        MethodRecorder.i(1215);
        String str = getBaseDataCacheFolder() + c.Zu;
        MethodRecorder.o(1215);
        return str;
    }

    @l
    public final String getMetaFolder() {
        MethodRecorder.i(1199);
        String str = this.metaFolder;
        MethodRecorder.o(1199);
        return str;
    }

    @l
    public final String getMetaRelativeFolderName() {
        MethodRecorder.i(1205);
        String str = this.metaRelativeFolderName;
        MethodRecorder.o(1205);
        return str;
    }

    @l
    public final String getPageCacheFolder() {
        MethodRecorder.i(1217);
        String str = getBaseDataCacheFolder() + c.bv;
        MethodRecorder.o(1217);
        return str;
    }

    @l
    public final String getPreviewCacheFolder() {
        MethodRecorder.i(1221);
        String str = getBaseImageCacheFolder() + "preview/";
        MethodRecorder.o(1221);
        return str;
    }

    @l
    public final String getRecommendImageCacheFolder() {
        MethodRecorder.i(1222);
        String str = getBaseImageCacheFolder() + c.gv;
        MethodRecorder.o(1222);
        return str;
    }

    @l
    public final File getResourceBaseFolder() {
        MethodRecorder.i(1212);
        File file = new File(this.miuiPath + this.codePath);
        MethodRecorder.o(1212);
        return file;
    }

    @l
    public final String getResourceCode() {
        MethodRecorder.i(1197);
        String str = this.resourceCode;
        MethodRecorder.o(1197);
        return str;
    }

    @l
    public final String getRightsFolder() {
        MethodRecorder.i(1201);
        String str = this.rightsFolder;
        MethodRecorder.o(1201);
        return str;
    }

    @l
    public final String getRightsRelativeFolderName() {
        MethodRecorder.i(1207);
        String str = this.rightsRelativeFolderName;
        MethodRecorder.o(1207);
        return str;
    }

    @l
    public final String getSearchHintCacheFolder() {
        MethodRecorder.i(1219);
        String str = getBaseDataCacheFolder() + c.dv;
        MethodRecorder.o(1219);
        return str;
    }

    @l
    public final List<String> getSourceFolders() {
        MethodRecorder.i(1209);
        List<String> list = CollectionsKt.toList(this.dynamicSourceFolders);
        MethodRecorder.o(1209);
        return list;
    }

    @l
    public final String getThumbnailCacheFolder() {
        MethodRecorder.i(1220);
        String str = getBaseImageCacheFolder() + c.ev;
        MethodRecorder.o(1220);
        return str;
    }

    @l
    public final String getVersionCacheFolder() {
        MethodRecorder.i(1218);
        String str = getBaseDataCacheFolder() + c.cv;
        MethodRecorder.o(1218);
        return str;
    }

    public final void refresh() {
        List<String> listRefreshOtherAudioPaths;
        MethodRecorder.i(1210);
        if (Intrinsics.areEqual(this.resourceCode, "wallpaper")) {
            listRefreshOtherAudioPaths = refreshWallpaperPaths();
        } else if (Intrinsics.areEqual(this.resourceCode, "lockscreen")) {
            listRefreshOtherAudioPaths = refreshLockscreenPaths();
        } else if (Intrinsics.areEqual(this.resourceCode, "ringtone")) {
            listRefreshOtherAudioPaths = refreshRingtonePaths();
        } else if (Intrinsics.areEqual(this.resourceCode, i.f58339n3)) {
            listRefreshOtherAudioPaths = refreshNotificationPaths();
        } else if (Intrinsics.areEqual(this.resourceCode, y.K0)) {
            listRefreshOtherAudioPaths = refreshAlarmPaths();
        } else if (Intrinsics.areEqual(this.resourceCode, "bootaudio")) {
            listRefreshOtherAudioPaths = refreshBootAudioPaths();
        } else if (Intrinsics.areEqual(this.resourceCode, "theme")) {
            listRefreshOtherAudioPaths = refreshMaskPaths();
        } else {
            listRefreshOtherAudioPaths = a.d(this.resourceCode) ? refreshOtherAudioPaths() : refreshOtherPaths();
        }
        this.dynamicSourceFolders = listRefreshOtherAudioPaths;
        MethodRecorder.o(1210);
    }
}
