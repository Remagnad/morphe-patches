package com.google.android.material.tabs;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import z6.b;

/* JADX INFO: loaded from: classes.dex */
public class SeslTabDotLineIndicator extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f5235e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Paint f5236h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5237i;

    public SeslTabDotLineIndicator(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        this.f5235e = (int) TypedValue.applyDimension(1, 2.5f, displayMetrics);
        TypedValue.applyDimension(1, 2.5f, displayMetrics);
        TypedValue.applyDimension(1, 5.0f, displayMetrics);
        Paint paint = new Paint();
        this.f5236h = paint;
        paint.setFlags(1);
    }

    @Override // z6.b
    public final void a() {
        setAlpha(0.0f);
    }

    @Override // z6.b
    public final void b() {
        d();
    }

    @Override // z6.b
    public final void c() {
        setAlpha(1.0f);
        invalidate();
    }

    @Override // z6.b
    public final void d() {
        setAlpha(1.0f);
    }

    public final void e(int i6) {
        this.f5236h.setColor(i6);
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.f5237i != getWidth() || this.f5237i == 0) {
            this.f5237i = getWidth();
        }
        if ((isPressed() || isSelected()) && (getBackground() instanceof ColorDrawable)) {
            int width = (getWidth() - getPaddingStart()) - getPaddingEnd();
            float height = getHeight() / 2.0f;
            int i6 = this.f5235e;
            float f10 = i6 / 2.0f;
            canvas.drawRoundRect(0.0f, height - f10, width, height + f10, i6, i6, this.f5236h);
        }
    }

    @Override // z6.b
    public void setSelectedIndicatorColor(int i6) {
        e(i6);
    }
}
