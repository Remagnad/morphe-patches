package com.facebook.shimmer;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import i5.a;
import i5.b;
import i5.c;
import i5.d;

/* JADX INFO: loaded from: classes.dex */
public class ShimmerFrameLayout extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Paint f4932e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d f4933h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f4934i;

    public ShimmerFrameLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f4932e = new Paint();
        d dVar = new d();
        this.f4933h = dVar;
        this.f4934i = true;
        setWillNotDraw(false);
        dVar.setCallback(this);
        if (attributeSet == null) {
            a(new b(0).a());
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, a.f14056a, 0, 0);
        try {
            a(((typedArrayObtainStyledAttributes.hasValue(4) && typedArrayObtainStyledAttributes.getBoolean(4, false)) ? new b(1) : new b(0)).b(typedArrayObtainStyledAttributes).a());
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public final void a(c cVar) {
        boolean zIsStarted;
        d dVar = this.f4933h;
        dVar.f14083f = cVar;
        if (cVar != null) {
            dVar.f14079b.setXfermode(new PorterDuffXfermode(dVar.f14083f.f14073p ? PorterDuff.Mode.DST_IN : PorterDuff.Mode.SRC_IN));
        }
        dVar.b();
        if (dVar.f14083f != null) {
            ValueAnimator valueAnimator = dVar.f14082e;
            if (valueAnimator != null) {
                zIsStarted = valueAnimator.isStarted();
                dVar.f14082e.cancel();
                dVar.f14082e.removeAllUpdateListeners();
            } else {
                zIsStarted = false;
            }
            c cVar2 = dVar.f14083f;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, (cVar2.f14077t / cVar2.f14076s) + 1.0f);
            dVar.f14082e = valueAnimatorOfFloat;
            valueAnimatorOfFloat.setRepeatMode(dVar.f14083f.f14075r);
            dVar.f14082e.setRepeatCount(dVar.f14083f.f14074q);
            ValueAnimator valueAnimator2 = dVar.f14082e;
            c cVar3 = dVar.f14083f;
            valueAnimator2.setDuration(cVar3.f14076s + cVar3.f14077t);
            dVar.f14082e.addUpdateListener(dVar.f14078a);
            if (zIsStarted) {
                dVar.f14082e.start();
            }
        }
        dVar.invalidateSelf();
        if (cVar == null || !cVar.f14071n) {
            setLayerType(0, null);
        } else {
            setLayerType(2, this.f4932e);
        }
    }

    public final void b() {
        d dVar = this.f4933h;
        ValueAnimator valueAnimator = dVar.f14082e;
        if (valueAnimator != null) {
            if (valueAnimator != null && valueAnimator.isStarted()) {
                dVar.f14082e.cancel();
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (this.f4934i) {
            this.f4933h.draw(canvas);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f4933h.a();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        b();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        this.f4933h.setBounds(0, 0, getWidth(), getHeight());
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f4933h;
    }
}
