package com.android.systemui.plugins.aod;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public interface PluginAODFaceWidgetManager extends PluginAODBaseManager {

    public interface Callback {
        int getClockSidePadding();

        int getClockType();

        String getCurrentPageKey();

        int getMinTopMargin();

        View getPage(String str);

        int getPluginLockClockGravity();

        int getPluginLockTopMargin();

        boolean hasMultiplePages();

        void requestAODState(boolean z2, boolean z3);

        void setPage(String str);

        void setPageTransformer(boolean z2);
    }

    void onClockPageTransitionEnded();
}
