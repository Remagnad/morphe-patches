package com.google.android.setupdesign.view;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityEvent;
import android.widget.ListView;
import k7.b;

/* JADX INFO: loaded from: classes.dex */
public class StickyHeaderListView extends ListView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public View f5506e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f5507h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5508i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RectF f5509j;

    public StickyHeaderListView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5508i = 0;
        this.f5509j = new RectF();
        if (isInEditMode()) {
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, b.f16179k, R.attr.listViewStyle, 0);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        if (resourceId != 0) {
            addHeaderView(LayoutInflater.from(getContext()).inflate(resourceId, (ViewGroup) this, false), null, false);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        RectF rectF = this.f5509j;
        if (!rectF.contains(motionEvent.getX(), motionEvent.getY())) {
            return super.dispatchTouchEvent(motionEvent);
        }
        motionEvent.offsetLocation(-rectF.left, -rectF.top);
        return this.f5507h.dispatchTouchEvent(motionEvent);
    }

    @Override // android.widget.AbsListView, android.view.View
    public final void draw(Canvas canvas) {
        super.draw(canvas);
        if (this.f5506e != null) {
            int iSave = canvas.save();
            View view = this.f5507h;
            View view2 = view != null ? view : this.f5506e;
            int top = view != null ? this.f5506e.getTop() : 0;
            int top2 = view2.getTop() + top;
            int i6 = this.f5508i;
            RectF rectF = this.f5509j;
            if (top2 < i6 || !view2.isShown()) {
                rectF.set(0.0f, (-top) + this.f5508i, view2.getWidth(), (view2.getHeight() - top) + this.f5508i);
                canvas.translate(0.0f, rectF.top);
                canvas.clipRect(0, 0, view2.getWidth(), view2.getHeight());
                view2.draw(canvas);
            } else {
                rectF.setEmpty();
            }
            canvas.restoreToCount(iSave);
        }
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        if (getFitsSystemWindows()) {
            this.f5508i = windowInsets.getSystemWindowInsetTop();
            windowInsets.replaceSystemWindowInsets(windowInsets.getSystemWindowInsetLeft(), 0, windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
        }
        return windowInsets;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        int i6 = this.f5506e != null ? 1 : 0;
        accessibilityEvent.setItemCount(accessibilityEvent.getItemCount() - i6);
        accessibilityEvent.setFromIndex(Math.max(accessibilityEvent.getFromIndex() - i6, 0));
        accessibilityEvent.setToIndex(Math.max(accessibilityEvent.getToIndex() - i6, 0));
    }

    @Override // android.widget.AbsListView, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        if (this.f5506e == null) {
            this.f5506e = findViewWithTag("sticky");
            this.f5507h = findViewWithTag("stickyContainer");
        }
    }
}
