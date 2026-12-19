package com.honeyspace.sdk.quickoption;

import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface PopupAnchorInfo {

    public static final class DefaultImpls {
        public static int badgeCounts(PopupAnchorInfo popupAnchorInfo) {
            return 0;
        }

        public static int getCellX(PopupAnchorInfo popupAnchorInfo) {
            return 0;
        }

        public static int getCellY(PopupAnchorInfo popupAnchorInfo) {
            return 0;
        }

        public static String getLabel(PopupAnchorInfo popupAnchorInfo) {
            return "";
        }

        public static String getShortcutId(PopupAnchorInfo popupAnchorInfo) {
            return null;
        }

        public static int getWidgetId(PopupAnchorInfo popupAnchorInfo) {
            return -1;
        }

        public static int getWidgetSpanX(PopupAnchorInfo popupAnchorInfo) {
            return 1;
        }

        public static int getWidgetSpanY(PopupAnchorInfo popupAnchorInfo) {
            return 1;
        }

        public static boolean isAppListItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isAppOverlayWindow(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isApplicationItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isAppsButton(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isDeepShortcutItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isDockedTaskBarChild(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isFolderItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isGameLauncherApp(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isHiddenApp(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isHotseatItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isItemInFolder(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isLocked(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isMainLauncherApp(PopupAnchorInfo popupAnchorInfo) {
            return true;
        }

        public static boolean isMultiInstanceSupported(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isPairAppsItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isRunningTaskChild(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isRunningTaskItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isSearchAppItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isStackedWidgetItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static boolean isWidgetItem(PopupAnchorInfo popupAnchorInfo) {
            return false;
        }

        public static void setLabel(PopupAnchorInfo popupAnchorInfo, String str) {
            k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        }
    }

    int badgeCounts();

    int getCellX();

    int getCellY();

    BaseItem getItemInfo();

    String getLabel();

    String getShortcutId();

    int getWidgetId();

    int getWidgetSpanX();

    int getWidgetSpanY();

    boolean isAppListItem();

    boolean isAppOverlayWindow();

    boolean isApplicationItem();

    boolean isAppsButton();

    boolean isDeepShortcutItem();

    boolean isDockedTaskBarChild();

    boolean isFolderItem();

    boolean isGameLauncherApp();

    boolean isHiddenApp();

    boolean isHotseatItem();

    boolean isItemInFolder();

    boolean isLocked();

    boolean isMainLauncherApp();

    boolean isMultiInstanceSupported();

    boolean isPairAppsItem();

    boolean isRunningTaskChild();

    boolean isRunningTaskItem();

    boolean isSearchAppItem();

    boolean isStackedWidgetItem();

    boolean isWidgetItem();

    void setLabel(String str);
}
