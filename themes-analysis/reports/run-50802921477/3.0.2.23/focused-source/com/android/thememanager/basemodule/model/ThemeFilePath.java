package com.android.thememanager.basemodule.model;

import android.content.Context;
import androidx.core.app.w;
import androidx.room.RoomDatabase;
import com.android.thememanager.basemodule.analysis.f;
import com.android.thememanager.basemodule.resource.a;
import com.android.thememanager.basemodule.resource.constants.ThemeResourceConstants;
import com.android.thememanager.basemodule.resource.constants.b;
import com.android.thememanager.basemodule.resource.constants.c;
import com.android.thememanager.basemodule.resource.g;
import com.android.thememanager.basemodule.utils.a1;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.zeus.utils.h;
import he.k;
import he.l;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f0;
import kotlin.jvm.internal.t0;
import kotlin.jvm.internal.u;
import miuix.core.util.e;

/* JADX INFO: loaded from: classes3.dex */
public final class ThemeFilePath {

    @k
    private static ThemeFilePath ALARM = null;

    @k
    private static final String ASYNC_IMPORT_BOOT_AUDIO_PATH;

    @k
    private static final String ASYNC_IMPORT_RESOURCE_PATH;

    @k
    private static final String ASYNC_IMPORT_THEME_PATH;

    @k
    private static final String BUILDIN_IMAGE_BOOT_AUDIO_PATH;

    @k
    public static final String BUILDIN_IMAGE_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @k
    private static final String BUILDIN_IMAGE_RESOURCE_PATH;

    @k
    public static final String BUILDIN_IMAGE_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/preview/theme/";

    @k
    private static final String BUILDIN_IMAGE_THEME_PATH;

    @k
    public static final String BUILDIN_IMAGE_THEME_RELATIVE_PATH_NAME = "theme/.data/preview/theme/";

    @k
    private static ThemeFilePath BootAudio = null;

    @k
    private static final String CONTENT_BOOT_AUDIO_PATH;

    @k
    public static final String CONTENT_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @k
    private static final String CONTENT_RESOURCE_PATH;

    @k
    public static final String CONTENT_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/content/";

    @k
    private static final String CONTENT_THEME_PATH;

    @k
    public static final String CONTENT_THEME_RELATIVE_PATH_NAME = "theme/.data/content/theme/";

    @k
    public static final Companion Companion;

    @k
    private static final String DOWNLOADED_BOOT_AUDIO_PATH;

    @k
    public static final String DOWNLOADED_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @k
    private static final String DOWNLOADED_LOCKSCREEN_PATH;

    @k
    private static final String DOWNLOADED_RESOURCE_PATH;

    @k
    public static final String DOWNLOADED_RESOURCE_RELATIVE_PATH_NAME = "theme/.download/";

    @k
    private static final String DOWNLOADED_THEME_PATH;

    @k
    public static final String DOWNLOADED_THEME_RELATIVE_PATH_NAME = "theme/.download/";

    @k
    private static final String DOWNLOADED_WALLPAPER_PATH;

    @k
    private static ThemeFilePath LOCKSCREEN = null;

    @k
    private static final String META_BOOT_AUDIO_PATH;

    @k
    public static final String META_BOOT_AUDIO_RELATIVE_PATH_NAME = "ringtone/";

    @k
    private static final String META_RESOURCE_PATH;

    @k
    public static final String META_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/meta/";

    @k
    private static final String META_THEME_PATH;

    @k
    public static final String META_THEME_RELATIVE_PATH_NAME = "theme/.data/meta/theme/";

    @k
    private static ThemeFilePath Mask = null;

    @k
    private static ThemeFilePath NOTIFICATION = null;

    @k
    private static final String RIGHTS_BOOT_AUDIO_PATH;

    @k
    private static final String RIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME;

    @k
    private static final String RIGHTS_RESOURCE_PATH;

    @k
    public static final String RIGHTS_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/rights/theme/";

    @k
    private static final String RIGHTS_THEME_PATH;

    @k
    public static final String RIGHTS_THEME_RELATIVE_PATH_NAME = "theme/.data/rights/theme/";

    @k
    private static ThemeFilePath RINGTONE = null;

    @k
    public static final String USER_RESOURCE_RELATIVE_PATH_NAME = "theme/.data/meta/";

    @k
    public static final String USER_THEME_RELATIVE_PATH_NAME = "theme/.data/meta/theme/";

    @l
    private static ThemeFilePath WALLPAPER;

    @k
    private static final HashMap<String, ThemeFilePath> otherAudio;

    @k
    private static final HashMap<String, ThemeFilePath> others;

    @k
    private final String asyncImportFolder;

    @k
    private final String buildInImageFolder;

    @k
    private final String buildInImageRelativeFolderName;

    @l
    private String cachePath;

    @l
    private String codePath;

    @k
    private final String contentFolder;

    @k
    private final String contentRelativeFolderName;

    @k
    private final String downloadFolder;

    @k
    private final String downloadRelativeFolderName;

    @k
    private List<String> dynamicSourceFolders;

    @k
    private final String metaFolder;

    @k
    private final String metaRelativeFolderName;

    @l
    private String miuiPath;

    @k
    private final String resourceCode;

    @k
    private final String rightsFolder;

    @k
    private final String rightsRelativeFolderName;

    @t0({"SMAP\nThemeFilePath.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ThemeFilePath.kt\ncom/android/thememanager/basemodule/model/ThemeFilePath$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,642:1\n1#2:643\n381#3,7:644\n381#3,7:651\n1863#4,2:658\n1863#4,2:660\n*S KotlinDebug\n*F\n+ 1 ThemeFilePath.kt\ncom/android/thememanager/basemodule/model/ThemeFilePath$Companion\n*L\n406#1:644,7\n413#1:651,7\n638#1:658,2\n639#1:660,2\n*E\n"})
    public static final class Companion {
        public /* synthetic */ Companion(u uVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createAlarmPath() {
            MethodRecorder.i(1037);
            String DOWNLOADED_ALARM_PATH = b.f40934l;
            f0.o(DOWNLOADED_ALARM_PATH, "DOWNLOADED_ALARM_PATH");
            String META_ALARM_PATH = b.f40946u;
            f0.o(META_ALARM_PATH, "META_ALARM_PATH");
            String CONTENT_ALARM_PATH = b.A;
            f0.o(CONTENT_ALARM_PATH, "CONTENT_ALARM_PATH");
            String RIGHTS_ALARM_PATH = b.F;
            f0.o(RIGHTS_ALARM_PATH, "RIGHTS_ALARM_PATH");
            String BUILDIN_IMAGE_ALARM_PATH = b.Z;
            f0.o(BUILDIN_IMAGE_ALARM_PATH, "BUILDIN_IMAGE_ALARM_PATH");
            String ASYNC_IMPORT_ALARM_PATH = b.f40949v2;
            f0.o(ASYNC_IMPORT_ALARM_PATH, "ASYNC_IMPORT_ALARM_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath(w.K0, DOWNLOADED_ALARM_PATH, META_ALARM_PATH, CONTENT_ALARM_PATH, RIGHTS_ALARM_PATH, BUILDIN_IMAGE_ALARM_PATH, ASYNC_IMPORT_ALARM_PATH, b.f40927h, b.f40927h, b.f40927h, b.f40927h, b.f40927h, kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1037);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createBootAudioPath() {
            MethodRecorder.i(1039);
            ThemeFilePath themeFilePath = new ThemeFilePath("bootaudio", getDOWNLOADED_BOOT_AUDIO_PATH(), getMETA_BOOT_AUDIO_PATH(), getCONTENT_BOOT_AUDIO_PATH(), getRIGHTS_BOOT_AUDIO_PATH(), getBUILDIN_IMAGE_BOOT_AUDIO_PATH(), getASYNC_IMPORT_BOOT_AUDIO_PATH(), "ringtone/", "ringtone/", "ringtone/", getRIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME(), "ringtone/", kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1039);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createLockscreenPath() {
            MethodRecorder.i(1034);
            String downloaded_lockscreen_path = getDOWNLOADED_LOCKSCREEN_PATH();
            String META_LOCKSCREEN_PATH = b.f40941r;
            f0.o(META_LOCKSCREEN_PATH, "META_LOCKSCREEN_PATH");
            String CONTENT_LOCKSCREEN_PATH = b.f40951x;
            f0.o(CONTENT_LOCKSCREEN_PATH, "CONTENT_LOCKSCREEN_PATH");
            String RIGHTS_LOCKSCREEN_PATH = b.C;
            f0.o(RIGHTS_LOCKSCREEN_PATH, "RIGHTS_LOCKSCREEN_PATH");
            String BUILDIN_IMAGE_LOCKSCREEN_PATH = b.R;
            f0.o(BUILDIN_IMAGE_LOCKSCREEN_PATH, "BUILDIN_IMAGE_LOCKSCREEN_PATH");
            String ASYNC_IMPORT_LOCKSCREEN_PATH = b.f40933k1;
            f0.o(ASYNC_IMPORT_LOCKSCREEN_PATH, "ASYNC_IMPORT_LOCKSCREEN_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath("lockscreen", downloaded_lockscreen_path, META_LOCKSCREEN_PATH, CONTENT_LOCKSCREEN_PATH, RIGHTS_LOCKSCREEN_PATH, BUILDIN_IMAGE_LOCKSCREEN_PATH, ASYNC_IMPORT_LOCKSCREEN_PATH, b.f40926g, b.f40926g, b.f40926g, b.f40926g, b.f40926g, kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1034);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createMaskPath() {
            MethodRecorder.i(1040);
            ThemeFilePath themeFilePath = new ThemeFilePath("theme", getDOWNLOADED_THEME_PATH(), getMETA_THEME_PATH(), getCONTENT_THEME_PATH(), getRIGHTS_THEME_PATH(), getBUILDIN_IMAGE_THEME_PATH(), getASYNC_IMPORT_THEME_PATH(), "theme/.download/", "theme/.data/meta/theme/", ThemeFilePath.CONTENT_THEME_RELATIVE_PATH_NAME, "theme/.data/rights/theme/", "theme/.data/preview/theme/", kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1040);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createNotificationPath() {
            MethodRecorder.i(1036);
            String DOWNLOADED_NOTIFICATION_PATH = b.f40931k;
            f0.o(DOWNLOADED_NOTIFICATION_PATH, "DOWNLOADED_NOTIFICATION_PATH");
            String META_NOTIFICATION_PATH = b.f40945t;
            f0.o(META_NOTIFICATION_PATH, "META_NOTIFICATION_PATH");
            String CONTENT_NOTIFICATION_PATH = b.f40953z;
            f0.o(CONTENT_NOTIFICATION_PATH, "CONTENT_NOTIFICATION_PATH");
            String RIGHTS_NOTIFICATION_PATH = b.E;
            f0.o(RIGHTS_NOTIFICATION_PATH, "RIGHTS_NOTIFICATION_PATH");
            String BUILDIN_IMAGE_NOTIFICATION_PATH = b.Y;
            f0.o(BUILDIN_IMAGE_NOTIFICATION_PATH, "BUILDIN_IMAGE_NOTIFICATION_PATH");
            String ASYNC_IMPORT_NOTIFICATION_PATH = b.C1;
            f0.o(ASYNC_IMPORT_NOTIFICATION_PATH, "ASYNC_IMPORT_NOTIFICATION_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath(f.f40015m3, DOWNLOADED_NOTIFICATION_PATH, META_NOTIFICATION_PATH, CONTENT_NOTIFICATION_PATH, RIGHTS_NOTIFICATION_PATH, BUILDIN_IMAGE_NOTIFICATION_PATH, ASYNC_IMPORT_NOTIFICATION_PATH, b.f40927h, b.f40927h, b.f40927h, b.f40927h, b.f40927h, kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1036);
            return themeFilePath;
        }

        private final ThemeFilePath createOtherAudioPath(String str) {
            MethodRecorder.i(1038);
            String DOWNLOADED_RINGTONE_PATH = b.f40930j;
            f0.o(DOWNLOADED_RINGTONE_PATH, "DOWNLOADED_RINGTONE_PATH");
            String META_RINGTONE_PATH = b.f40942s;
            f0.o(META_RINGTONE_PATH, "META_RINGTONE_PATH");
            String CONTENT_RINGTONE_PATH = b.f40952y;
            f0.o(CONTENT_RINGTONE_PATH, "CONTENT_RINGTONE_PATH");
            String RIGHTS_RINGTONE_PATH = b.D;
            f0.o(RIGHTS_RINGTONE_PATH, "RIGHTS_RINGTONE_PATH");
            String BUILDIN_IMAGE_RINGTONE_PATH = b.X;
            f0.o(BUILDIN_IMAGE_RINGTONE_PATH, "BUILDIN_IMAGE_RINGTONE_PATH");
            String ASYNC_IMPORT_RINGTONE_PATH = b.f40948v1;
            f0.o(ASYNC_IMPORT_RINGTONE_PATH, "ASYNC_IMPORT_RINGTONE_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath(str, DOWNLOADED_RINGTONE_PATH, META_RINGTONE_PATH, CONTENT_RINGTONE_PATH, RIGHTS_RINGTONE_PATH, BUILDIN_IMAGE_RINGTONE_PATH, ASYNC_IMPORT_RINGTONE_PATH, b.f40927h, b.f40927h, b.f40927h, b.f40927h, b.f40927h, kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1038);
            return themeFilePath;
        }

        private final ThemeFilePath createOtherPath(String str) {
            MethodRecorder.i(1041);
            String strK = e.k(str);
            ThemeFilePath themeFilePath = new ThemeFilePath(str, getDOWNLOADED_RESOURCE_PATH(), getMETA_RESOURCE_PATH() + strK, getCONTENT_RESOURCE_PATH() + strK, getRIGHTS_RESOURCE_PATH(), getBUILDIN_IMAGE_RESOURCE_PATH(), getASYNC_IMPORT_RESOURCE_PATH(), "theme/.download/", "theme/.data/meta/" + strK, ThemeFilePath.CONTENT_RESOURCE_RELATIVE_PATH_NAME + strK, "theme/.data/rights/theme/", "theme/.data/preview/theme/", kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1041);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final ThemeFilePath createRingtonePath() {
            MethodRecorder.i(1035);
            String DOWNLOADED_RINGTONE_PATH = b.f40930j;
            f0.o(DOWNLOADED_RINGTONE_PATH, "DOWNLOADED_RINGTONE_PATH");
            String META_RINGTONE_PATH = b.f40942s;
            f0.o(META_RINGTONE_PATH, "META_RINGTONE_PATH");
            String CONTENT_RINGTONE_PATH = b.f40952y;
            f0.o(CONTENT_RINGTONE_PATH, "CONTENT_RINGTONE_PATH");
            String RIGHTS_RINGTONE_PATH = b.D;
            f0.o(RIGHTS_RINGTONE_PATH, "RIGHTS_RINGTONE_PATH");
            String BUILDIN_IMAGE_RINGTONE_PATH = b.X;
            f0.o(BUILDIN_IMAGE_RINGTONE_PATH, "BUILDIN_IMAGE_RINGTONE_PATH");
            String ASYNC_IMPORT_RINGTONE_PATH = b.f40948v1;
            f0.o(ASYNC_IMPORT_RINGTONE_PATH, "ASYNC_IMPORT_RINGTONE_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath("ringtone", DOWNLOADED_RINGTONE_PATH, META_RINGTONE_PATH, CONTENT_RINGTONE_PATH, RIGHTS_RINGTONE_PATH, BUILDIN_IMAGE_RINGTONE_PATH, ASYNC_IMPORT_RINGTONE_PATH, b.f40927h, b.f40927h, b.f40927h, b.f40927h, b.f40927h, kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(1035);
            return themeFilePath;
        }

        private final ThemeFilePath createWallpaperPath() {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19113m0);
            String downloaded_wallpaper_path = getDOWNLOADED_WALLPAPER_PATH();
            String META_WALLPAPER_PATH = b.f40939q;
            f0.o(META_WALLPAPER_PATH, "META_WALLPAPER_PATH");
            String CONTENT_WALLPAPER_PATH = b.f40950w;
            f0.o(CONTENT_WALLPAPER_PATH, "CONTENT_WALLPAPER_PATH");
            String RIGHTS_WALLPAPER_PATH = b.B;
            f0.o(RIGHTS_WALLPAPER_PATH, "RIGHTS_WALLPAPER_PATH");
            String BUILDIN_IMAGE_WALLPAPER_PATH = b.G;
            f0.o(BUILDIN_IMAGE_WALLPAPER_PATH, "BUILDIN_IMAGE_WALLPAPER_PATH");
            String ASYNC_IMPORT_WALLPAPER_PATH = b.f40932k0;
            f0.o(ASYNC_IMPORT_WALLPAPER_PATH, "ASYNC_IMPORT_WALLPAPER_PATH");
            ThemeFilePath themeFilePath = new ThemeFilePath("wallpaper", downloaded_wallpaper_path, META_WALLPAPER_PATH, CONTENT_WALLPAPER_PATH, RIGHTS_WALLPAPER_PATH, BUILDIN_IMAGE_WALLPAPER_PATH, ASYNC_IMPORT_WALLPAPER_PATH, b.f40926g, b.f40926g, b.f40926g, b.f40926g, b.f40926g, kotlin.collections.f0.H());
            themeFilePath.refresh();
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19113m0);
            return themeFilePath;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void setSourceFolderByPriorityStorage(List<String> list, String str, String str2) {
            MethodRecorder.i(1042);
            if (!g.h()) {
                list.add(str);
            } else if (g.e()) {
                list.add(str2);
                list.add(str);
            } else {
                list.add(str);
                list.add(str2);
            }
            MethodRecorder.o(1042);
        }

        @k
        public final ThemeFilePath get(@k String resourceCode) {
            ThemeFilePath mask;
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19111l0);
            f0.p(resourceCode, "resourceCode");
            if (f0.g("wallpaper", resourceCode)) {
                if (getWALLPAPER() == null) {
                    ThemeFilePath themeFilePathCreateWallpaperPath = createWallpaperPath();
                    themeFilePathCreateWallpaperPath.refresh();
                    setWALLPAPER(themeFilePathCreateWallpaperPath);
                }
                mask = getWALLPAPER();
                f0.m(mask);
                mask.refresh();
            } else if (f0.g("lockscreen", resourceCode)) {
                mask = getLOCKSCREEN();
                mask.refresh();
            } else if (f0.g("ringtone", resourceCode)) {
                mask = getRINGTONE();
                mask.refresh();
            } else if (f0.g(f.f40015m3, resourceCode)) {
                mask = getNOTIFICATION();
                mask.refresh();
            } else if (f0.g(w.K0, resourceCode)) {
                mask = getALARM();
                mask.refresh();
            } else if (f0.g("bootaudio", resourceCode)) {
                mask = getBootAudio();
                mask.refresh();
            } else if (f0.g("theme", resourceCode)) {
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
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19111l0);
            return mask;
        }

        @k
        public final ThemeFilePath getALARM() {
            MethodRecorder.i(1024);
            ThemeFilePath themeFilePath = ThemeFilePath.ALARM;
            MethodRecorder.o(1024);
            return themeFilePath;
        }

        @k
        public final String getASYNC_IMPORT_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1015);
            String str = ThemeFilePath.ASYNC_IMPORT_BOOT_AUDIO_PATH;
            MethodRecorder.o(1015);
            return str;
        }

        @k
        public final String getASYNC_IMPORT_RESOURCE_PATH() {
            MethodRecorder.i(1013);
            String str = ThemeFilePath.ASYNC_IMPORT_RESOURCE_PATH;
            MethodRecorder.o(1013);
            return str;
        }

        @k
        public final String getASYNC_IMPORT_THEME_PATH() {
            MethodRecorder.i(1014);
            String str = ThemeFilePath.ASYNC_IMPORT_THEME_PATH;
            MethodRecorder.o(1014);
            return str;
        }

        @k
        public final String getBUILDIN_IMAGE_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1012);
            String str = ThemeFilePath.BUILDIN_IMAGE_BOOT_AUDIO_PATH;
            MethodRecorder.o(1012);
            return str;
        }

        @k
        public final String getBUILDIN_IMAGE_RESOURCE_PATH() {
            MethodRecorder.i(1010);
            String str = ThemeFilePath.BUILDIN_IMAGE_RESOURCE_PATH;
            MethodRecorder.o(1010);
            return str;
        }

        @k
        public final String getBUILDIN_IMAGE_THEME_PATH() {
            MethodRecorder.i(1011);
            String str = ThemeFilePath.BUILDIN_IMAGE_THEME_PATH;
            MethodRecorder.o(1011);
            return str;
        }

        @k
        public final ThemeFilePath getBootAudio() {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19099f0);
            ThemeFilePath themeFilePath = ThemeFilePath.BootAudio;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19099f0);
            return themeFilePath;
        }

        @k
        public final String getCONTENT_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1005);
            String str = ThemeFilePath.CONTENT_BOOT_AUDIO_PATH;
            MethodRecorder.o(1005);
            return str;
        }

        @k
        public final String getCONTENT_RESOURCE_PATH() {
            MethodRecorder.i(1003);
            String str = ThemeFilePath.CONTENT_RESOURCE_PATH;
            MethodRecorder.o(1003);
            return str;
        }

        @k
        public final String getCONTENT_THEME_PATH() {
            MethodRecorder.i(1004);
            String str = ThemeFilePath.CONTENT_THEME_PATH;
            MethodRecorder.o(1004);
            return str;
        }

        @k
        public final String getDOWNLOADED_BOOT_AUDIO_PATH() {
            MethodRecorder.i(RoomDatabase.MAX_BIND_PARAMETER_CNT);
            String str = ThemeFilePath.DOWNLOADED_BOOT_AUDIO_PATH;
            MethodRecorder.o(RoomDatabase.MAX_BIND_PARAMETER_CNT);
            return str;
        }

        @k
        public final String getDOWNLOADED_LOCKSCREEN_PATH() {
            MethodRecorder.i(996);
            String str = ThemeFilePath.DOWNLOADED_LOCKSCREEN_PATH;
            MethodRecorder.o(996);
            return str;
        }

        @k
        public final String getDOWNLOADED_RESOURCE_PATH() {
            MethodRecorder.i(997);
            String str = ThemeFilePath.DOWNLOADED_RESOURCE_PATH;
            MethodRecorder.o(997);
            return str;
        }

        @k
        public final String getDOWNLOADED_THEME_PATH() {
            MethodRecorder.i(998);
            String str = ThemeFilePath.DOWNLOADED_THEME_PATH;
            MethodRecorder.o(998);
            return str;
        }

        @k
        public final String getDOWNLOADED_WALLPAPER_PATH() {
            MethodRecorder.i(995);
            String str = ThemeFilePath.DOWNLOADED_WALLPAPER_PATH;
            MethodRecorder.o(995);
            return str;
        }

        @k
        public final ThemeFilePath getLOCKSCREEN() {
            MethodRecorder.i(1018);
            ThemeFilePath themeFilePath = ThemeFilePath.LOCKSCREEN;
            MethodRecorder.o(1018);
            return themeFilePath;
        }

        @k
        public final String getMETA_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1002);
            String str = ThemeFilePath.META_BOOT_AUDIO_PATH;
            MethodRecorder.o(1002);
            return str;
        }

        @k
        public final String getMETA_RESOURCE_PATH() {
            MethodRecorder.i(1000);
            String str = ThemeFilePath.META_RESOURCE_PATH;
            MethodRecorder.o(1000);
            return str;
        }

        @k
        public final String getMETA_THEME_PATH() {
            MethodRecorder.i(1001);
            String str = ThemeFilePath.META_THEME_PATH;
            MethodRecorder.o(1001);
            return str;
        }

        @k
        public final ThemeFilePath getMask() {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19103h0);
            ThemeFilePath themeFilePath = ThemeFilePath.Mask;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19103h0);
            return themeFilePath;
        }

        @k
        public final ThemeFilePath getNOTIFICATION() {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19091b0);
            ThemeFilePath themeFilePath = ThemeFilePath.NOTIFICATION;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19091b0);
            return themeFilePath;
        }

        @k
        public final HashMap<String, ThemeFilePath> getOtherAudio() {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19109k0);
            HashMap<String, ThemeFilePath> map = ThemeFilePath.otherAudio;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19109k0);
            return map;
        }

        @k
        public final HashMap<String, ThemeFilePath> getOthers() {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19107j0);
            HashMap<String, ThemeFilePath> map = ThemeFilePath.others;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19107j0);
            return map;
        }

        @k
        public final String getRIGHTS_BOOT_AUDIO_PATH() {
            MethodRecorder.i(1008);
            String str = ThemeFilePath.RIGHTS_BOOT_AUDIO_PATH;
            MethodRecorder.o(1008);
            return str;
        }

        @k
        public final String getRIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME() {
            MethodRecorder.i(1009);
            String str = ThemeFilePath.RIGHTS_BOOT_AUDIO_RELATIVE_PATH_NAME;
            MethodRecorder.o(1009);
            return str;
        }

        @k
        public final String getRIGHTS_RESOURCE_PATH() {
            MethodRecorder.i(1006);
            String str = ThemeFilePath.RIGHTS_RESOURCE_PATH;
            MethodRecorder.o(1006);
            return str;
        }

        @k
        public final String getRIGHTS_THEME_PATH() {
            MethodRecorder.i(1007);
            String str = ThemeFilePath.RIGHTS_THEME_PATH;
            MethodRecorder.o(1007);
            return str;
        }

        @k
        public final ThemeFilePath getRINGTONE() {
            MethodRecorder.i(1020);
            ThemeFilePath themeFilePath = ThemeFilePath.RINGTONE;
            MethodRecorder.o(1020);
            return themeFilePath;
        }

        @l
        public final ThemeFilePath getWALLPAPER() {
            MethodRecorder.i(1016);
            ThemeFilePath themeFilePath = ThemeFilePath.WALLPAPER;
            MethodRecorder.o(1016);
            return themeFilePath;
        }

        public final void refreshAll() {
            MethodRecorder.i(1043);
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
            f0.o(collectionValues, "<get-values>(...)");
            Iterator<T> it = collectionValues.iterator();
            while (it.hasNext()) {
                ((ThemeFilePath) it.next()).refresh();
            }
            Collection<ThemeFilePath> collectionValues2 = getOtherAudio().values();
            f0.o(collectionValues2, "<get-values>(...)");
            Iterator<T> it2 = collectionValues2.iterator();
            while (it2.hasNext()) {
                ((ThemeFilePath) it2.next()).refresh();
            }
            MethodRecorder.o(1043);
        }

        public final void setALARM(@k ThemeFilePath themeFilePath) {
            MethodRecorder.i(1025);
            f0.p(themeFilePath, "<set-?>");
            ThemeFilePath.ALARM = themeFilePath;
            MethodRecorder.o(1025);
        }

        public final void setBootAudio(@k ThemeFilePath themeFilePath) {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19101g0);
            f0.p(themeFilePath, "<set-?>");
            ThemeFilePath.BootAudio = themeFilePath;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19101g0);
        }

        public final void setLOCKSCREEN(@k ThemeFilePath themeFilePath) {
            MethodRecorder.i(1019);
            f0.p(themeFilePath, "<set-?>");
            ThemeFilePath.LOCKSCREEN = themeFilePath;
            MethodRecorder.o(1019);
        }

        public final void setMask(@k ThemeFilePath themeFilePath) {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19105i0);
            f0.p(themeFilePath, "<set-?>");
            ThemeFilePath.Mask = themeFilePath;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19105i0);
        }

        public final void setNOTIFICATION(@k ThemeFilePath themeFilePath) {
            MethodRecorder.i(androidx.media3.exoplayer.analytics.b.f19093c0);
            f0.p(themeFilePath, "<set-?>");
            ThemeFilePath.NOTIFICATION = themeFilePath;
            MethodRecorder.o(androidx.media3.exoplayer.analytics.b.f19093c0);
        }

        public final void setRINGTONE(@k ThemeFilePath themeFilePath) {
            MethodRecorder.i(1021);
            f0.p(themeFilePath, "<set-?>");
            ThemeFilePath.RINGTONE = themeFilePath;
            MethodRecorder.o(1021);
        }

        public final void setWALLPAPER(@l ThemeFilePath themeFilePath) {
            MethodRecorder.i(1017);
            ThemeFilePath.WALLPAPER = themeFilePath;
            MethodRecorder.o(1017);
        }

        private Companion() {
        }
    }

    static {
        Companion companion = new Companion(null);
        Companion = companion;
        String str = b.f40923d;
        DOWNLOADED_WALLPAPER_PATH = str + b.f40926g;
        DOWNLOADED_LOCKSCREEN_PATH = str + b.f40926g;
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
        String str2 = b.f40920a;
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

    public ThemeFilePath(@k String resourceCode, @k String downloadFolder, @k String metaFolder, @k String contentFolder, @k String rightsFolder, @k String buildInImageFolder, @k String asyncImportFolder, @k String downloadRelativeFolderName, @k String metaRelativeFolderName, @k String contentRelativeFolderName, @k String rightsRelativeFolderName, @k String buildInImageRelativeFolderName, @k List<String> dynamicSourceFolders) {
        f0.p(resourceCode, "resourceCode");
        f0.p(downloadFolder, "downloadFolder");
        f0.p(metaFolder, "metaFolder");
        f0.p(contentFolder, "contentFolder");
        f0.p(rightsFolder, "rightsFolder");
        f0.p(buildInImageFolder, "buildInImageFolder");
        f0.p(asyncImportFolder, "asyncImportFolder");
        f0.p(downloadRelativeFolderName, "downloadRelativeFolderName");
        f0.p(metaRelativeFolderName, "metaRelativeFolderName");
        f0.p(contentRelativeFolderName, "contentRelativeFolderName");
        f0.p(rightsRelativeFolderName, "rightsRelativeFolderName");
        f0.p(buildInImageRelativeFolderName, "buildInImageRelativeFolderName");
        f0.p(dynamicSourceFolders, "dynamicSourceFolders");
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
        Context contextB = b3.a.b();
        this.miuiPath = b.f40920a;
        this.cachePath = e.k(a1.a(contextB).getAbsolutePath());
        this.codePath = e.k(resourceCode);
    }

    private final List<String> refreshAlarmPaths() {
        MethodRecorder.i(1276);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f40920a;
        String str2 = str + b.f40927h;
        String str3 = b.f40922c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f40927h);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.kk));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.ik));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.jk));
        arrayList.add(c.ck);
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.bk);
        MethodRecorder.o(1276);
        return arrayList;
    }

    private final List<String> refreshBootAudioPaths() {
        MethodRecorder.i(1278);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f40920a;
        String str2 = str + b.f40927h;
        String str3 = b.f40922c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f40927h);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(ThemeResourceConstants.ar));
        arrayList.add("/system/media/audio/ringtones/");
        MethodRecorder.o(1278);
        return arrayList;
    }

    private final List<String> refreshLockscreenPaths() {
        MethodRecorder.i(1273);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f40920a;
        String str2 = str + b.f40926g;
        String str3 = b.f40922c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f40926g);
        companion.setSourceFolderByPriorityStorage(arrayList, str + b.f40924e, str3 + b.f40924e);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.hk));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.gk));
        arrayList.add(c.Tj);
        arrayList.add(c.Sj);
        MethodRecorder.o(1273);
        return arrayList;
    }

    private final List<String> refreshMaskPaths() {
        MethodRecorder.i(androidx.media3.exoplayer.trackselection.a.E);
        ArrayList arrayList = new ArrayList();
        arrayList.add(ThemeResourceConstants.Uq);
        arrayList.add(ThemeResourceConstants.dr);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(ThemeResourceConstants.Zq));
        Companion.setSourceFolderByPriorityStorage(arrayList, b.f40920a + "theme/.data/meta/theme/", b.f40922c + "theme/.data/meta/theme/");
        MethodRecorder.o(androidx.media3.exoplayer.trackselection.a.E);
        return arrayList;
    }

    private final List<String> refreshNotificationPaths() {
        MethodRecorder.i(1275);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f40920a;
        String str2 = str + b.f40927h;
        String str3 = b.f40922c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f40927h);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.jk));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.ik));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.kk));
        arrayList.add(c.bk);
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.ck);
        MethodRecorder.o(1275);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> refreshOtherAudioPaths() {
        MethodRecorder.i(1277);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f40920a;
        String str2 = str + b.f40927h;
        String str3 = b.f40922c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f40927h);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.ik));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.jk));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.kk));
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.bk);
        arrayList.add(c.ck);
        MethodRecorder.o(1277);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> refreshOtherPaths() {
        MethodRecorder.i(h.f104494d);
        ArrayList arrayList = new ArrayList();
        String strK = e.k(this.resourceCode);
        arrayList.add(ThemeResourceConstants.Tq + strK);
        arrayList.add(ThemeResourceConstants.cr + strK);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(ThemeResourceConstants.Yq + strK));
        Companion.setSourceFolderByPriorityStorage(arrayList, b.f40920a + "theme/.data/meta/" + strK, b.f40922c + "theme/.data/meta/" + strK);
        MethodRecorder.o(h.f104494d);
        return arrayList;
    }

    private final List<String> refreshRingtonePaths() {
        MethodRecorder.i(1274);
        ArrayList arrayList = new ArrayList();
        Companion companion = Companion;
        String str = b.f40920a;
        String str2 = str + b.f40927h;
        String str3 = b.f40922c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f40927h);
        companion.setSourceFolderByPriorityStorage(arrayList, str + "ringtone/", str3 + "ringtone/");
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.ik));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.jk));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.kk));
        arrayList.add("/system/media/audio/ringtones/");
        arrayList.add(c.bk);
        arrayList.add(c.ck);
        MethodRecorder.o(1274);
        return arrayList;
    }

    private final List<String> refreshWallpaperPaths() {
        MethodRecorder.i(1272);
        ArrayList arrayList = new ArrayList();
        if (com.android.thememanager.basemodule.utils.device.g.h()) {
            arrayList.add(c.mk);
        }
        Companion companion = Companion;
        String str = b.f40920a;
        String str2 = str + b.f40926g;
        String str3 = b.f40922c;
        companion.setSourceFolderByPriorityStorage(arrayList, str2, str3 + b.f40926g);
        companion.setSourceFolderByPriorityStorage(arrayList, str + b.f40924e, str3 + b.f40924e);
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.hk));
        arrayList.add(com.android.thememanager.basemodule.utils.device.b.p(c.gk));
        arrayList.add(c.Tj);
        arrayList.add(c.Sj);
        arrayList.add(c.Uj);
        if (z2.e.f175987b.d().getShowThemeWallpaper()) {
            arrayList.add(str + "theme/.data/content/wallpaper/");
            arrayList.add(str + "theme/.data/content/lockscreen/");
        }
        MethodRecorder.o(1272);
        return arrayList;
    }

    @k
    public final String getAsyncImportFolder() {
        MethodRecorder.i(1252);
        String str = this.asyncImportFolder;
        MethodRecorder.o(1252);
        return str;
    }

    @k
    public final String getBaseDataCacheFolder() {
        MethodRecorder.i(1262);
        String str = this.cachePath + this.codePath;
        MethodRecorder.o(1262);
        return str;
    }

    @k
    public final String getBaseDataFolder() {
        MethodRecorder.i(1260);
        String str = this.miuiPath + this.codePath + c.pk;
        MethodRecorder.o(1260);
        return str;
    }

    @k
    public final String getBaseImageCacheFolder() {
        MethodRecorder.i(1263);
        String str = this.miuiPath + c.nk + this.codePath;
        MethodRecorder.o(1263);
        return str;
    }

    @k
    public final String getBuildInImageFolder() {
        MethodRecorder.i(1251);
        String str = this.buildInImageFolder;
        MethodRecorder.o(1251);
        return str;
    }

    @k
    public final String getBuildInImageRelativeFolderName() {
        MethodRecorder.i(1257);
        String str = this.buildInImageRelativeFolderName;
        MethodRecorder.o(1257);
        return str;
    }

    @k
    public final String getContentFolder() {
        MethodRecorder.i(1249);
        String str = this.contentFolder;
        MethodRecorder.o(1249);
        return str;
    }

    @k
    public final String getContentRelativeFolderName() {
        MethodRecorder.i(1255);
        String str = this.contentRelativeFolderName;
        MethodRecorder.o(1255);
        return str;
    }

    @k
    public final String getDetailCacheFolder() {
        MethodRecorder.i(1265);
        String str = getBaseDataCacheFolder() + c.wk;
        MethodRecorder.o(1265);
        return str;
    }

    @k
    public final String getDownloadFolder() {
        MethodRecorder.i(1247);
        String str = this.downloadFolder;
        MethodRecorder.o(1247);
        return str;
    }

    @k
    public final String getDownloadRelativeFolderName() {
        MethodRecorder.i(1253);
        String str = this.downloadRelativeFolderName;
        MethodRecorder.o(1253);
        return str;
    }

    @k
    public final String getListCacheFolder() {
        MethodRecorder.i(1264);
        String str = getBaseDataCacheFolder() + c.vk;
        MethodRecorder.o(1264);
        return str;
    }

    @k
    public final String getMetaFolder() {
        MethodRecorder.i(1248);
        String str = this.metaFolder;
        MethodRecorder.o(1248);
        return str;
    }

    @k
    public final String getMetaRelativeFolderName() {
        MethodRecorder.i(1254);
        String str = this.metaRelativeFolderName;
        MethodRecorder.o(1254);
        return str;
    }

    @k
    public final String getPageCacheFolder() {
        MethodRecorder.i(1266);
        String str = getBaseDataCacheFolder() + c.xk;
        MethodRecorder.o(1266);
        return str;
    }

    @k
    public final String getPreviewCacheFolder() {
        MethodRecorder.i(1270);
        String str = getBaseImageCacheFolder() + "preview/";
        MethodRecorder.o(1270);
        return str;
    }

    @k
    public final String getRecommendImageCacheFolder() {
        MethodRecorder.i(1271);
        String str = getBaseImageCacheFolder() + c.Ck;
        MethodRecorder.o(1271);
        return str;
    }

    @k
    public final File getResourceBaseFolder() {
        MethodRecorder.i(1261);
        File file = new File(this.miuiPath + this.codePath);
        MethodRecorder.o(1261);
        return file;
    }

    @k
    public final String getResourceCode() {
        MethodRecorder.i(1246);
        String str = this.resourceCode;
        MethodRecorder.o(1246);
        return str;
    }

    @k
    public final String getRightsFolder() {
        MethodRecorder.i(1250);
        String str = this.rightsFolder;
        MethodRecorder.o(1250);
        return str;
    }

    @k
    public final String getRightsRelativeFolderName() {
        MethodRecorder.i(1256);
        String str = this.rightsRelativeFolderName;
        MethodRecorder.o(1256);
        return str;
    }

    @k
    public final String getSearchHintCacheFolder() {
        MethodRecorder.i(1268);
        String str = getBaseDataCacheFolder() + c.zk;
        MethodRecorder.o(1268);
        return str;
    }

    @k
    public final List<String> getSourceFolders() {
        MethodRecorder.i(1258);
        List<String> listY5 = kotlin.collections.f0.Y5(this.dynamicSourceFolders);
        MethodRecorder.o(1258);
        return listY5;
    }

    @k
    public final String getThumbnailCacheFolder() {
        MethodRecorder.i(1269);
        String str = getBaseImageCacheFolder() + c.Ak;
        MethodRecorder.o(1269);
        return str;
    }

    @k
    public final String getVersionCacheFolder() {
        MethodRecorder.i(1267);
        String str = getBaseDataCacheFolder() + c.yk;
        MethodRecorder.o(1267);
        return str;
    }

    public final void refresh() {
        List<String> listRefreshOtherAudioPaths;
        MethodRecorder.i(1259);
        if (f0.g(this.resourceCode, "wallpaper")) {
            listRefreshOtherAudioPaths = refreshWallpaperPaths();
        } else if (f0.g(this.resourceCode, "lockscreen")) {
            listRefreshOtherAudioPaths = refreshLockscreenPaths();
        } else if (f0.g(this.resourceCode, "ringtone")) {
            listRefreshOtherAudioPaths = refreshRingtonePaths();
        } else if (f0.g(this.resourceCode, f.f40015m3)) {
            listRefreshOtherAudioPaths = refreshNotificationPaths();
        } else if (f0.g(this.resourceCode, w.K0)) {
            listRefreshOtherAudioPaths = refreshAlarmPaths();
        } else if (f0.g(this.resourceCode, "bootaudio")) {
            listRefreshOtherAudioPaths = refreshBootAudioPaths();
        } else if (f0.g(this.resourceCode, "theme")) {
            listRefreshOtherAudioPaths = refreshMaskPaths();
        } else {
            listRefreshOtherAudioPaths = a.d(this.resourceCode) ? refreshOtherAudioPaths() : refreshOtherPaths();
        }
        this.dynamicSourceFolders = listRefreshOtherAudioPaths;
        MethodRecorder.o(1259);
    }
}
