package com.honeyspace.sdk;

import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.source.entity.SettingsKey;

/* JADX INFO: loaded from: classes.dex */
public final class GlobalSettingKeys {
    private static final SettingsKey<Integer> APP_LOCK_ENABLED;
    private static final SettingsKey<Integer> BADGE_ENABLE;
    private static final SettingsKey<Integer> BADGE_TYPE;
    private static final SettingsKey<Integer> BUTTON_BACKGROUND_ENABLED;
    private static final SettingsKey<Integer> COLOR_THEME_APP_ICON;
    private static final SettingsKey<Integer> DEFAULT_T_DIALER;
    private static final SettingsKey<Integer> DEVICE_PROVISIONED;
    private static final SettingsKey<Integer> DISPLAY_NIGHT_THEME;
    private static final SettingsKey<Integer> DOUBLE_TAP_TO_SLEEP;
    private static final SettingsKey<Integer> EASY_MODE_SWITCH;
    private static final SettingsKey<Integer> EDGE_PANEL_ENABLE;
    private static final SettingsKey<Integer> EMERGENCY_MODE;
    private static final SettingsKey<String> ENABLED_ACCESSIBILITY_SERVICES;
    private static final SettingsKey<Integer> ENABLED_GAME_DOUBLE_SWIPE;
    private static final String FLIP_FONT_STYLE = "flip_font_style";
    private static final SettingsKey<Integer> FONT_STYLE;
    private static final SettingsKey<Integer> GAME_HIDDEN_ENABLED;
    private static final SettingsKey<Integer> HAPTIC_FEEDBACK_ENABLED;
    private static final SettingsKey<String> HONEY_SPACE_PERFORMANCE;
    private static final String INDEX_APP_LOCK_ENABLED = "app_lock_enabled";
    private static final String INDEX_BADGE_ENABLE = "notification_badging";
    private static final String INDEX_BADGE_TYPE = "badge_app_icon_type";
    private static final String INDEX_BUTTON_BACKGROUND_ENABLED = "show_button_background";
    private static final String INDEX_COLOR_THEME_APP_ICON = "colortheme_app_icon";
    private static final String INDEX_DEFAULT_T_DIALER = "skt_phone20_settings";
    private static final String INDEX_DEVICE_PROVISIONED = "device_provisioned";
    private static final String INDEX_DISPLAY_NIGHT_THEME = "display_night_theme";
    private static final String INDEX_DOUBLE_TAP_TO_SLEEP = "double_tap_to_sleep";
    private static final String INDEX_EASY_MODE_SWITCH = "easy_mode_switch";
    private static final String INDEX_EDGE_PANEL_ENABLE = "edge_enable";
    private static final String INDEX_ENABLED_ACCESSIBILITY_SERVICES = "enabled_accessibility_services";
    private static final String INDEX_GALAXY_STORE_ADD_ICON_TO_HOME = "galaxy_app_store_india_shortcut_support";
    private static final String INDEX_GAME_DOUBLE_SWIPE_ENABLE = "game_double_swipe_enable";
    private static final String INDEX_GAME_HIDDEN_ENABLED = "game_home_hidden_games";
    private static final String INDEX_GAME_SHOW_FLOATING_ICON = "game_show_floating_icon";
    private static final String INDEX_HAPTIC_FEEDBACK_ENABLED = "haptic_feedback_enabled";
    private static final String INDEX_HONEY_SPACE_PERFORMANCE = "honey_space_performance";
    private static final String INDEX_LOCKED_APPS_FOLDER = "smartmanager_locked_apps_folders";
    private static final String INDEX_NAVIGATIONBAR_BUTTON_TO_HIDE_KEYBOARD = "navigation_bar_button_to_hide_keyboard";
    private static final String INDEX_NAVIGATIONBAR_USE_THEME_DEFAULT = "navigationbar_use_theme_default";
    private static final String INDEX_NAVIGATION_BAR_BUTTON_POSITION = "navigationbar_key_position";
    private static final String INDEX_NAVIGATION_BAR_BUTTON_TO_HIDE_KEYBOARD = "navigation_bar_button_to_hide_keyboard";
    private static final String INDEX_NAVIGATION_BAR_GESTURE_HINT = "navigation_bar_gesture_hint";
    private static final String INDEX_NAVIGATION_BAR_GESTURE_TYPE = "navigation_bar_gesture_detail_type";
    private static final String INDEX_NAVIGATION_BAR_GESTURE_WHILE_HIDDEN = "navigation_bar_gesture_while_hidden";
    private static final String INDEX_NAVIGATION_BAR_KEY_ORDER = "navigationbar_key_order";
    private static final String INDEX_NEED_DARK_FONT = "need_dark_font";
    private static final String INDEX_NEED_DARK_NAVIGATIONBAR = "need_dark_navigationbar";
    private static final String INDEX_NEED_DARK_STATUSBAR = "need_dark_statusbar";
    private static final String INDEX_NOTIFICATION_PREVIEW = "home_show_notification_enabled";
    private static final String INDEX_POLICY_CONTROL = "policy_control";
    private static final String INDEX_REFRESH_RATE_KEY = "refresh_rate_mode";
    private static final String INDEX_REMOVE_ANIMATIONS = "remove_animations";
    private static final String INDEX_SHOW_KEYBOARD_BUTTON = "show_keyboard_button";
    private static final String INDEX_SYSTEM_SETTINGS_NEW_DEX = "new_dex";
    private static final String INDEX_TASK_BAR_AVAILABLE = "sem_task_bar_available";
    private static final String INDEX_TASK_BAR_CURRENT_SIZE = "task_bar_current_size";
    private static final String INDEX_TASK_BAR_ENABLED = "task_bar";
    private static final String INDEX_TASK_BAR_HIDE_ON_HOLD_ENABLED = "taskbar_show_hide_on_hold_enabled";
    private static final String INDEX_TASK_BAR_MAX_RECENT_COUNT = "taskbar_max_recent_count";
    private static final String INDEX_TASK_BAR_RECENT_ENABLED = "taskbar_recent_apps_enabled";
    private static final String INDEX_TASK_BAR_TYPE = "task_bar_type";
    private static final String INDEX_TOUCH_AND_HOLD_TO_SEARCH = "touch_and_hold_to_search";
    private static final String INDEX_WALLPAPER_PRELOAD_FLAG_COVER = "sub_display_system_wallpaper_transparency";
    private static final String INDEX_WALLPAPER_PRELOAD_FLAG_MAIN = "android.wallpaper.settings_systemui_transparency";
    private static final String INDEX_WALLPAPER_THEME_COLOR = "wallpapertheme_color";
    private static final String INDEX_WALLPAPER_THEME_STATE = "wallpapertheme_state";
    public static final GlobalSettingKeys INSTANCE = new GlobalSettingKeys();
    private static final SettingsKey<String> LOCKED_APPS_FOLDER;
    private static final SettingsKey<Integer> MINIMAL_BATTERY_USE;
    private static final SettingsKey<Integer> NAVIGATIONBAR_BUTTON_TO_HIDE_KEYBOARD;
    private static final SettingsKey<Integer> NAVIGATIONBAR_USE_THEME_DEFAULT;
    private static final SettingsKey<Integer> NAVIGATION_BAR_BUTTON_POSITION;
    private static final SettingsKey<Integer> NAVIGATION_BAR_BUTTON_TO_HIDE_KEYBOARD;
    private static final SettingsKey<Integer> NAVIGATION_BAR_GESTURE_HINT;
    private static final SettingsKey<Integer> NAVIGATION_BAR_GESTURE_TYPE;
    private static final SettingsKey<Integer> NAVIGATION_BAR_GESTURE_WHILE_HIDDEN;
    private static final SettingsKey<Integer> NAVIGATION_BAR_KEY_ORDER;
    private static final SettingsKey<Integer> NEED_DARK_FONT;
    private static final SettingsKey<Integer> NEED_DARK_NAVIGATIONBAR;
    private static final SettingsKey<Integer> NEED_DARK_STATUSBAR;
    private static final SettingsKey<Integer> NOTIFICATION_PREVIEW;
    private static final SettingsKey<String> POLICY_CONTROL;
    private static final SettingsKey<Integer> REDUCE_TRANSPARENCY_ENABLED;
    private static final SettingsKey<Integer> REFRESH_RATE_KEY;
    private static final SettingsKey<Integer> REMOVE_ANIMATIONS;
    private static final SettingsKey<Integer> SHOW_GAME_FLOATING_ICON;
    private static final SettingsKey<Integer> SHOW_KEYBOARD_BUTTON;
    private static final SettingsKey<Integer> SYSTEM_SETTINGS_GALAXY_STORE_ADD_ICON_TO_HOME;
    private static final SettingsKey<Integer> SYSTEM_SETTINGS_NEW_DEX;
    private static final SettingsKey<Integer> TASK_BAR_AVAILABLE;
    private static final SettingsKey<Integer> TASK_BAR_CURRENT_SIZE;
    private static final SettingsKey<Integer> TASK_BAR_ENABLED;
    private static final SettingsKey<Integer> TASK_BAR_HIDE_ON_HOLD_ENABLED;
    private static final SettingsKey<Integer> TASK_BAR_MAX_RECENT_COUNT;
    private static final SettingsKey<Integer> TASK_BAR_RECENT_ENABLED;
    private static final SettingsKey<Integer> TASK_BAR_TYPE;
    private static final SettingsKey<Integer> TOUCH_AND_HOLD_TO_SEARCH;
    private static final SettingsKey<Integer> ULTRA_POWER_SAVING_MODE;
    private static final SettingsKey<Integer> WALLPAPER_PRELOAD_FLAG_COVER;
    private static final SettingsKey<Integer> WALLPAPER_PRELOAD_FLAG_MAIN;
    private static final SettingsKey<String> WALLPAPER_THEME_COLOR;
    private static final SettingsKey<Integer> WALLPAPER_THEME_STATE;

    static {
        SettingsKey.Type type = SettingsKey.Type.SECURE;
        SettingsKey.Data data = SettingsKey.Data.INT;
        EDGE_PANEL_ENABLE = new SettingsKey<>(type, INDEX_EDGE_PANEL_ENABLE, data, 0);
        SettingsKey.Type type2 = SettingsKey.Type.GLOBAL;
        SettingsKey.Data data2 = SettingsKey.Data.STRING;
        HONEY_SPACE_PERFORMANCE = new SettingsKey<>(type2, INDEX_HONEY_SPACE_PERFORMANCE, data2, PerformancePolicy.DISABLED);
        BADGE_ENABLE = new SettingsKey<>(type, INDEX_BADGE_ENABLE, data, 0);
        BADGE_TYPE = new SettingsKey<>(type, INDEX_BADGE_TYPE, data, 0);
        NOTIFICATION_PREVIEW = new SettingsKey<>(type, INDEX_NOTIFICATION_PREVIEW, data, 0);
        REFRESH_RATE_KEY = new SettingsKey<>(type, INDEX_REFRESH_RATE_KEY, data, 1);
        COLOR_THEME_APP_ICON = new SettingsKey<>(type2, INDEX_COLOR_THEME_APP_ICON, data, 0);
        SettingsKey.Type type3 = SettingsKey.Type.SYSTEM;
        WALLPAPER_THEME_STATE = new SettingsKey<>(type3, INDEX_WALLPAPER_THEME_STATE, data, 0);
        WALLPAPER_THEME_COLOR = new SettingsKey<>(type3, INDEX_WALLPAPER_THEME_COLOR, data2, "");
        MINIMAL_BATTERY_USE = new SettingsKey<>(type3, "minimal_battery_use", data, 0);
        NAVIGATION_BAR_GESTURE_TYPE = new SettingsKey<>(type2, INDEX_NAVIGATION_BAR_GESTURE_TYPE, data, 0);
        NAVIGATION_BAR_GESTURE_HINT = new SettingsKey<>(type2, INDEX_NAVIGATION_BAR_GESTURE_HINT, data, 0);
        NAVIGATION_BAR_KEY_ORDER = new SettingsKey<>(type2, INDEX_NAVIGATION_BAR_KEY_ORDER, data, 0);
        NAVIGATION_BAR_GESTURE_WHILE_HIDDEN = new SettingsKey<>(type2, INDEX_NAVIGATION_BAR_GESTURE_WHILE_HIDDEN, data, 0);
        NAVIGATION_BAR_BUTTON_POSITION = new SettingsKey<>(type2, INDEX_NAVIGATION_BAR_BUTTON_POSITION, data, 2);
        NAVIGATION_BAR_BUTTON_TO_HIDE_KEYBOARD = new SettingsKey<>(type2, "navigation_bar_button_to_hide_keyboard", data, 1);
        ENABLED_GAME_DOUBLE_SWIPE = new SettingsKey<>(type, INDEX_GAME_DOUBLE_SWIPE_ENABLE, data, 0);
        SHOW_GAME_FLOATING_ICON = new SettingsKey<>(type, INDEX_GAME_SHOW_FLOATING_ICON, data, 0);
        SYSTEM_SETTINGS_NEW_DEX = new SettingsKey<>(type3, INDEX_SYSTEM_SETTINGS_NEW_DEX, data, 0);
        ULTRA_POWER_SAVING_MODE = new SettingsKey<>(type3, "ultra_powersaving_mode", data, 0);
        EMERGENCY_MODE = new SettingsKey<>(type3, "emergency_mode", data, 0);
        APP_LOCK_ENABLED = new SettingsKey<>(type, INDEX_APP_LOCK_ENABLED, data, 0);
        REDUCE_TRANSPARENCY_ENABLED = new SettingsKey<>(type3, "accessibility_reduce_transparency", data, 0);
        NEED_DARK_FONT = new SettingsKey<>(type3, INDEX_NEED_DARK_FONT, data, 0);
        NEED_DARK_STATUSBAR = new SettingsKey<>(type3, INDEX_NEED_DARK_STATUSBAR, data, 0);
        NEED_DARK_NAVIGATIONBAR = new SettingsKey<>(type3, INDEX_NEED_DARK_NAVIGATIONBAR, data, 0);
        WALLPAPER_PRELOAD_FLAG_MAIN = new SettingsKey<>(type3, INDEX_WALLPAPER_PRELOAD_FLAG_MAIN, data, 1);
        WALLPAPER_PRELOAD_FLAG_COVER = new SettingsKey<>(type3, INDEX_WALLPAPER_PRELOAD_FLAG_COVER, data, 0);
        DEFAULT_T_DIALER = new SettingsKey<>(type3, INDEX_DEFAULT_T_DIALER, data, 0);
        DEVICE_PROVISIONED = new SettingsKey<>(type2, INDEX_DEVICE_PROVISIONED, data, 0);
        TASK_BAR_ENABLED = new SettingsKey<>(type2, INDEX_TASK_BAR_ENABLED, data, 0);
        TASK_BAR_AVAILABLE = new SettingsKey<>(type2, INDEX_TASK_BAR_AVAILABLE, data, 0);
        TASK_BAR_TYPE = new SettingsKey<>(type2, INDEX_TASK_BAR_TYPE, data, 0);
        TASK_BAR_RECENT_ENABLED = new SettingsKey<>(type2, INDEX_TASK_BAR_RECENT_ENABLED, data, 1);
        TASK_BAR_HIDE_ON_HOLD_ENABLED = new SettingsKey<>(type2, INDEX_TASK_BAR_HIDE_ON_HOLD_ENABLED, data, 1);
        EASY_MODE_SWITCH = new SettingsKey<>(type3, INDEX_EASY_MODE_SWITCH, data, 1);
        DOUBLE_TAP_TO_SLEEP = new SettingsKey<>(type3, INDEX_DOUBLE_TAP_TO_SLEEP, data, 0);
        HAPTIC_FEEDBACK_ENABLED = new SettingsKey<>(type3, INDEX_HAPTIC_FEEDBACK_ENABLED, data, 0);
        BUTTON_BACKGROUND_ENABLED = new SettingsKey<>(type3, INDEX_BUTTON_BACKGROUND_ENABLED, data, 0);
        LOCKED_APPS_FOLDER = new SettingsKey<>(type3, INDEX_LOCKED_APPS_FOLDER, data2, "");
        DISPLAY_NIGHT_THEME = new SettingsKey<>(type3, INDEX_DISPLAY_NIGHT_THEME, data, 0);
        TASK_BAR_MAX_RECENT_COUNT = new SettingsKey<>(type2, INDEX_TASK_BAR_MAX_RECENT_COUNT, data, 2);
        ENABLED_ACCESSIBILITY_SERVICES = new SettingsKey<>(type, INDEX_ENABLED_ACCESSIBILITY_SERVICES, data2, "");
        REMOVE_ANIMATIONS = new SettingsKey<>(type3, INDEX_REMOVE_ANIMATIONS, data, 0);
        NAVIGATIONBAR_BUTTON_TO_HIDE_KEYBOARD = new SettingsKey<>(type2, "navigation_bar_button_to_hide_keyboard", data, 1);
        SYSTEM_SETTINGS_GALAXY_STORE_ADD_ICON_TO_HOME = new SettingsKey<>(type3, INDEX_GALAXY_STORE_ADD_ICON_TO_HOME, data, 1);
        NAVIGATIONBAR_USE_THEME_DEFAULT = new SettingsKey<>(type2, INDEX_NAVIGATIONBAR_USE_THEME_DEFAULT, data, 0);
        GAME_HIDDEN_ENABLED = new SettingsKey<>(type, INDEX_GAME_HIDDEN_ENABLED, data, 0);
        POLICY_CONTROL = new SettingsKey<>(type2, INDEX_POLICY_CONTROL, data2, "");
        SHOW_KEYBOARD_BUTTON = new SettingsKey<>(type, INDEX_SHOW_KEYBOARD_BUTTON, data, 0);
        FONT_STYLE = new SettingsKey<>(type2, FLIP_FONT_STYLE, data, 0);
        TASK_BAR_CURRENT_SIZE = new SettingsKey<>(type3, INDEX_TASK_BAR_CURRENT_SIZE, data, 0);
        TOUCH_AND_HOLD_TO_SEARCH = new SettingsKey<>(type, INDEX_TOUCH_AND_HOLD_TO_SEARCH, data, 1);
    }

    private GlobalSettingKeys() {
    }

    public final SettingsKey<Integer> getAPP_LOCK_ENABLED() {
        return APP_LOCK_ENABLED;
    }

    public final SettingsKey<Integer> getBADGE_ENABLE() {
        return BADGE_ENABLE;
    }

    public final SettingsKey<Integer> getBADGE_TYPE() {
        return BADGE_TYPE;
    }

    public final SettingsKey<Integer> getBUTTON_BACKGROUND_ENABLED() {
        return BUTTON_BACKGROUND_ENABLED;
    }

    public final SettingsKey<Integer> getCOLOR_THEME_APP_ICON() {
        return COLOR_THEME_APP_ICON;
    }

    public final SettingsKey<Integer> getDEFAULT_T_DIALER() {
        return DEFAULT_T_DIALER;
    }

    public final SettingsKey<Integer> getDEVICE_PROVISIONED() {
        return DEVICE_PROVISIONED;
    }

    public final SettingsKey<Integer> getDISPLAY_NIGHT_THEME() {
        return DISPLAY_NIGHT_THEME;
    }

    public final SettingsKey<Integer> getDOUBLE_TAP_TO_SLEEP() {
        return DOUBLE_TAP_TO_SLEEP;
    }

    public final SettingsKey<Integer> getEASY_MODE_SWITCH() {
        return EASY_MODE_SWITCH;
    }

    public final SettingsKey<Integer> getEDGE_PANEL_ENABLE() {
        return EDGE_PANEL_ENABLE;
    }

    public final SettingsKey<Integer> getEMERGENCY_MODE() {
        return EMERGENCY_MODE;
    }

    public final SettingsKey<String> getENABLED_ACCESSIBILITY_SERVICES() {
        return ENABLED_ACCESSIBILITY_SERVICES;
    }

    public final SettingsKey<Integer> getENABLED_GAME_DOUBLE_SWIPE() {
        return ENABLED_GAME_DOUBLE_SWIPE;
    }

    public final SettingsKey<Integer> getFONT_STYLE() {
        return FONT_STYLE;
    }

    public final SettingsKey<Integer> getGAME_HIDDEN_ENABLED() {
        return GAME_HIDDEN_ENABLED;
    }

    public final SettingsKey<Integer> getHAPTIC_FEEDBACK_ENABLED() {
        return HAPTIC_FEEDBACK_ENABLED;
    }

    public final SettingsKey<String> getHONEY_SPACE_PERFORMANCE() {
        return HONEY_SPACE_PERFORMANCE;
    }

    public final SettingsKey<String> getLOCKED_APPS_FOLDER() {
        return LOCKED_APPS_FOLDER;
    }

    public final SettingsKey<Integer> getMINIMAL_BATTERY_USE() {
        return MINIMAL_BATTERY_USE;
    }

    public final SettingsKey<Integer> getNAVIGATIONBAR_BUTTON_TO_HIDE_KEYBOARD() {
        return NAVIGATIONBAR_BUTTON_TO_HIDE_KEYBOARD;
    }

    public final SettingsKey<Integer> getNAVIGATIONBAR_USE_THEME_DEFAULT() {
        return NAVIGATIONBAR_USE_THEME_DEFAULT;
    }

    public final SettingsKey<Integer> getNAVIGATION_BAR_BUTTON_POSITION() {
        return NAVIGATION_BAR_BUTTON_POSITION;
    }

    public final SettingsKey<Integer> getNAVIGATION_BAR_BUTTON_TO_HIDE_KEYBOARD() {
        return NAVIGATION_BAR_BUTTON_TO_HIDE_KEYBOARD;
    }

    public final SettingsKey<Integer> getNAVIGATION_BAR_GESTURE_HINT() {
        return NAVIGATION_BAR_GESTURE_HINT;
    }

    public final SettingsKey<Integer> getNAVIGATION_BAR_GESTURE_TYPE() {
        return NAVIGATION_BAR_GESTURE_TYPE;
    }

    public final SettingsKey<Integer> getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN() {
        return NAVIGATION_BAR_GESTURE_WHILE_HIDDEN;
    }

    public final SettingsKey<Integer> getNAVIGATION_BAR_KEY_ORDER() {
        return NAVIGATION_BAR_KEY_ORDER;
    }

    public final SettingsKey<Integer> getNEED_DARK_FONT() {
        return NEED_DARK_FONT;
    }

    public final SettingsKey<Integer> getNEED_DARK_NAVIGATIONBAR() {
        return NEED_DARK_NAVIGATIONBAR;
    }

    public final SettingsKey<Integer> getNEED_DARK_STATUSBAR() {
        return NEED_DARK_STATUSBAR;
    }

    public final SettingsKey<Integer> getNOTIFICATION_PREVIEW() {
        return NOTIFICATION_PREVIEW;
    }

    public final SettingsKey<String> getPOLICY_CONTROL() {
        return POLICY_CONTROL;
    }

    public final SettingsKey<Integer> getREDUCE_TRANSPARENCY_ENABLED() {
        return REDUCE_TRANSPARENCY_ENABLED;
    }

    public final SettingsKey<Integer> getREFRESH_RATE_KEY() {
        return REFRESH_RATE_KEY;
    }

    public final SettingsKey<Integer> getREMOVE_ANIMATIONS() {
        return REMOVE_ANIMATIONS;
    }

    public final SettingsKey<Integer> getSHOW_GAME_FLOATING_ICON() {
        return SHOW_GAME_FLOATING_ICON;
    }

    public final SettingsKey<Integer> getSHOW_KEYBOARD_BUTTON() {
        return SHOW_KEYBOARD_BUTTON;
    }

    public final SettingsKey<Integer> getSYSTEM_SETTINGS_GALAXY_STORE_ADD_ICON_TO_HOME() {
        return SYSTEM_SETTINGS_GALAXY_STORE_ADD_ICON_TO_HOME;
    }

    public final SettingsKey<Integer> getSYSTEM_SETTINGS_NEW_DEX() {
        return SYSTEM_SETTINGS_NEW_DEX;
    }

    public final SettingsKey<Integer> getTASK_BAR_AVAILABLE() {
        return TASK_BAR_AVAILABLE;
    }

    public final SettingsKey<Integer> getTASK_BAR_CURRENT_SIZE() {
        return TASK_BAR_CURRENT_SIZE;
    }

    public final SettingsKey<Integer> getTASK_BAR_ENABLED() {
        return TASK_BAR_ENABLED;
    }

    public final SettingsKey<Integer> getTASK_BAR_HIDE_ON_HOLD_ENABLED() {
        return TASK_BAR_HIDE_ON_HOLD_ENABLED;
    }

    public final SettingsKey<Integer> getTASK_BAR_MAX_RECENT_COUNT() {
        return TASK_BAR_MAX_RECENT_COUNT;
    }

    public final SettingsKey<Integer> getTASK_BAR_RECENT_ENABLED() {
        return TASK_BAR_RECENT_ENABLED;
    }

    public final SettingsKey<Integer> getTASK_BAR_TYPE() {
        return TASK_BAR_TYPE;
    }

    public final SettingsKey<Integer> getTOUCH_AND_HOLD_TO_SEARCH() {
        return TOUCH_AND_HOLD_TO_SEARCH;
    }

    public final SettingsKey<Integer> getULTRA_POWER_SAVING_MODE() {
        return ULTRA_POWER_SAVING_MODE;
    }

    public final SettingsKey<Integer> getWALLPAPER_PRELOAD_FLAG_COVER() {
        return WALLPAPER_PRELOAD_FLAG_COVER;
    }

    public final SettingsKey<Integer> getWALLPAPER_PRELOAD_FLAG_MAIN() {
        return WALLPAPER_PRELOAD_FLAG_MAIN;
    }

    public final SettingsKey<String> getWALLPAPER_THEME_COLOR() {
        return WALLPAPER_THEME_COLOR;
    }

    public final SettingsKey<Integer> getWALLPAPER_THEME_STATE() {
        return WALLPAPER_THEME_STATE;
    }
}
