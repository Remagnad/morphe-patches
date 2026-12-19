package com.google.android.setupdesign.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;

/* JADX INFO: loaded from: classes.dex */
public class StickyHeaderRecyclerView extends HeaderRecyclerView {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View f5510j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5511k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RectF f5512l;

    public StickyHeaderRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5511k = 0;
        this.f5512l = new RectF();
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        RectF rectF = this.f5512l;
        if (!rectF.contains(motionEvent.getX(), motionEvent.getY())) {
            return super.dispatchTouchEvent(motionEvent);
        }
        motionEvent.offsetLocation(-rectF.left, -rectF.top);
        return getHeader().dispatchTouchEvent(motionEvent);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View
    public final void draw(Canvas canvas) {
        super.draw(canvas);
        if (this.f5510j != null) {
            View header = getHeader();
            int iSave = canvas.save();
            View view = header != null ? header : this.f5510j;
            int top = header != null ? this.f5510j.getTop() : 0;
            int top2 = view.getTop() + top;
            int i6 = this.f5511k;
            RectF rectF = this.f5512l;
            if (top2 < i6 || !view.isShown()) {
                rectF.set(0.0f, (-top) + this.f5511k, view.getWidth(), (view.getHeight() - top) + this.f5511k);
                canvas.translate(0.0f, rectF.top);
                canvas.clipRect(0, 0, view.getWidth(), view.getHeight());
                view.draw(canvas);
            } else {
                rectF.setEmpty();
            }
            canvas.restoreToCount(iSave);
        }
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        if (getFitsSystemWindows()) {
            this.f5511k = windowInsets.getSystemWindowInsetTop();
            windowInsets.replaceSystemWindowInsets(windowInsets.getSystemWindowInsetLeft(), 0, windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
        }
        return windowInsets;
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        View header;
        View header2;
        super.onLayout(z2, i6, i10, i11, i12);
        if (this.f5510j == null && (header2 = getHeader()) != null) {
            this.f5510j = header2.findViewWithTag("sticky");
        }
        if (this.f5510j == null || (header = getHeader()) == null || header.getHeight() != 0) {
            return;
        }
        header.layout(0, -header.getMeasuredHeight(), header.getMeasuredWidth(), 0);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        if (this.f5510j != null) {
            measureChild(getHeader(), i6, i10);
        }
    }
}
