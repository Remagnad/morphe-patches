package com.honeyspace.ui.common.widget;

import android.graphics.Point;

/* JADX INFO: loaded from: classes2.dex */
public interface WidgetResizableFrameListener {
    void onWidgetResizableFrameClosed();

    boolean onWidgetResizeReordered(Point point, Point point2, int i6, boolean z2);
}
