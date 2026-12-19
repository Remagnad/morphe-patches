package com.honeyspace.ui.honeypots.stackedwidget.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import com.google.android.material.tabs.TabLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class StackedWidgetEditTabLayout extends TabLayout implements LogTag {

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final String f7102s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public boolean f7103t0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StackedWidgetEditTabLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7102s0 = "StackedWidgetEditDragOperator";
        this.f7103t0 = true;
    }

    public final boolean getIndicatorClickable() {
        return this.f7103t0;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7102s0;
    }

    @Override // com.google.android.material.tabs.TabLayout, android.widget.HorizontalScrollView, android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.f7103t0) {
            return super.onInterceptTouchEvent(motionEvent);
        }
        LogTagBuildersKt.info(this, "onInterceptTouchEvent - indicatorClickable is false");
        return true;
    }

    public final void setIndicatorClickable(boolean z2) {
        this.f7103t0 = z2;
    }
}
