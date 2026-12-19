package com.android.systemui.surfaceeffects.ripple;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import gi.k;
import java.util.Arrays;
import r0.a;

/* JADX INFO: loaded from: classes.dex */
public class RippleView extends View {
    private final ValueAnimator animator;
    private float centerX;
    private float centerY;
    private long duration;
    private final Paint ripplePaint;
    protected RippleShader rippleShader;
    private RippleShader.RippleShape rippleShape;

    public RippleView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.ripplePaint = new Paint();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        k.l(valueAnimatorOfFloat, "ofFloat(0f, 1f)");
        this.animator = valueAnimatorOfFloat;
        this.duration = 1750L;
    }

    public static /* synthetic */ void setBaseRingFadeParams$default(RippleView rippleView, float f10, float f11, float f12, float f13, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setBaseRingFadeParams");
        }
        if ((i6 & 1) != 0) {
            f10 = rippleView.getRippleShader().getBaseRingFadeParams().getFadeInStart();
        }
        if ((i6 & 2) != 0) {
            f11 = rippleView.getRippleShader().getBaseRingFadeParams().getFadeInEnd();
        }
        if ((i6 & 4) != 0) {
            f12 = rippleView.getRippleShader().getBaseRingFadeParams().getFadeOutStart();
        }
        if ((i6 & 8) != 0) {
            f13 = rippleView.getRippleShader().getBaseRingFadeParams().getFadeOutEnd();
        }
        rippleView.setBaseRingFadeParams(f10, f11, f12, f13);
    }

    public static /* synthetic */ void setCenterFillFadeParams$default(RippleView rippleView, float f10, float f11, float f12, float f13, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setCenterFillFadeParams");
        }
        if ((i6 & 1) != 0) {
            f10 = rippleView.getRippleShader().getCenterFillFadeParams().getFadeInStart();
        }
        if ((i6 & 2) != 0) {
            f11 = rippleView.getRippleShader().getCenterFillFadeParams().getFadeInEnd();
        }
        if ((i6 & 4) != 0) {
            f12 = rippleView.getRippleShader().getCenterFillFadeParams().getFadeOutStart();
        }
        if ((i6 & 8) != 0) {
            f13 = rippleView.getRippleShader().getCenterFillFadeParams().getFadeOutEnd();
        }
        rippleView.setCenterFillFadeParams(f10, f11, f12, f13);
    }

    public static /* synthetic */ void setColor$default(RippleView rippleView, int i6, int i10, int i11, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setColor");
        }
        if ((i11 & 2) != 0) {
            i10 = 115;
        }
        rippleView.setColor(i6, i10);
    }

    private final void setFadeParams(RippleShader.FadeParams fadeParams, float f10, float f11, float f12, float f13) {
        fadeParams.setFadeInStart(f10);
        fadeParams.setFadeInEnd(f11);
        fadeParams.setFadeOutStart(f12);
        fadeParams.setFadeOutEnd(f13);
    }

    public static /* synthetic */ void setSparkleRingFadeParams$default(RippleView rippleView, float f10, float f11, float f12, float f13, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setSparkleRingFadeParams");
        }
        if ((i6 & 1) != 0) {
            f10 = rippleView.getRippleShader().getSparkleRingFadeParams().getFadeInStart();
        }
        if ((i6 & 2) != 0) {
            f11 = rippleView.getRippleShader().getSparkleRingFadeParams().getFadeInEnd();
        }
        if ((i6 & 4) != 0) {
            f12 = rippleView.getRippleShader().getSparkleRingFadeParams().getFadeOutStart();
        }
        if ((i6 & 8) != 0) {
            f13 = rippleView.getRippleShader().getSparkleRingFadeParams().getFadeOutEnd();
        }
        rippleView.setSparkleRingFadeParams(f10, f11, f12, f13);
    }

    public static /* synthetic */ void setupShader$default(RippleView rippleView, RippleShader.RippleShape rippleShape, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setupShader");
        }
        if ((i6 & 1) != 0) {
            rippleShape = RippleShader.RippleShape.CIRCLE;
        }
        rippleView.setupShader(rippleShape);
    }

    public static /* synthetic */ void startRipple$default(RippleView rippleView, Runnable runnable, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: startRipple");
        }
        if ((i6 & 1) != 0) {
            runnable = null;
        }
        rippleView.startRipple(runnable);
    }

    public final ValueAnimator getAnimator() {
        return this.animator;
    }

    public final long getDuration() {
        return this.duration;
    }

    public final RippleShader getRippleShader() {
        RippleShader rippleShader = this.rippleShader;
        if (rippleShader != null) {
            return rippleShader;
        }
        k.Z("rippleShader");
        throw null;
    }

    public final RippleShader.RippleShape getRippleShape() {
        RippleShader.RippleShape rippleShape = this.rippleShape;
        if (rippleShape != null) {
            return rippleShape;
        }
        k.Z("rippleShape");
        throw null;
    }

    @Override // android.view.View
    public void onAttachedToWindow() {
        getRippleShader().setPixelDensity(getResources().getDisplayMetrics().density);
        super.onAttachedToWindow();
    }

    @Override // android.view.View
    public void onConfigurationChanged(Configuration configuration) {
        getRippleShader().setPixelDensity(getResources().getDisplayMetrics().density);
        super.onConfigurationChanged(configuration);
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        if (canvas.isHardwareAccelerated()) {
            if (getRippleShape() == RippleShader.RippleShape.CIRCLE) {
                canvas.drawCircle(this.centerX, this.centerY, getRippleShader().getRippleSize().getCurrentWidth(), this.ripplePaint);
            } else {
                if (getRippleShape() != RippleShader.RippleShape.ELLIPSE) {
                    canvas.drawPaint(this.ripplePaint);
                    return;
                }
                float f10 = 2;
                float currentWidth = getRippleShader().getRippleSize().getCurrentWidth() * f10;
                float currentHeight = getRippleShader().getRippleSize().getCurrentHeight() * f10;
                float f11 = this.centerX;
                float f12 = this.centerY;
                canvas.drawRect(f11 - currentWidth, f12 - currentHeight, f11 + currentWidth, f12 + currentHeight, this.ripplePaint);
            }
        }
    }

    public final boolean rippleInProgress() {
        return this.animator.isRunning();
    }

    public final void setBaseRingFadeParams() {
        setBaseRingFadeParams$default(this, 0.0f, 0.0f, 0.0f, 0.0f, 15, null);
    }

    public final void setBlur(float f10, float f11) {
        getRippleShader().setBlurStart(f10);
        getRippleShader().setBlurEnd(f11);
    }

    public final void setCenter(float f10, float f11) {
        this.centerX = f10;
        this.centerY = f11;
        getRippleShader().setCenter(f10, f11);
    }

    public final void setCenterFillFadeParams() {
        setCenterFillFadeParams$default(this, 0.0f, 0.0f, 0.0f, 0.0f, 15, null);
    }

    public final void setColor(int i6, int i10) {
        getRippleShader().setColor(a.j(i6, i10));
    }

    public final void setDuration(long j10) {
        this.duration = j10;
    }

    public final void setMaxSize(float f10, float f11) {
        getRippleShader().getRippleSize().setMaxSize(f10, f11);
    }

    public final void setRippleShader(RippleShader rippleShader) {
        k.m(rippleShader, "<set-?>");
        this.rippleShader = rippleShader;
    }

    public final void setSizeAtProgresses(RippleShader.SizeAtProgress... sizeAtProgressArr) {
        k.m(sizeAtProgressArr, "targetSizes");
        getRippleShader().getRippleSize().setSizeAtProgresses((RippleShader.SizeAtProgress[]) Arrays.copyOf(sizeAtProgressArr, sizeAtProgressArr.length));
    }

    public final void setSparkleRingFadeParams() {
        setSparkleRingFadeParams$default(this, 0.0f, 0.0f, 0.0f, 0.0f, 15, null);
    }

    public final void setSparkleStrength(float f10) {
        getRippleShader().setSparkleStrength(f10);
    }

    public final void setupShader(RippleShader.RippleShape rippleShape) {
        k.m(rippleShape, "rippleShape");
        this.rippleShape = rippleShape;
        setRippleShader(new RippleShader(rippleShape));
        getRippleShader().setColor(-1);
        getRippleShader().setRawProgress(0.0f);
        getRippleShader().setSparkleStrength(0.3f);
        getRippleShader().setPixelDensity(getResources().getDisplayMetrics().density);
        this.ripplePaint.setShader(getRippleShader());
    }

    public final void startRipple() {
        startRipple$default(this, null, 1, null);
    }

    public final void setBaseRingFadeParams(float f10) {
        setBaseRingFadeParams$default(this, f10, 0.0f, 0.0f, 0.0f, 14, null);
    }

    public final void setCenterFillFadeParams(float f10) {
        setCenterFillFadeParams$default(this, f10, 0.0f, 0.0f, 0.0f, 14, null);
    }

    public final void setSparkleRingFadeParams(float f10) {
        setSparkleRingFadeParams$default(this, f10, 0.0f, 0.0f, 0.0f, 14, null);
    }

    public final void startRipple(final Runnable runnable) {
        if (this.animator.isRunning()) {
            return;
        }
        this.animator.setDuration(this.duration);
        this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.surfaceeffects.ripple.RippleView.startRipple.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                k.m(valueAnimator, "updateListener");
                long currentPlayTime = valueAnimator.getCurrentPlayTime();
                Object animatedValue = valueAnimator.getAnimatedValue();
                k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                float fFloatValue = ((Float) animatedValue).floatValue();
                RippleView.this.getRippleShader().setRawProgress(fFloatValue);
                RippleView.this.getRippleShader().setDistortionStrength(1 - fFloatValue);
                RippleView.this.getRippleShader().setTime(currentPlayTime);
                RippleView.this.invalidate();
            }
        });
        this.animator.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.surfaceeffects.ripple.RippleView.startRipple.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    runnable2.run();
                }
            }
        });
        this.animator.start();
    }

    public final void setBaseRingFadeParams(float f10, float f11) {
        setBaseRingFadeParams$default(this, f10, f11, 0.0f, 0.0f, 12, null);
    }

    public final void setCenterFillFadeParams(float f10, float f11) {
        setCenterFillFadeParams$default(this, f10, f11, 0.0f, 0.0f, 12, null);
    }

    public final void setSparkleRingFadeParams(float f10, float f11) {
        setSparkleRingFadeParams$default(this, f10, f11, 0.0f, 0.0f, 12, null);
    }

    public final void setBaseRingFadeParams(float f10, float f11, float f12) {
        setBaseRingFadeParams$default(this, f10, f11, f12, 0.0f, 8, null);
    }

    public final void setCenterFillFadeParams(float f10, float f11, float f12) {
        setCenterFillFadeParams$default(this, f10, f11, f12, 0.0f, 8, null);
    }

    public final void setSparkleRingFadeParams(float f10, float f11, float f12) {
        setSparkleRingFadeParams$default(this, f10, f11, f12, 0.0f, 8, null);
    }

    public final void setBaseRingFadeParams(float f10, float f11, float f12, float f13) {
        setFadeParams(getRippleShader().getBaseRingFadeParams(), f10, f11, f12, f13);
    }

    public final void setCenterFillFadeParams(float f10, float f11, float f12, float f13) {
        setFadeParams(getRippleShader().getCenterFillFadeParams(), f10, f11, f12, f13);
    }

    public final void setSparkleRingFadeParams(float f10, float f11, float f12, float f13) {
        setFadeParams(getRippleShader().getSparkleRingFadeParams(), f10, f11, f12, f13);
    }
}
