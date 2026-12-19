package com.android.systemui.shared.system;

import android.content.Context;
import android.content.res.Resources;
import android.os.SystemProperties;
import android.view.ViewConfiguration;
import com.android.internal.policy.ScreenDecorationsUtils;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.StringJoiner;

/* JADX INFO: loaded from: classes.dex */
public class QuickStepContract {
    public static final boolean ALLOW_BACK_GESTURE_IN_SHADE = SystemProperties.getBoolean("persist.wm.debug.shade_allow_back_gesture", true);
    public static final String KEY_EXTRA_SUPPORTS_WINDOW_CORNERS = "extra_supports_window_corners";
    public static final String KEY_EXTRA_SYSUI_PROXY = "extra_sysui_proxy";
    public static final String KEY_EXTRA_UNFOLD_ANIMATION_FORWARDER = "extra_unfold_animation";
    public static final String KEY_EXTRA_UNLOCK_ANIMATION_CONTROLLER = "unlock_animation";
    public static final String KEY_EXTRA_WINDOW_CORNER_RADIUS = "extra_window_corner_radius";
    public static final String LAUNCHER_ACTIVITY_CLASS_NAME = "com.google.android.apps.nexuslauncher.NexusLauncherActivity";
    public static final String NAV_BAR_MODE_3BUTTON_OVERLAY = "com.android.internal.systemui.navbar.threebutton";
    public static final String NAV_BAR_MODE_GESTURAL_OVERLAY = "com.android.internal.systemui.navbar.gestural";
    public static final int NAV_BAR_MODE_SAMSUNG_GESTURAL = 3;
    public static final float QUICKSTEP_TOUCH_SLOP_RATIO = 3.0f;
    public static boolean SYSUI_FORCE_SET_BACK_GESTURE_BY_SPLUGIN = false;
    public static final long SYSUI_STATE_A11Y_BUTTON_CLICKABLE = 16;
    public static final long SYSUI_STATE_A11Y_BUTTON_LONG_CLICKABLE = 32;
    public static final long SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY = 131072;
    public static final long SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED = 8192;
    public static final long SYSUI_STATE_AWAKE = 268435456;
    public static final long SYSUI_STATE_BACK_DISABLED = 4194304;
    public static final long SYSUI_STATE_BOUNCER_SHOWING = 8;
    public static final long SYSUI_STATE_BUBBLES_EXPANDED = 16384;
    public static final long SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED = 8388608;
    public static final long SYSUI_STATE_DEVICE_DOZING = 2097152;
    public static final long SYSUI_STATE_DEVICE_DREAMING = 134217728;
    public static final long SYSUI_STATE_DIALOG_SHOWING = 32768;
    public static final long SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE = 67108864;
    public static final long SYSUI_STATE_GAME_TOOLS_SHOWING = 4294967296L;
    public static final long SYSUI_STATE_HOME_DISABLED = 256;
    public static final long SYSUI_STATE_IME_SHOWING = 262144;
    public static final long SYSUI_STATE_IME_SWITCHER_SHOWING = 1048576;
    public static final long SYSUI_STATE_IMMERSIVE_MODE = 16777216;
    public static final long SYSUI_STATE_KNOX_HARD_KEY_INTENT = 68719476736L;
    public static final long SYSUI_STATE_MAGNIFICATION_OVERLAP = 524288;
    public static final long SYSUI_STATE_NAV_BAR_HIDDEN = 2;
    public static final long SYSUI_STATE_NAV_BAR_VIS_GONE = 34359738368L;
    public static final long SYSUI_STATE_NOTIFICATION_PANEL_EXPANDED = 4;
    public static final long SYSUI_STATE_NOTIFICATION_PANEL_VISIBLE = 1073741824;
    public static final long SYSUI_STATE_ONE_HANDED_ACTIVE = 65536;
    public static final long SYSUI_STATE_OVERVIEW_DISABLED = 128;
    public static final long SYSUI_STATE_QUICK_SETTINGS_EXPANDED = 2048;
    public static final long SYSUI_STATE_REQUESTED_HOME_KEY = 17179869184L;
    public static final long SYSUI_STATE_REQUESTED_RECENT_KEY = 8589934592L;
    public static final long SYSUI_STATE_SCREEN_PINNING = 1;
    public static final long SYSUI_STATE_SEARCH_DISABLED = 1024;
    public static final long SYSUI_STATE_STATUS_BAR_KEYGUARD_GOING_AWAY = 2147483648L;
    public static final long SYSUI_STATE_STATUS_BAR_KEYGUARD_SHOWING = 64;
    public static final long SYSUI_STATE_STATUS_BAR_KEYGUARD_SHOWING_OCCLUDED = 512;
    public static final long SYSUI_STATE_TRACING_ENABLED = 4096;
    public static final long SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING = 33554432;
    public static final long SYSUI_STATE_WAKEFULNESS_MASK = 805306368;
    public static final long SYSUI_STATE_WAKEFULNESS_TRANSITION = 536870912;
    public static final long WAKEFULNESS_ASLEEP = 0;
    public static final long WAKEFULNESS_AWAKE = 268435456;
    public static final long WAKEFULNESS_GOING_TO_SLEEP = 536870912;
    public static final long WAKEFULNESS_WAKING = 805306368;

    @Retention(RetentionPolicy.SOURCE)
    public @interface SystemUiStateFlags {
    }

    public static final float getQuickStepTouchSlopPx(Context context) {
        return ViewConfiguration.get(context).getScaledTouchSlop() * 3.0f;
    }

    public static String getSystemUiStateString(long j10) {
        StringJoiner stringJoiner = new StringJoiner("|");
        if ((1 & j10) != 0) {
            stringJoiner.add("screen_pinned");
        }
        if ((128 & j10) != 0) {
            stringJoiner.add("overview_disabled");
        }
        if ((256 & j10) != 0) {
            stringJoiner.add("home_disabled");
        }
        if ((SYSUI_STATE_SEARCH_DISABLED & j10) != 0) {
            stringJoiner.add("search_disabled");
        }
        if ((2 & j10) != 0) {
            stringJoiner.add("navbar_hidden");
        }
        if ((4 & j10) != 0) {
            stringJoiner.add("notif_expanded");
        }
        if ((SYSUI_STATE_QUICK_SETTINGS_EXPANDED & j10) != 0) {
            stringJoiner.add("qs_visible");
        }
        if ((64 & j10) != 0) {
            stringJoiner.add("keygrd_visible");
        }
        if ((512 & j10) != 0) {
            stringJoiner.add("keygrd_occluded");
        }
        if ((8 & j10) != 0) {
            stringJoiner.add("bouncer_visible");
        }
        if ((SYSUI_STATE_DIALOG_SHOWING & j10) != 0) {
            stringJoiner.add("dialog_showing");
        }
        if ((16 & j10) != 0) {
            stringJoiner.add("a11y_click");
        }
        if ((32 & j10) != 0) {
            stringJoiner.add("a11y_long_click");
        }
        if ((4096 & j10) != 0) {
            stringJoiner.add("tracing");
        }
        if ((SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED & j10) != 0) {
            stringJoiner.add("asst_gesture_constrain");
        }
        if ((SYSUI_STATE_BUBBLES_EXPANDED & j10) != 0) {
            stringJoiner.add("bubbles_expanded");
        }
        if ((SYSUI_STATE_ONE_HANDED_ACTIVE & j10) != 0) {
            stringJoiner.add("one_handed_active");
        }
        if ((SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY & j10) != 0) {
            stringJoiner.add("allow_gesture");
        }
        if ((SYSUI_STATE_IME_SHOWING & j10) != 0) {
            stringJoiner.add("ime_visible");
        }
        if ((SYSUI_STATE_MAGNIFICATION_OVERLAP & j10) != 0) {
            stringJoiner.add("magnification_overlap");
        }
        if ((SYSUI_STATE_IME_SWITCHER_SHOWING & j10) != 0) {
            stringJoiner.add("ime_switcher_showing");
        }
        if ((SYSUI_STATE_DEVICE_DOZING & j10) != 0) {
            stringJoiner.add("device_dozing");
        }
        if ((SYSUI_STATE_BACK_DISABLED & j10) != 0) {
            stringJoiner.add("back_disabled");
        }
        if ((SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED & j10) != 0) {
            stringJoiner.add("bubbles_mange_menu_expanded");
        }
        if ((SYSUI_STATE_IMMERSIVE_MODE & j10) != 0) {
            stringJoiner.add("immersive_mode");
        }
        if ((SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING & j10) != 0) {
            stringJoiner.add("vis_win_showing");
        }
        if ((SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE & j10) != 0) {
            stringJoiner.add("freeform_active_in_desktop_mode");
        }
        if ((SYSUI_STATE_DEVICE_DREAMING & j10) != 0) {
            stringJoiner.add("device_dreaming");
        }
        if ((536870912 & j10) != 0) {
            stringJoiner.add("wakefulness_transition");
        }
        if ((268435456 & j10) != 0) {
            stringJoiner.add("awake");
        }
        if ((SYSUI_STATE_NOTIFICATION_PANEL_VISIBLE & j10) != 0) {
            stringJoiner.add("notif_visible");
        }
        if ((SYSUI_STATE_STATUS_BAR_KEYGUARD_GOING_AWAY & j10) != 0) {
            stringJoiner.add("keygrd_going_away");
        }
        if ((SYSUI_STATE_GAME_TOOLS_SHOWING & j10) != 0) {
            stringJoiner.add("game_tools_showing");
        }
        if ((SYSUI_STATE_REQUESTED_RECENT_KEY & j10) != 0) {
            stringJoiner.add("requested_recent_key");
        }
        if ((SYSUI_STATE_REQUESTED_HOME_KEY & j10) != 0) {
            stringJoiner.add("requested_home_key");
        }
        if ((SYSUI_STATE_NAV_BAR_VIS_GONE & j10) != 0) {
            stringJoiner.add("navbar_gone");
        }
        if ((j10 & SYSUI_STATE_KNOX_HARD_KEY_INTENT) != 0) {
            stringJoiner.add("knox_hard_key_intent");
        }
        return stringJoiner.toString();
    }

    public static float getWindowCornerRadius(Context context) {
        return ScreenDecorationsUtils.getWindowCornerRadius(context);
    }

    public static boolean isAssistantGestureDisabled(long j10) {
        if ((SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY & j10) != 0) {
            j10 &= -3;
        }
        if ((3083 & j10) != 0) {
            return true;
        }
        return (4 & j10) != 0 && (j10 & 64) == 0;
    }

    public static boolean isBackGestureDisabled(long j10) {
        if ((8 & j10) != 0 || (SYSUI_STATE_DIALOG_SHOWING & j10) != 0 || (SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING & j10) != 0) {
            return false;
        }
        if ((SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY & j10) != 0 || SYSUI_FORCE_SET_BACK_GESTURE_BY_SPLUGIN) {
            j10 &= -3;
        }
        return (j10 & (!ALLOW_BACK_GESTURE_IN_SHADE ? 34359738374L : 34359738370L)) != 0;
    }

    public static boolean isGesturalMode(int i6) {
        return i6 == 2 || i6 == 3;
    }

    public static boolean isLegacyMode(int i6) {
        return i6 == 0;
    }

    public static boolean isSwipeUpMode(int i6) {
        return i6 == 1;
    }

    public static boolean supportsRoundedCornersOnWindows(Resources resources) {
        return ScreenDecorationsUtils.supportsRoundedCornersOnWindows(resources);
    }
}
