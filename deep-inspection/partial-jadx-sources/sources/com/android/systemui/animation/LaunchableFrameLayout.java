package com.android.systemui.animation;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public class LaunchableFrameLayout extends FrameLayout implements LaunchableView {
    private final LaunchableViewDelegate delegate;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchableFrameLayout(Context context) {
        super(context);
        k.m(context, "context");
        this.delegate = new LaunchableViewDelegate(this, new LaunchableFrameLayout$delegate$1(this));
    }

    @Override // com.android.systemui.animation.LaunchableView
    public void setShouldBlockVisibilityChanges(boolean z2) {
        this.delegate.setShouldBlockVisibilityChanges(z2);
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
        this.delegate.setVisibility(i6);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchableFrameLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.delegate = new LaunchableViewDelegate(this, new LaunchableFrameLayout$delegate$1(this));
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchableFrameLayout(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        this.delegate = new LaunchableViewDelegate(this, new LaunchableFrameLayout$delegate$1(this));
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchableFrameLayout(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        k.m(context, "context");
        this.delegate = new LaunchableViewDelegate(this, new LaunchableFrameLayout$delegate$1(this));
    }
}
