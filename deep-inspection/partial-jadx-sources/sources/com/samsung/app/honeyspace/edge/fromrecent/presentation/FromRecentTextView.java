package com.samsung.app.honeyspace.edge.fromrecent.presentation;

import android.content.Context;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.view.ViewStructure;
import android.widget.TextView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FromRecentTextView extends TextView implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8018e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FromRecentTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        k.m(attributeSet, "attrs");
        this.f8018e = "FromRecentTextView";
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f8018e;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        try {
            super.onDraw(canvas);
        } catch (RuntimeException e3) {
            LogTagBuildersKt.errorInfo$default((LogTag) this, (Throwable) e3, false, 2, (Object) null);
        }
    }

    @Override // android.view.View
    public final void onProvideStructure(ViewStructure viewStructure) {
        try {
            super.onProvideStructure(viewStructure);
        } catch (RuntimeException e3) {
            LogTagBuildersKt.errorInfo$default((LogTag) this, (Throwable) e3, false, 2, (Object) null);
        }
    }
}
