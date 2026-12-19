package com.google.android.setupcompat.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.WindowInsets;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public class StatusBarBackgroundLayout extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f5463e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WindowInsets f5464h;

    public StatusBarBackgroundLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public Drawable getStatusBarBackground() {
        return this.f5463e;
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        this.f5464h = windowInsets;
        return super.onApplyWindowInsets(windowInsets);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f5464h == null) {
            requestApplyInsets();
        }
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        int systemWindowInsetTop;
        super.onDraw(canvas);
        WindowInsets windowInsets = this.f5464h;
        if (windowInsets == null || (systemWindowInsetTop = windowInsets.getSystemWindowInsetTop()) <= 0) {
            return;
        }
        this.f5463e.setBounds(0, 0, getWidth(), systemWindowInsetTop);
        this.f5463e.draw(canvas);
    }

    public void setStatusBarBackground(Drawable drawable) {
        this.f5463e = drawable;
        setWillNotDraw(drawable == null);
        setFitsSystemWindows(drawable != null);
        invalidate();
    }
}
