package com.samsung.app.honeyspace.edge.controller.traystate;

import android.content.ComponentName;
import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
public class LauncherChecker {
    private boolean mIsChecked = false;
    private boolean mIsLauncher = false;
    private ComponentName mResumedCn;

    public boolean isLauncher(Context context) {
        if (!this.mIsChecked) {
            this.mIsChecked = true;
            this.mIsLauncher = hi.a.h0(context, this.mResumedCn);
        }
        return this.mIsLauncher;
    }

    public void reset() {
        this.mIsLauncher = false;
        this.mIsChecked = false;
        this.mResumedCn = null;
    }

    public void setResumedCn(Context context) {
        this.mResumedCn = hi.a.K(context, 2);
    }
}
