package com.android.systemui.shared.launcher;

import android.app.RemoteAction;
import android.view.accessibility.AccessibilityManager;

/* JADX INFO: loaded from: classes.dex */
public class AccessibilityManagerCompat {
    private final AccessibilityManager mWrapper;

    public AccessibilityManagerCompat(AccessibilityManager accessibilityManager) {
        this.mWrapper = accessibilityManager;
    }

    public void registerSystemAction(RemoteAction remoteAction, int i6) {
        this.mWrapper.registerSystemAction(remoteAction, i6);
    }

    public void unregisterSystemAction(int i6) {
        this.mWrapper.unregisterSystemAction(i6);
    }
}
