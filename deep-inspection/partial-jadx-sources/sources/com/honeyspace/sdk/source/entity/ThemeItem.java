package com.honeyspace.sdk.source.entity;

import com.honeyspace.ui.common.data.SharedDataConstants;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public enum ThemeItem {
    ICON_BG_RANGE("icon_bg_range", 2),
    ICON_SCALE_SIZE("icon_scale_size", 2),
    HOME_CELL_COUNT_X("home_cell_count_x", 0),
    HOME_CELL_COUNT_Y("home_cell_count_y", 0),
    HOMESCREEN_MENU_PAGE_NAVI_HOME("homescreen_menu_page_navi_home_f", 1),
    HOMESCREEN_MENU_PAGE_NAVI_DEFAULT("homescreen_menu_page_navi_default_f", 1),
    HOMESCREEN_MENU_PAGE_NAVI_HEADLINES("homescreen_menu_page_navi_headlines_f", 1),
    ENABLE_ICON_SHADOW("enable_icon_shadow", 2),
    ENABLE_TITLE("enable_title", 0),
    FONT("font", 0),
    TITLE_BACKGROUND("title_background", 1),
    HOME_TITLE_COLOR("home_title_color", 1),
    APPS_TITLE_COLOR("apps_title_color", 0),
    IC_ALLAPPS("ic_allapps", 2),
    IC_ICON_BG("ic_icon_bg", 2),
    HOMESCREEN_APPS_BG("homescreen_apps_bg", 0),
    PAGE_TRANSITION_EFFECT("page_transition_effect", 1),
    MATERIAL_BLUE_GREY_900("material_blue_grey_900", 1),
    COUNTER_BUBBLE("counter_bubble", 1),
    BADGE_BG_COLOR("badge_bg_color", 1),
    BADGE_TEXT_COLOR("badge_text_color", 1),
    ENABLE_TEXT_SHADOW("enable_text_shadow", 1),
    TEXT_SHADOW_COLOR("text_shadow_color", 1),
    HOMESCREEN_IC_FOLDER_DEFAULT("homescreen_ic_folder_default", 1),
    HOME_IC_FOLDER_GRAY("home_ic_folder_gray", 0),
    HOME_IC_FOLDER_RED("home_ic_folder_red", 0),
    HOME_IC_FOLDER_YELLOW("home_ic_folder_yellow", 0),
    HOME_IC_FOLDER_GREEN("home_ic_folder_green", 0),
    CLOSE_FOLDER_TYPE("close_folder_type", 1),
    CLOSE_FOLDER_SHAPE("close_folder_shape", 1),
    CLOSE_FOLDER_COLOR_1("close_folder_color1", 1),
    CLOSE_FOLDER_COLOR_2("close_folder_color2", 1),
    CLOSE_FOLDER_COLOR_3("close_folder_color3", 1),
    CLOSE_FOLDER_COLOR_4("close_folder_color4", 1),
    CLOSE_FOLDER_COLOR_5("close_folder_color5", 1),
    OPEN_FOLDER_TYPE(SharedDataConstants.OPEN_FOLDER_TYPE, 1),
    HOME_FOLDER_BG_DEFAULT("home_folder_bg_default", 1),
    FOLDER_POPUP_BG_COLOR("folder_popup_bg_color", 1),
    OPEN_FOLDER_TITLE_COLOR("open_folder_title_color", 1),
    OPEN_FOLDER_TEXT_COLOR("open_folder_text_color", 1),
    HOMESCREEN_MENU_PAGE_NAVI_PLUS("homescreen_menu_page_navi_plus_f", 1),
    TW_DROPDOWN_IC_CHECK("tw_dropdown_ic_check", 1),
    TASKBAR_ALL_APPS_COLOR("taskbar_all_apps_color", 1),
    TASKBAR_ALL_APPS_LIGHT("ic_all_apps_light_image", 1),
    TASKBAR_ALL_APPS_DARK("ic_all_apps_dark_image", 1),
    EXTERNAL_APPS_HINT_TEXT_COLOR("external_apps_hint_text_color", 1),
    EXTERNAL_APPS_INPUT_TEXT_COLOR("external_apps_input_text_color", 1),
    EXTERNAL_APPS_CURSOR_COLOR("external_apps_cursor_color", 1),
    EXTERNAL_APPS_INPUT_PRIMARY_COLOR("external_apps_input_primary_color", 1),
    EXTERNAL_APPS_SEARCH_FIELD_ICON("external_apps_search_field_icon", 1),
    EXTERNAL_APPS_SEARCH_BAR_BACKGROUND_COLOR("external_apps_search_bar_background_color", 1);

    public static final Companion Companion = new Companion(null);
    public static final int THEME_TYPE_APPICON = 2;
    public static final int THEME_TYPE_DEFAULT = 0;
    public static final int THEME_TYPE_EVENT = 3;
    public static final int THEME_TYPE_HOME = 1;
    public static final int THEME_TYPE_WINSET = 4;
    private final String key;
    private final int packageType;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    ThemeItem(String str, int i6) {
        this.key = str;
        this.packageType = i6;
    }

    public final String getKey() {
        return this.key;
    }

    public final int getPackageType() {
        return this.packageType;
    }
}
