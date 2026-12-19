package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import com.sec.android.app.launcher.R;
import dn.n;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class PluginHoneyBoardUtils {
    public static final PluginHoneyBoardUtils INSTANCE = new PluginHoneyBoardUtils();
    private static final String VIEW_EXPANDED = "expanded";

    private PluginHoneyBoardUtils() {
    }

    public static final boolean isImageSupported(int i6) {
        return i6 == 1;
    }

    public static final boolean isMelonFirstSearchInHoneyBoard(Context context) {
        k.m(context, "context");
        return context.getSharedPreferences(PluginHoneyBoardConstants.PREF_PLUGIN_HONEYBOARD_INFO, 0).getBoolean(PluginHoneyBoardConstants.PREF_KEY_IS_FIRST_SEARCH_MELON, true);
    }

    public final int getPluginHoneyBoardTheme(int i6) {
        if (i6 != 1) {
            return (i6 == 4 || i6 == 5 || i6 == 7 || i6 == 8) ? R.style.PluginHoneyBoardThemeDark : R.style.PluginHoneyBoardTheme;
        }
        return R.style.PluginHoneyBoardThemeOpen;
    }

    public final boolean isFloatingMode(int i6) {
        return i6 == 2;
    }

    public final boolean isOpenTheme(int i6) {
        return i6 == 1;
    }

    public final boolean isViewExpanded(String str) {
        return n.k0(VIEW_EXPANDED, str, true);
    }

    public final long makeTokenId() {
        return System.currentTimeMillis() % ((long) 100000);
    }
}
