package com.google.android.setupdesign.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.WindowInsets;

/* JADX INFO: loaded from: classes.dex */
public class StickyHeaderScrollView extends BottomScrollView {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f5513l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f5514m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f5515n;

    public StickyHeaderScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5515n = 0;
    }

    public final void b() {
        View view = this.f5513l;
        if (view != null) {
            View view2 = this.f5514m;
            View view3 = view2 != null ? view2 : view;
            int top = view2 != null ? view.getTop() : 0;
            if ((view3.getTop() - getScrollY()) + top < this.f5515n || !view3.isShown()) {
                view3.setTranslationY(getScrollY() - top);
            } else {
                view3.setTranslationY(0.0f);
            }
        }
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        if (!getFitsSystemWindows()) {
            return windowInsets;
        }
        this.f5515n = windowInsets.getSystemWindowInsetTop();
        return windowInsets.replaceSystemWindowInsets(windowInsets.getSystemWindowInsetLeft(), 0, windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
    }

    @Override // com.google.android.setupdesign.view.BottomScrollView, android.widget.ScrollView, android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        if (this.f5513l == null) {
            this.f5513l = findViewWithTag("sticky");
            this.f5514m = findViewWithTag("stickyContainer");
        }
        b();
    }

    @Override // com.google.android.setupdesign.view.BottomScrollView, android.view.View
    public final void onScrollChanged(int i6, int i10, int i11, int i12) {
        super.onScrollChanged(i6, i10, i11, i12);
        b();
    }
}
