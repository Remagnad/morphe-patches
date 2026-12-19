package com.google.android.setupdesign.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;
import k7.b;

/* JADX INFO: loaded from: classes.dex */
public class Illustration extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f5480e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Drawable f5481h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Drawable f5482i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Rect f5483j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Rect f5484k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f5485l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f5486m;

    public Illustration(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5483j = new Rect();
        this.f5484k = new Rect();
        this.f5485l = 1.0f;
        this.f5486m = 0.0f;
        if (isInEditMode()) {
            return;
        }
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, b.f16175g, 0, 0);
            this.f5486m = typedArrayObtainStyledAttributes.getFloat(0, 0.0f);
            typedArrayObtainStyledAttributes.recycle();
        }
        this.f5480e = getResources().getDisplayMetrics().density * 8.0f;
        setWillNotDraw(false);
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        Drawable drawable = this.f5481h;
        Rect rect = this.f5484k;
        if (drawable != null) {
            canvas.save();
            canvas.translate(0.0f, rect.height());
            float f10 = this.f5485l;
            canvas.scale(f10, f10, 0.0f, 0.0f);
            if (getLayoutDirection() == 1 ? this.f5481h.isAutoMirrored() : false) {
                canvas.scale(-1.0f, 1.0f);
                canvas.translate(-this.f5481h.getBounds().width(), 0.0f);
            }
            this.f5481h.draw(canvas);
            canvas.restore();
        }
        if (this.f5482i != null) {
            canvas.save();
            if (getLayoutDirection() == 1 ? this.f5482i.isAutoMirrored() : false) {
                canvas.scale(-1.0f, 1.0f);
                canvas.translate(-rect.width(), 0.0f);
            }
            this.f5482i.draw(canvas);
            canvas.restore();
        }
        super.onDraw(canvas);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int i13 = i11 - i6;
        int i14 = i12 - i10;
        Drawable drawable = this.f5482i;
        Rect rect = this.f5484k;
        if (drawable != null) {
            int intrinsicWidth = drawable.getIntrinsicWidth();
            int intrinsicHeight = this.f5482i.getIntrinsicHeight();
            Rect rect2 = this.f5483j;
            rect2.set(0, 0, i13, i14);
            if (this.f5486m != 0.0f) {
                float f10 = i13 / intrinsicWidth;
                this.f5485l = f10;
                intrinsicHeight = (int) (intrinsicHeight * f10);
                intrinsicWidth = i13;
            }
            Gravity.apply(55, intrinsicWidth, intrinsicHeight, rect2, rect);
            this.f5482i.setBounds(rect);
        }
        Drawable drawable2 = this.f5481h;
        if (drawable2 != null) {
            drawable2.setBounds(0, 0, (int) Math.ceil(i13 / this.f5485l), (int) Math.ceil((i14 - rect.height()) / this.f5485l));
        }
        super.onLayout(z2, i6, i10, i11, i12);
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        if (this.f5486m != 0.0f) {
            float size = (int) (View.MeasureSpec.getSize(i6) / this.f5486m);
            setPadding(0, (int) (size - (size % this.f5480e)), 0, 0);
        }
        setOutlineProvider(ViewOutlineProvider.BOUNDS);
        super.onMeasure(i6, i10);
    }

    public void setAspectRatio(float f10) {
        this.f5486m = f10;
        invalidate();
        requestLayout();
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (drawable == this.f5481h) {
            return;
        }
        this.f5481h = drawable;
        invalidate();
        requestLayout();
    }

    @Override // android.view.View
    @Deprecated
    public void setForeground(Drawable drawable) {
        setIllustration(drawable);
    }

    public void setIllustration(Drawable drawable) {
        if (drawable == this.f5482i) {
            return;
        }
        this.f5482i = drawable;
        invalidate();
        requestLayout();
    }
}
