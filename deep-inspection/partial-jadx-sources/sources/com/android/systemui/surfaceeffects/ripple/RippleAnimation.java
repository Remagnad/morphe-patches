package com.android.systemui.surfaceeffects.ripple;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import r0.a;

/* JADX INFO: loaded from: classes.dex */
public final class RippleAnimation {
    private final ValueAnimator animator;
    private final RippleAnimationConfig config;
    private final RippleShader rippleShader;

    public RippleAnimation(RippleAnimationConfig rippleAnimationConfig) {
        k.m(rippleAnimationConfig, FieldName.CONFIG);
        this.config = rippleAnimationConfig;
        this.rippleShader = new RippleShader(rippleAnimationConfig.getRippleShape());
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        k.l(valueAnimatorOfFloat, "ofFloat(0f, 1f)");
        this.animator = valueAnimatorOfFloat;
        applyConfigToShader();
    }

    private final void applyConfigToShader() {
        RippleShader rippleShader = this.rippleShader;
        rippleShader.setCenter(this.config.getCenterX(), this.config.getCenterY());
        rippleShader.getRippleSize().setMaxSize(this.config.getMaxWidth(), this.config.getMaxHeight());
        rippleShader.setPixelDensity(this.config.getPixelDensity());
        rippleShader.setColor(a.j(this.config.getColor(), this.config.getOpacity()));
        rippleShader.setSparkleStrength(this.config.getSparkleStrength());
        assignFadeParams(rippleShader.getBaseRingFadeParams(), this.config.getBaseRingFadeParams());
        assignFadeParams(rippleShader.getSparkleRingFadeParams(), this.config.getSparkleRingFadeParams());
        assignFadeParams(rippleShader.getCenterFillFadeParams(), this.config.getCenterFillFadeParams());
    }

    private final void assignFadeParams(RippleShader.FadeParams fadeParams, RippleShader.FadeParams fadeParams2) {
        if (fadeParams2 != null) {
            fadeParams.setFadeInStart(fadeParams2.getFadeInStart());
            fadeParams.setFadeInEnd(fadeParams2.getFadeInEnd());
            fadeParams.setFadeOutStart(fadeParams2.getFadeOutStart());
            fadeParams.setFadeOutEnd(fadeParams2.getFadeOutEnd());
        }
    }

    public static /* synthetic */ void getRippleShader$annotations() {
    }

    public static /* synthetic */ void play$default(RippleAnimation rippleAnimation, Runnable runnable, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            runnable = null;
        }
        rippleAnimation.play(runnable);
    }

    public final RippleShader getRippleShader() {
        return this.rippleShader;
    }

    public final boolean isPlaying() {
        return this.animator.isRunning();
    }

    public final void play() {
        play$default(this, null, 1, null);
    }

    public final void updateColor(int i6) {
        this.config.setColor(i6);
        applyConfigToShader();
    }

    public final void play(final Runnable runnable) {
        if (isPlaying()) {
            return;
        }
        this.animator.setDuration(this.config.getDuration());
        this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.surfaceeffects.ripple.RippleAnimation.play.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                k.m(valueAnimator, "updateListener");
                long currentPlayTime = valueAnimator.getCurrentPlayTime();
                Object animatedValue = valueAnimator.getAnimatedValue();
                k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                float fFloatValue = ((Float) animatedValue).floatValue();
                RippleAnimation.this.getRippleShader().setRawProgress(fFloatValue);
                RippleAnimation.this.getRippleShader().setDistortionStrength(RippleAnimation.this.config.getShouldDistort() ? 1 - fFloatValue : 0.0f);
                RippleAnimation.this.getRippleShader().setTime(currentPlayTime);
            }
        });
        this.animator.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.surfaceeffects.ripple.RippleAnimation.play.2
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
}
