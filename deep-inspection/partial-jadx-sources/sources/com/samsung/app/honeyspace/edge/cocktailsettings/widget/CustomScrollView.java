package com.samsung.app.honeyspace.edge.cocktailsettings.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.ScrollView;

/* JADX INFO: loaded from: classes2.dex */
public class CustomScrollView extends ScrollView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f7987e;

    public CustomScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f7987e = true;
    }

    @Override // android.widget.ScrollView, android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return this.f7987e && super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.ScrollView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        return this.f7987e && super.onTouchEvent(motionEvent);
    }

    public void setEnableScrolling(boolean z2) {
        this.f7987e = z2;
    }
}
