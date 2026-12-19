package com.google.android.setupdesign.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.FrameLayout;
import h7.a;
import h7.c;
import k7.b;

/* JADX INFO: loaded from: classes.dex */
public class IntrinsicSizeFrameLayout extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5496e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5497h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WindowInsets f5498i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Rect f5499j;

    public IntrinsicSizeFrameLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5496e = 0;
        this.f5497h = 0;
        this.f5499j = new Rect();
        if (isInEditMode()) {
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.f16177i, 0, 0);
        this.f5496e = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        this.f5497h = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        c cVarA = c.a(context);
        a aVar = a.CONFIG_CARD_VIEW_INTRINSIC_HEIGHT;
        if (cVarA.m(aVar)) {
            this.f5496e = (int) c.a(context).e(context, aVar, 0.0f);
        }
        c cVarA2 = c.a(context);
        a aVar2 = a.CONFIG_CARD_VIEW_INTRINSIC_WIDTH;
        if (cVarA2.m(aVar2)) {
            this.f5497h = (int) c.a(context).e(context, aVar2, 0.0f);
        }
    }

    public final int a(int i6, int i10) {
        if (i10 <= 0) {
            return i6;
        }
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        if (mode == 0) {
            return View.MeasureSpec.makeMeasureSpec(this.f5496e, 1073741824);
        }
        return mode == Integer.MIN_VALUE ? View.MeasureSpec.makeMeasureSpec(Math.min(size, this.f5496e), 1073741824) : i6;
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        this.f5498i = windowInsets;
        return super.onApplyWindowInsets(windowInsets);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f5498i == null) {
            requestApplyInsets();
        }
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0037  */
    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        boolean z2;
        int iA;
        Rect bounds = ((WindowManager) getContext().getSystemService(WindowManager.class)).getCurrentWindowMetrics().getBounds();
        Rect rect = this.f5499j;
        rect.set(bounds);
        Display display = getDisplay();
        if (display != null) {
            DisplayMetrics displayMetrics = new DisplayMetrics();
            display.getRealMetrics(displayMetrics);
            if (rect.width() <= 0 || rect.width() >= displayMetrics.widthPixels) {
                z2 = false;
            } else {
                z2 = true;
            }
        } else {
            z2 = false;
        }
        if (z2) {
            getWindowVisibleDisplayFrame(rect);
            iA = View.MeasureSpec.makeMeasureSpec(rect.width(), 1073741824);
        } else {
            iA = a(i6, this.f5497h);
        }
        super.onMeasure(iA, a(i10, this.f5496e));
    }

    @Override // android.view.View
    public void setLayoutParams(ViewGroup.LayoutParams layoutParams) {
        if (this.f5496e == 0 && this.f5497h == 0) {
            layoutParams.width = -1;
            layoutParams.height = -1;
        }
        super.setLayoutParams(layoutParams);
    }
}
