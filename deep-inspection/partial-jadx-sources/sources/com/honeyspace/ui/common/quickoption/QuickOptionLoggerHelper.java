package com.honeyspace.ui.common.quickoption;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.ui.common.entity.HoneyPot;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionLoggerHelper implements LogTag {
    public static final QuickOptionLoggerHelper INSTANCE = new QuickOptionLoggerHelper();
    private static final String tag = "QuickOptionLoggerHelper";

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[HoneyScreen.Name.values().length];
            try {
                iArr[HoneyScreen.Name.HOME.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[HoneyScreen.Name.APPS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private QuickOptionLoggerHelper() {
    }

    public final String getEventId(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "<this>");
        if (popupAnchorInfo.isWidgetItem()) {
            return SALogging.Constants.Event.QUICK_OPTIONS_WIDGET;
        }
        if (popupAnchorInfo.isFolderItem()) {
            return SALogging.Constants.Event.QUICK_OPTIONS_FOLDER;
        }
        return popupAnchorInfo.isDeepShortcutItem() ? SALogging.Constants.Event.QUICK_OPTIONS_SHORTCUT : SALogging.Constants.Event.QUICK_OPTIONS_APP;
    }

    public final String getEventIdForGlobalOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "<this>");
        if (popupAnchorInfo.isWidgetItem()) {
            return SALogging.Constants.Event.CLICK_QUICK_OPTION_WIDGET;
        }
        if (popupAnchorInfo.isFolderItem()) {
            return SALogging.Constants.Event.CLICK_QUICK_OPTION_FOLDER;
        }
        if (popupAnchorInfo.isDeepShortcutItem()) {
            return SALogging.Constants.Event.CLICK_QUICK_OPTION_SHORTCUT;
        }
        return popupAnchorInfo.isStackedWidgetItem() ? SALogging.Constants.Event.CLICK_QUICK_OPTION_STACKED_WIDGET : SALogging.Constants.Event.CLICK_QUICK_OPTION_APP;
    }

    public final String getScreenId(HoneyPot honeyPot) {
        k.m(honeyPot, "honeyPot");
        HoneyScreenManager honeyScreenManager = honeyPot.getHoneyScreenManager();
        int i6 = WhenMappings.$EnumSwitchMapping$0[honeyScreenManager.getCurrentHoneyScreen().ordinal()];
        if (i6 != 1) {
            return i6 != 2 ? "" : SALogging.Constants.Screen.APPS_PAGE;
        }
        return honeyScreenManager.isOpenFolderMode() ? SALogging.Constants.Screen.HOME_FOLDER_PAGE : SALogging.Constants.Screen.HOME_PAGE;
    }

    public final String getScreenIdForQuickOptions(HoneyPot honeyPot) {
        k.m(honeyPot, "honeyPot");
        HoneyScreenManager honeyScreenManager = honeyPot.getHoneyScreenManager();
        int i6 = WhenMappings.$EnumSwitchMapping$0[honeyScreenManager.getCurrentHoneyScreen().ordinal()];
        if (i6 == 1) {
            return honeyScreenManager.isOpenFolderMode() ? SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS : SALogging.Constants.Screen.HOME_QUICK_OPTIONS;
        }
        if (i6 != 2) {
            return "";
        }
        return honeyScreenManager.isOpenFolderMode() ? SALogging.Constants.Screen.APPS_FOLDER_QUICK_OPTIONS : SALogging.Constants.Screen.APPS_QUICK_OPTIONS;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }
}
