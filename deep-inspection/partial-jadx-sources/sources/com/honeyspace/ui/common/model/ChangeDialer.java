package com.honeyspace.ui.common.model;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.SemSystemProperties;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.database.field.DisplayType;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ChangeDialer implements LogTag {
    private static final String COMPONENT_NAME_OEM;
    private static final String COMPONENT_NAME_TDIALER;
    public static final Companion Companion = new Companion(null);
    public static final String KEY_PREF_CURRENT_SET_DIALER = "current_set_dialer_pref";
    public static final String KEY_PREF_NEED_TO_CHANGE_WORKSPACE = "need_to_change_workspace_pref";
    private static final int MODE_EASY = 1;
    private static final int MODE_HOMEONLY = 2;
    private static final int MODE_NORMAL = 0;
    public static final String PRE_FIX_COVER = "cover_";
    private static final int SET_CUSTOM_DIALER = 1;
    private static final int SET_OEM_DIALER = 0;
    private final Context context;
    private final HoneySpaceInfo spaceInfo;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final String getCOMPONENT_NAME_OEM() {
            return ChangeDialer.COMPONENT_NAME_OEM;
        }

        public final String getCOMPONENT_NAME_TDIALER() {
            return ChangeDialer.COMPONENT_NAME_TDIALER;
        }
    }

    static {
        ComponentConstants componentConstants = ComponentConstants.INSTANCE;
        COMPONENT_NAME_TDIALER = new ComponentName(componentConstants.getComponent(ComponentConstants.T_DIALER_PACKAGE), componentConstants.getComponent(ComponentConstants.T_DIALER_ACTIVITY)).flattenToShortString();
        COMPONENT_NAME_OEM = new ComponentName(componentConstants.getComponent(ComponentConstants.SAMSUNG_DIALER_PACKAGE), componentConstants.getComponent(ComponentConstants.SAMSUNG_DIALER_ACTIVITY)).flattenToShortString();
    }

    @Inject
    public ChangeDialer(@ApplicationContext Context context, HoneySpaceInfo honeySpaceInfo) {
        k.m(context, "context");
        k.m(honeySpaceInfo, "spaceInfo");
        this.context = context;
        this.spaceInfo = honeySpaceInfo;
        this.tag = "ChangeDialer";
    }

    private final int getCurrentMode() {
        if (this.spaceInfo.isHomeOnlySpace()) {
            return 2;
        }
        return this.spaceInfo.isEasySpace() ? 1 : 0;
    }

    private final int getCurrentSetDialer(DisplayType displayType) {
        return this.context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0).getInt((displayType == DisplayType.COVER ? PRE_FIX_COVER : "").concat(KEY_PREF_CURRENT_SET_DIALER), -1);
    }

    public final void clearNeedToChangeWorkspacePref(DisplayType displayType) {
        k.m(displayType, "displayType");
        this.context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0).edit().remove((displayType == DisplayType.COVER ? PRE_FIX_COVER : "").concat(KEY_PREF_NEED_TO_CHANGE_WORKSPACE)).apply();
    }

    public final int getNeedToChangeWorkspace(DisplayType displayType) {
        k.m(displayType, "displayType");
        return this.context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0).getInt((displayType == DisplayType.COVER ? PRE_FIX_COVER : "").concat(KEY_PREF_NEED_TO_CHANGE_WORKSPACE), -1);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isSupportChangeTDialer() {
        return k.d("SKC", SemSystemProperties.getSalesCode()) || k.d("SKT", SemSystemProperties.getSalesCode());
    }

    public final boolean needToChangeDialer(int i6, DisplayType displayType) {
        k.m(displayType, "displayType");
        int currentSetDialer = getCurrentSetDialer(displayType);
        int currentMode = getCurrentMode();
        if (currentSetDialer != -1) {
            if ((((1 << currentMode) & currentSetDialer) > 0 ? 1 : 0) == i6) {
                return false;
            }
        }
        return true;
    }

    public final boolean needToChangeWorkspace(DisplayType displayType) {
        k.m(displayType, "displayType");
        return getNeedToChangeWorkspace(displayType) != -1 && getCurrentSetDialer(displayType) == getNeedToChangeWorkspace(displayType);
    }

    public final void saveCurrentSetDialerPref(int i6, DisplayType displayType) {
        int i10;
        k.m(displayType, "displayType");
        int currentSetDialer = getCurrentSetDialer(displayType);
        int currentMode = getCurrentMode();
        if (currentSetDialer != -1) {
            i10 = (i6 << currentMode) | (currentSetDialer & (~(1 << currentMode)));
        } else {
            i10 = i6 << currentMode;
        }
        SharedPreferences.Editor editorEdit = this.context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0).edit();
        editorEdit.putInt((displayType == DisplayType.COVER ? PRE_FIX_COVER : "").concat(KEY_PREF_CURRENT_SET_DIALER), i10);
        editorEdit.apply();
    }

    public final void saveNeedToChangeWorkspacePref(int i6, DisplayType displayType) {
        k.m(displayType, "displayType");
        this.context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0).edit().putInt((displayType == DisplayType.COVER ? PRE_FIX_COVER : "").concat(KEY_PREF_NEED_TO_CHANGE_WORKSPACE), i6).apply();
    }
}
