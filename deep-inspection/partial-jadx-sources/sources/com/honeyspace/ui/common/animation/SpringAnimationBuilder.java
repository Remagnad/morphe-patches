package com.honeyspace.ui.common.animation;

import android.animation.ValueAnimator;
import android.content.Context;
import android.hardware.display.DisplayManager;
import android.util.FloatProperty;
import android.view.Display;
import android.view.animation.LinearInterpolator;
import com.honeyspace.transition.anim.d;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class SpringAnimationBuilder {
    public static final Companion Companion = new Companion(null);
    private static final float THRESHOLD_MULTIPLIER = 0.65f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private double f6496a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private double f6497b;
    private double beta;
    private final Context context;
    private float dampingRatio;
    private float duration;
    private float endValue;
    private double gamma;
    private float minVisibleChange;
    private float startValue;
    private float stiffness;

    /* JADX INFO: renamed from: va, reason: collision with root package name */
    private double f6498va;
    private double valueThreshold;

    /* JADX INFO: renamed from: vb, reason: collision with root package name */
    private double f6499vb;
    private float velocity;
    private double velocityThreshold;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public SpringAnimationBuilder(Context context) {
        k.m(context, "context");
        this.context = context;
        this.endValue = 1.0f;
        this.stiffness = 1500.0f;
        this.dampingRatio = 0.5f;
        this.minVisibleChange = 0.002f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void build$lambda$8$lambda$7(FloatProperty floatProperty, Object obj, SpringAnimationBuilder springAnimationBuilder, ValueAnimator valueAnimator) {
        k.m(floatProperty, "$property");
        k.m(springAnimationBuilder, "this$0");
        floatProperty.set(obj, Float.valueOf(springAnimationBuilder.getInterpolatedValue(valueAnimator.getAnimatedFraction())));
    }

    private final double cosSin(double d3, double d5, double d10) {
        double d11 = d3 * this.gamma;
        return (Math.sin(d11) * d10) + (Math.cos(d11) * d5);
    }

    private final double cosSinV(double d3) {
        return cosSin(d3, this.f6498va, this.f6499vb);
    }

    private final double cosSinX(double d3) {
        return cosSin(d3, this.f6496a, this.f6497b);
    }

    private final double exponentialComponent(double d3) {
        return Math.pow(2.718281828459045d, ((-this.beta) * d3) / ((double) 2));
    }

    private final int getSingleFrameMs() {
        Object systemService = this.context.getSystemService((Class<Object>) DisplayManager.class);
        k.l(systemService, "context.getSystemService…splayManager::class.java)");
        DisplayManager displayManager = (DisplayManager) systemService;
        Display display = this.context.getDisplay();
        Display display2 = displayManager.getDisplay(display != null ? display.getDisplayId() : 0);
        if (display2 == null || display2.getRefreshRate() <= 0.0f) {
            return 16;
        }
        return (int) (1000 / display2.getRefreshRate());
    }

    private final float getValue(float f10) {
        double d3 = f10;
        return ((float) (exponentialComponent(d3) * cosSinX(d3))) + this.endValue;
    }

    private final boolean isAtEquilibrium(double d3) {
        double dExponentialComponent = exponentialComponent(d3);
        return Math.abs(cosSinX(d3) * dExponentialComponent) < this.valueThreshold && Math.abs(dExponentialComponent * cosSinV(d3)) < this.velocityThreshold;
    }

    public final <T> ValueAnimator build(T t10, FloatProperty<T> floatProperty) {
        k.m(floatProperty, "property");
        computeParams();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration((long) (((double) this.duration) * 1000.0d));
        valueAnimatorOfFloat.setInterpolator(new LinearInterpolator());
        valueAnimatorOfFloat.addUpdateListener(new d(floatProperty, t10, 2, this));
        return valueAnimatorOfFloat;
    }

    public final SpringAnimationBuilder computeParams() {
        int singleFrameMs = getSingleFrameMs();
        double dSqrt = Math.sqrt(this.stiffness);
        float f10 = this.dampingRatio;
        double dSqrt2 = Math.sqrt(1 - (f10 * f10)) * dSqrt;
        double d3 = ((double) (2 * this.dampingRatio)) * dSqrt;
        this.beta = d3;
        this.gamma = dSqrt2;
        double d5 = this.startValue - this.endValue;
        this.f6496a = d5;
        double d10 = 2;
        double d11 = (((double) this.velocity) / dSqrt2) + ((d3 * d5) / (d10 * dSqrt2));
        this.f6497b = d11;
        this.f6498va = ((d5 * d3) / d10) - (d11 * dSqrt2);
        this.f6499vb = ((d3 * d11) / d10) + (dSqrt2 * d5);
        double d12 = this.minVisibleChange * THRESHOLD_MULTIPLIER;
        this.valueThreshold = d12;
        double d13 = singleFrameMs;
        this.velocityThreshold = (d12 * 1000.0d) / d13;
        double dAtan2 = Math.atan2(-d5, d11);
        double d14 = this.gamma;
        double d15 = dAtan2 / d14;
        double d16 = 3.141592653589793d / d14;
        while (true) {
            if (d15 >= 0.0d && Math.abs(exponentialComponent(d15) * cosSinV(d15)) < this.velocityThreshold) {
                break;
            }
            d15 += d16;
        }
        double d17 = d15 - (d16 / d10);
        if (0.0d >= d17) {
            d17 = 0.0d;
        }
        double d18 = d13 / 2000.0d;
        while (d15 - d17 < d18) {
            double d19 = (d17 + d15) / d10;
            if (isAtEquilibrium(d19)) {
                d15 = d19;
            } else {
                d17 = d19;
            }
        }
        this.duration = (float) d15;
        return this;
    }

    public final float getInterpolatedValue(float f10) {
        Float fValueOf = Float.valueOf(getValue(this.duration * f10));
        if (Float.isNaN(fValueOf.floatValue())) {
            fValueOf = null;
        }
        return fValueOf != null ? fValueOf.floatValue() : this.endValue;
    }

    public final SpringAnimationBuilder setDampingRatio(float f10) {
        this.dampingRatio = f10;
        return this;
    }

    public final SpringAnimationBuilder setEndValue(float f10) {
        this.endValue = f10;
        return this;
    }

    public final SpringAnimationBuilder setMinimumVisibleChange(float f10) {
        this.minVisibleChange = f10;
        return this;
    }

    public final SpringAnimationBuilder setStartValue(float f10) {
        this.startValue = f10;
        return this;
    }

    public final SpringAnimationBuilder setStartVelocity(float f10) {
        this.velocity = f10;
        return this;
    }

    public final SpringAnimationBuilder setStiffness(float f10) {
        this.stiffness = f10;
        return this;
    }
}
