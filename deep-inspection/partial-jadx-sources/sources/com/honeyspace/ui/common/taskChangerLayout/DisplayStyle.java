package com.honeyspace.ui.common.taskChangerLayout;

import android.graphics.Insets;
import android.graphics.Rect;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class DisplayStyle {
    private final Rect bounds;
    private final Insets insetsIgnoreCutout;

    /* JADX WARN: Multi-variable type inference failed */
    public DisplayStyle() {
        this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
    }

    public static /* synthetic */ DisplayStyle copy$default(DisplayStyle displayStyle, Rect rect, Insets insets, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            rect = displayStyle.bounds;
        }
        if ((i6 & 2) != 0) {
            insets = displayStyle.insetsIgnoreCutout;
        }
        return displayStyle.copy(rect, insets);
    }

    public final Rect component1() {
        return this.bounds;
    }

    public final Insets component2() {
        return this.insetsIgnoreCutout;
    }

    public final DisplayStyle copy(Rect rect, Insets insets) {
        k.m(rect, "bounds");
        k.m(insets, "insetsIgnoreCutout");
        return new DisplayStyle(rect, insets);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DisplayStyle)) {
            return false;
        }
        DisplayStyle displayStyle = (DisplayStyle) obj;
        return k.d(this.bounds, displayStyle.bounds) && k.d(this.insetsIgnoreCutout, displayStyle.insetsIgnoreCutout);
    }

    public final Rect getBounds() {
        return this.bounds;
    }

    public final Insets getInsetsIgnoreCutout() {
        return this.insetsIgnoreCutout;
    }

    public int hashCode() {
        return this.insetsIgnoreCutout.hashCode() + (this.bounds.hashCode() * 31);
    }

    public String toString() {
        return "DisplayStyle(bounds=" + this.bounds + ", insetsIgnoreCutout=" + this.insetsIgnoreCutout + ")";
    }

    public DisplayStyle(Rect rect, Insets insets) {
        k.m(rect, "bounds");
        k.m(insets, "insetsIgnoreCutout");
        this.bounds = rect;
        this.insetsIgnoreCutout = insets;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ DisplayStyle(Rect rect, Insets insets, int i6, f fVar) {
        rect = (i6 & 1) != 0 ? new Rect() : rect;
        if ((i6 & 2) != 0) {
            insets = Insets.NONE;
            k.l(insets, "NONE");
        }
        this(rect, insets);
    }
}
