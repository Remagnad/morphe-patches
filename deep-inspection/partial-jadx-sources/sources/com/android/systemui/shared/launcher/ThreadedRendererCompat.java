package com.android.systemui.shared.launcher;

import android.view.ThreadedRenderer;

/* JADX INFO: loaded from: classes.dex */
public class ThreadedRendererCompat {
    public static final int EGL_CONTEXT_PRIORITY_HIGH_IMG = ThreadedRenderer.EGL_CONTEXT_PRIORITY_HIGH_IMG;

    public static void setContextPriority(int i6) {
        ThreadedRenderer.setContextPriority(i6);
    }
}
