package com.honeyspace.common;

import android.os.SemSystemProperties;
import android.text.TextUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.feature.SemCscFeature;
import com.samsung.android.feature.SemFloatingFeature;
import com.samsung.android.lib.episode.EternalContract;
import com.sec.android.app.launcher.plugins.CscFeatureTagWrapper;
import com.sec.android.app.launcher.plugins.FloatingFeatureWrapper;
import com.sec.android.app.launcher.plugins.RuneUtils;
import com.sec.android.app.launcher.plugins.SystemPropertiesWrapper;
import dn.n;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class Rune {
    private static final boolean APPS_SUPPORT_DISCOVER_TAB;
    private static final String APP_TRANSITION_ANIMATION_TYPE;
    private static final boolean CSC_FEATURE_COMMON_DISABLE_GOOGLE;
    private static final String CSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST;
    public static final Companion Companion = new Companion(null);
    public static final String DISCOVER_PACKAGE_NAME = "com.google.android.googlequicksearchbox";
    public static final boolean DYNAMIC_OVERLAY_WINDOW_SIZE = true;
    private static final boolean ENABLE_ADD_TO_HOME_APPS;
    private static final boolean HARD_KEY_MODEL;
    private static final boolean HOME_SUPPORT_FLOATING_TASKBAR = false;
    private static final boolean HOME_SUPPORT_TASKBAR;
    private static final boolean LOW_END_OPTIMIZATION;
    private static final boolean MODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME;
    private static final int OneUI_6_1;
    private static final boolean RECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR;
    private static final String SMART_MANAGER_FEATURE;
    private static final boolean SUPPORT_APP_LOCK;
    private static final boolean SUPPORT_BIXBY;
    private static final boolean SUPPORT_CAPTURED_BLUR;
    private static final boolean SUPPORT_CHINA_MODEL;
    private static final boolean SUPPORT_DESKTOP_MODE;
    private static final boolean SUPPORT_EASY_MODE_WIDGET;
    private static final boolean SUPPORT_EXTRA_DISPLAY;
    private static final boolean SUPPORT_FLIP_TYPE;
    private static final boolean SUPPORT_FOLDABLE_COVER_HOME;
    private static final boolean SUPPORT_FOLDER_ICON_CACHE;
    private static final boolean SUPPORT_FOLDER_LOCK;
    private static final boolean SUPPORT_GOOGLE_DISCOVER;
    private static final boolean SUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR;
    public static final boolean SUPPORT_HOME_UP = true;
    private static final boolean SUPPORT_LARGE_EXTRA_DISPLAY;
    private static final boolean SUPPORT_LARGE_SUBDISPLAY;
    private static final boolean SUPPORT_LAUNCHERFACADE;
    private static final boolean SUPPORT_LAUNCHER_MINUS_ONE_PAGE;
    public static final boolean SUPPORT_MAINTAINING_APPS_SCREEN_POT = false;
    private static final boolean SUPPORT_MINIMIZED_SIP;
    private static final boolean SUPPORT_PARTIAL_BLUR;
    private static final boolean SUPPORT_REALTIME_BLUR;
    private static final boolean SUPPORT_SEARCLE;
    private static final boolean SUPPORT_SIMPLIFIED_GESTURE;
    private static final boolean SUPPORT_STACKED_WIDGET_AUTO_ROTATION;
    private static final boolean SUPPORT_TABLET_TYPE;
    private static final boolean SUPPORT_THREE_SPLIT_MODE;
    private static final boolean WIDGET_IMAGE_CACHE;
    private static final String buildFlavor;
    private static final SemCscFeature cscFeature;
    private static final SemFloatingFeature floatingFeature;
    private static final String salesCode;
    private static final int sepVersion;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final boolean getAPPS_SUPPORT_DISCOVER_TAB() {
            return Rune.APPS_SUPPORT_DISCOVER_TAB;
        }

        public final String getAPP_TRANSITION_ANIMATION_TYPE() {
            return Rune.APP_TRANSITION_ANIMATION_TYPE;
        }

        public final boolean getCSC_FEATURE_COMMON_DISABLE_GOOGLE() {
            return Rune.CSC_FEATURE_COMMON_DISABLE_GOOGLE;
        }

        public final String getCSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST() {
            return Rune.CSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST;
        }

        public final boolean getENABLE_ADD_TO_HOME_APPS() {
            return Rune.ENABLE_ADD_TO_HOME_APPS;
        }

        public final boolean getHARD_KEY_MODEL() {
            return Rune.HARD_KEY_MODEL;
        }

        public final boolean getHOME_SUPPORT_FLOATING_TASKBAR() {
            return Rune.HOME_SUPPORT_FLOATING_TASKBAR;
        }

        public final boolean getHOME_SUPPORT_TASKBAR() {
            return Rune.HOME_SUPPORT_TASKBAR;
        }

        public final boolean getLOW_END_OPTIMIZATION() {
            return Rune.LOW_END_OPTIMIZATION;
        }

        public final boolean getMODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME() {
            return Rune.MODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME;
        }

        public final boolean getRECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR() {
            return Rune.RECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR;
        }

        public final boolean getSUPPORT_APP_LOCK() {
            return Rune.SUPPORT_APP_LOCK;
        }

        public final boolean getSUPPORT_BIXBY() {
            return Rune.SUPPORT_BIXBY;
        }

        public final boolean getSUPPORT_CAPTURED_BLUR() {
            return Rune.SUPPORT_CAPTURED_BLUR;
        }

        public final boolean getSUPPORT_CHINA_MODEL() {
            return Rune.SUPPORT_CHINA_MODEL;
        }

        public final boolean getSUPPORT_DESKTOP_MODE() {
            return Rune.SUPPORT_DESKTOP_MODE;
        }

        public final boolean getSUPPORT_EASY_MODE_WIDGET() {
            return Rune.SUPPORT_EASY_MODE_WIDGET;
        }

        public final boolean getSUPPORT_EXTRA_DISPLAY() {
            return Rune.SUPPORT_EXTRA_DISPLAY;
        }

        public final boolean getSUPPORT_FLIP_TYPE() {
            return Rune.SUPPORT_FLIP_TYPE;
        }

        public final boolean getSUPPORT_FOLDABLE_COVER_HOME() {
            return Rune.SUPPORT_FOLDABLE_COVER_HOME;
        }

        public final boolean getSUPPORT_FOLDER_ICON_CACHE() {
            return Rune.SUPPORT_FOLDER_ICON_CACHE;
        }

        public final boolean getSUPPORT_FOLDER_LOCK() {
            return Rune.SUPPORT_FOLDER_LOCK;
        }

        public final boolean getSUPPORT_GOOGLE_DISCOVER() {
            return Rune.SUPPORT_GOOGLE_DISCOVER;
        }

        public final boolean getSUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR() {
            return Rune.SUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR;
        }

        public final boolean getSUPPORT_LARGE_EXTRA_DISPLAY() {
            return Rune.SUPPORT_LARGE_EXTRA_DISPLAY;
        }

        public final boolean getSUPPORT_LARGE_SUBDISPLAY() {
            return Rune.SUPPORT_LARGE_SUBDISPLAY;
        }

        public final boolean getSUPPORT_LAUNCHERFACADE() {
            return Rune.SUPPORT_LAUNCHERFACADE;
        }

        public final boolean getSUPPORT_LAUNCHER_MINUS_ONE_PAGE() {
            return Rune.SUPPORT_LAUNCHER_MINUS_ONE_PAGE;
        }

        public final boolean getSUPPORT_MINIMIZED_SIP() {
            return Rune.SUPPORT_MINIMIZED_SIP;
        }

        public final boolean getSUPPORT_PARTIAL_BLUR() {
            return Rune.SUPPORT_PARTIAL_BLUR;
        }

        public final boolean getSUPPORT_REALTIME_BLUR() {
            return Rune.SUPPORT_REALTIME_BLUR;
        }

        public final boolean getSUPPORT_SEARCLE() {
            return Rune.SUPPORT_SEARCLE;
        }

        public final boolean getSUPPORT_SIMPLIFIED_GESTURE() {
            return Rune.SUPPORT_SIMPLIFIED_GESTURE;
        }

        public final boolean getSUPPORT_STACKED_WIDGET_AUTO_ROTATION() {
            return Rune.SUPPORT_STACKED_WIDGET_AUTO_ROTATION;
        }

        public final boolean getSUPPORT_TABLET_TYPE() {
            return Rune.SUPPORT_TABLET_TYPE;
        }

        public final boolean getSUPPORT_THREE_SPLIT_MODE() {
            return Rune.SUPPORT_THREE_SPLIT_MODE;
        }

        public final boolean getWIDGET_IMAGE_CACHE() {
            return Rune.WIDGET_IMAGE_CACHE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:101:0x029f  */
    /* JADX WARN: Code duplicated, block: B:108:0x02be  */
    /* JADX WARN: Code duplicated, block: B:13:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:28:0x0123  */
    static {
        boolean z2;
        boolean z3;
        boolean z9;
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        floatingFeature = semFloatingFeature;
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        cscFeature = semCscFeature;
        String str = SemSystemProperties.get("ro.build.flavor");
        k.l(str, "get(\"ro.build.flavor\")");
        buildFlavor = str;
        boolean z10 = false;
        int i6 = SemSystemProperties.getInt("ro.build.version.sep", 0);
        sepVersion = i6;
        OneUI_6_1 = 150100;
        String string = semCscFeature.getString("CscFeature_Common_ConfigYuva", "");
        k.l(string, "cscFeature.getString(\"Cs…e_Common_ConfigYuva\", \"\")");
        APPS_SUPPORT_DISCOVER_TAB = n.h0(string, "discover", false);
        SUPPORT_FLIP_TYPE = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FLIP");
        SUPPORT_FOLDABLE_COVER_HOME = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FOLD");
        String str2 = SemSystemProperties.get("ro.build.characteristics");
        k.l(str2, "get(\"ro.build.characteristics\")");
        SUPPORT_TABLET_TYPE = n.h0(str2, EternalContract.DEVICE_TYPE_TABLET, false);
        SUPPORT_DESKTOP_MODE = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_COMMON_SUPPORT_KNOX_DESKTOP");
        boolean z11 = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG");
        SUPPORT_REALTIME_BLUR = z11;
        SUPPORT_CAPTURED_BLUR = !z11 && semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_CAPTURED_BLUR");
        SUPPORT_PARTIAL_BLUR = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_PARTIAL_BLUR");
        SUPPORT_LAUNCHERFACADE = semCscFeature.getBoolean(CscFeatureTagWrapper.TAG_CSCFEATURE_COMMON_SUPPORTFACADELAUNCHER);
        SUPPORT_LAUNCHER_MINUS_ONE_PAGE = semCscFeature.getBoolean(CscFeatureTagWrapper.TAG_CSCFEATURE_LAUNCHER_SUPPORTZEROPAGE);
        boolean zK0 = n.k0("China", SemSystemProperties.getCountryCode(), true);
        SUPPORT_CHINA_MODEL = zK0;
        APP_TRANSITION_ANIMATION_TYPE = semFloatingFeature.getString("SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ANIMATION_TYPE", "LowEnd");
        String string2 = semCscFeature.getString("CscFeature_SmartManager_ConfigSubFeatures");
        SMART_MANAGER_FEATURE = string2;
        if (TextUtils.isEmpty(string2)) {
            z2 = false;
        } else {
            k.l(string2, "SMART_MANAGER_FEATURE");
            if (n.h0(string2, "applock", false)) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        SUPPORT_APP_LOCK = z2;
        SUPPORT_FOLDER_LOCK = z2 && zK0;
        SUPPORT_THREE_SPLIT_MODE = semFloatingFeature.getInt("SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_FRAME_SPLIT_COUNT") % 10 == 3;
        SUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DC_MOTOR_HAPTIC_FEEDBACK");
        CSC_FEATURE_COMMON_DISABLE_GOOGLE = semCscFeature.getBoolean(CscFeatureTagWrapper.TAG_CSCFEATURE_COMMON_DISABLEGOOGLE, false);
        SUPPORT_MINIMIZED_SIP = semCscFeature.getBoolean("CscFeature_Common_SupportMinimizedSip");
        if (semCscFeature.getBoolean(CscFeatureTagWrapper.TAG_CSCFEATURE_GMS_DISABLEGOOGLEDISCOVER)) {
            z3 = false;
        } else {
            String string3 = semFloatingFeature.getString("SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ZERO_PAGE_PACKAGE_NAMES", "");
            k.l(string3, "floatingFeature.getStrin…     \"\"\n                )");
            if (n.h0(string3, "com.google.android.googlequicksearchbox", false)) {
                z3 = true;
            } else {
                z3 = false;
            }
        }
        SUPPORT_GOOGLE_DISCOVER = z3;
        HOME_SUPPORT_TASKBAR = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_LAUNCHER_SUPPORT_TASKBAR");
        String string4 = semCscFeature.getString("CscFeature_SystemUI_ConfigRecentDefaultLockList");
        k.l(string4, "cscFeature.getString(\n  …efaultLockList\"\n        )");
        CSC_FEATURE_SYSTEMUI_CONFIG_RECENT_DEFAULT_LOCK_LIST = string4;
        String string5 = semFloatingFeature.getString("SEC_FLOATING_FEATURE_LOCKSCREEN_CONFIG_SUBDISPLAY_POLICY", "");
        k.l(string5, "floatingFeature.getStrin…\n            \"\"\n        )");
        SUPPORT_LARGE_SUBDISPLAY = n.h0(string5, "LARGESCREEN", false);
        SUPPORT_EASY_MODE_WIDGET = n.h0(str, "a10eve", false) || n.h0(str, "a10eu", false) || n.h0(str, "a32xkdi", false) || n.h0(str, "a22exdcm", false) || n.h0(str, "a23exdcm", false) || n.h0(str, "a233ex", false) || n.h0(str, "a23exkdi", false) || n.h0(str, "a23exrkt", false);
        String salesCode2 = SystemPropertiesWrapper.getSalesCode();
        salesCode = salesCode2;
        ENABLE_ADD_TO_HOME_APPS = (n.h0(str, "a35xtfn", false) || n.h0(str, "a25xtfn", false) || n.h0(str, "a15xtfn", false) || n.h0(str, "a23xqtfn", false) || n.h0(str, "a54xtfn", false) || n.h0(str, "a23xqtfnssu", false) || n.h0(str, "a14xmtfn", false) || n.h0(str, "a53xtfn", false)) && (k.d(salesCode2, "TFN") || k.d(salesCode2, "TFA") || k.d(salesCode2, "TFV") || k.d(salesCode2, "TFO") || k.d(salesCode2, "TFC"));
        SUPPORT_FOLDER_ICON_CACHE = true;
        RECENTS_APP_TRANSITION_WITH_CAPTURED_BLUR = !RuneUtils.isLowEndDevice();
        WIDGET_IMAGE_CACHE = i6 >= 150100;
        SUPPORT_STACKED_WIDGET_AUTO_ROTATION = semFloatingFeature.getBoolean("SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_STACK_WIDGET_AUTO_ROTATION");
        String string6 = semFloatingFeature.getString("SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NAVIGATION_BAR_THEME");
        k.l(string6, "floatingFeature\n        …IG_NAVIGATION_BAR_THEME\")");
        HARD_KEY_MODEL = n.h0(string6, "SupportHardKeyNavigationBar", false);
        MODEL_SUPPORT_GALAXY_STORE_ADD_SHORTCUT_TO_HOME = k.d("INS", salesCode2) || k.d("INU", salesCode2);
        LOW_END_OPTIMIZATION = RuneUtils.isLowEndDevice();
        boolean z12 = "bsxasm1".equals(SemSystemProperties.get("ro.com.google.cdb.spa1")) || k.d(ParserConstants.VALUE_TRUE, SemSystemProperties.get("ro.bbt.support.circle2search"));
        SUPPORT_SEARCLE = z12;
        SUPPORT_BIXBY = FloatingFeatureWrapper.getBoolean("SEC_FLOATING_FEATURE_COMMON_SUPPORT_BIXBY");
        boolean z13 = SemFloatingFeature.getInstance().getBoolean("SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_LARGE_COVER_SCREEN");
        SUPPORT_LARGE_EXTRA_DISPLAY = z13;
        if (z13) {
            z9 = true;
        } else {
            String string7 = SemFloatingFeature.getInstance().getString("SEC_FLOATING_FEATURE_LOCKSCREEN_CONFIG_SUBDISPLAY_POLICY");
            k.l(string7, "getInstance().getString(…LAY_POLICY\"\n            )");
            if (n.h0(string7, "WATCHFACE", false)) {
                z9 = true;
            } else {
                z9 = false;
            }
        }
        SUPPORT_EXTRA_DISPLAY = z9;
        if (SemSystemProperties.getInt("ro.product.first_api_level", 0) == 34) {
            String string8 = semFloatingFeature.getString("SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NAVIGATION_BAR_THEME");
            k.l(string8, "floatingFeature\n        …IG_NAVIGATION_BAR_THEME\")");
            if (!n.h0(string8, "SupportLegacyGestureOptions", false) || z12) {
                if (i6 >= 150100 && (SemSystemProperties.getInt("ro.product.first_api_level", 0) >= 34 || z12)) {
                    z10 = true;
                }
            }
        } else if (i6 >= 150100) {
            z10 = true;
        }
        SUPPORT_SIMPLIFIED_GESTURE = z10;
    }
}
