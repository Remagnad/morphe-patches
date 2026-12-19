package com.honeyspace.ui.honeypots.stackedwidget.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTag;
import fd.l;
import fd.m;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class StackedWidgetEditContainer extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7100e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public l f7101h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StackedWidgetEditContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7100e = "StackedWidgetEditContainer";
    }

    public final l getOnOutSideTouchListener() {
        return this.f7101h;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7100e;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        l lVar;
        if (motionEvent != null && motionEvent.getAction() == 1 && (lVar = this.f7101h) != null) {
            ((m) lVar).f11096a.mo181invoke();
        }
        return true;
    }

    public final void setOnOutSideTouchListener(l lVar) {
        this.f7101h = lVar;
    }
}
