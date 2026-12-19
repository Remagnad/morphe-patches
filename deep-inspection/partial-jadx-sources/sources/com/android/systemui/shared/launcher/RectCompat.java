package com.android.systemui.shared.launcher;

import android.graphics.Rect;

/* JADX INFO: loaded from: classes.dex */
public class RectCompat {
    public static void inset(Rect rect, Rect rect2) {
        rect.inset(rect2);
    }
}
