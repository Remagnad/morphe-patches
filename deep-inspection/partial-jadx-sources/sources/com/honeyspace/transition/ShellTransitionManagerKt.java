package com.honeyspace.transition;

import android.graphics.Rect;
import android.graphics.RectF;
import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class ShellTransitionManagerKt {
    public static final RectF toRect(View view) {
        k.m(view, "<this>");
        return new RectF(new Rect(0, 0, view.getWidth(), view.getHeight()));
    }
}
