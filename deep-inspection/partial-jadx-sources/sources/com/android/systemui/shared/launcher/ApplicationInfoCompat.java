package com.android.systemui.shared.launcher;

import android.content.pm.ApplicationInfo;

/* JADX INFO: loaded from: classes.dex */
public class ApplicationInfoCompat {
    private final ApplicationInfo mWrapper;

    public ApplicationInfoCompat(ApplicationInfo applicationInfo) {
        this.mWrapper = applicationInfo;
    }

    public boolean isInstantApp() {
        return this.mWrapper.isInstantApp();
    }
}
