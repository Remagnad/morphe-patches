package com.android.systemui.surfaceeffects.turbulencenoise;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import kotlin.jvm.internal.f;
import r0.a;

/* JADX INFO: loaded from: classes.dex */
public final class TurbulenceNoiseView extends View {
    public static final Companion Companion = new Companion(null);
    private static final float MS_TO_SEC = 0.001f;
    private ValueAnimator currentAnimator;
    private TurbulenceNoiseAnimationConfig noiseConfig;
    private final Paint paint;
    private final TurbulenceNoiseShader turbulenceNoiseShader;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public TurbulenceNoiseView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TurbulenceNoiseShader turbulenceNoiseShader = new TurbulenceNoiseShader(false, 1, null);
        this.turbulenceNoiseShader = turbulenceNoiseShader;
        Paint paint = new Paint();
        paint.setShader(turbulenceNoiseShader);
        this.paint = paint;
    }

    public static /* synthetic */ void finish$default(TurbulenceNoiseView turbulenceNoiseView, Runnable runnable, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            runnable = null;
        }
        turbulenceNoiseView.finish(runnable);
    }

    public static /* synthetic */ void getCurrentAnimator$annotations() {
    }

    public static /* synthetic */ void getNoiseConfig$annotations() {
    }

    public static /* synthetic */ void play$default(TurbulenceNoiseView turbulenceNoiseView, Runnable runnable, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            runnable = null;
        }
        turbulenceNoiseView.play(runnable);
    }

    public static /* synthetic */ void playEaseIn$default(TurbulenceNoiseView turbulenceNoiseView, float f10, float f11, Runnable runnable, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            f10 = 0.0f;
        }
        if ((i6 & 2) != 0) {
            f11 = 0.0f;
        }
        if ((i6 & 4) != 0) {
            runnable = null;
        }
        turbulenceNoiseView.playEaseIn(f10, f11, runnable);
    }

    public static /* synthetic */ void playEaseOut$default(TurbulenceNoiseView turbulenceNoiseView, Runnable runnable, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            runnable = null;
        }
        turbulenceNoiseView.playEaseOut(runnable);
    }

    public final void applyConfig(TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig) {
        k.m(turbulenceNoiseAnimationConfig, FieldName.CONFIG);
        this.noiseConfig = turbulenceNoiseAnimationConfig;
        TurbulenceNoiseShader turbulenceNoiseShader = this.turbulenceNoiseShader;
        turbulenceNoiseShader.setGridCount(turbulenceNoiseAnimationConfig.getGridCount());
        turbulenceNoiseShader.setColor(turbulenceNoiseAnimationConfig.getColor());
        turbulenceNoiseShader.setBackgroundColor(turbulenceNoiseAnimationConfig.getBackgroundColor());
        turbulenceNoiseShader.setSize(turbulenceNoiseAnimationConfig.getWidth(), turbulenceNoiseAnimationConfig.getHeight());
        turbulenceNoiseShader.setPixelDensity(turbulenceNoiseAnimationConfig.getPixelDensity());
        turbulenceNoiseShader.setInverseNoiseLuminosity(false);
        turbulenceNoiseShader.setLumaMatteFactors(turbulenceNoiseAnimationConfig.getLumaMatteBlendFactor(), turbulenceNoiseAnimationConfig.getLumaMatteOverallBrightness());
        this.paint.setBlendMode(turbulenceNoiseAnimationConfig.getBlendMode());
    }

    public final void clearConfig$frameworks__base__packages__SystemUI__animation__android_common__SystemUIShaderLib() {
        this.noiseConfig = null;
    }

    public final void finish(Runnable runnable) {
        ValueAnimator valueAnimator = this.currentAnimator;
        if (valueAnimator != null) {
            valueAnimator.pause();
        }
        this.currentAnimator = null;
        if (runnable != null) {
            runnable.run();
        }
    }

    public final ValueAnimator getCurrentAnimator() {
        return this.currentAnimator;
    }

    public final TurbulenceNoiseAnimationConfig getNoiseConfig() {
        return this.noiseConfig;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        if (canvas.isHardwareAccelerated()) {
            canvas.drawPaint(this.paint);
        }
    }

    public final void play(final Runnable runnable) {
        final TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig = this.noiseConfig;
        if (turbulenceNoiseAnimationConfig == null) {
            return;
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration((long) turbulenceNoiseAnimationConfig.getMaxDuration());
        final float noiseOffsetX = this.turbulenceNoiseShader.getNoiseOffsetX();
        final float noiseOffsetY = this.turbulenceNoiseShader.getNoiseOffsetY();
        final float noiseOffsetZ = this.turbulenceNoiseShader.getNoiseOffsetZ();
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseView.play.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                k.m(valueAnimator, "updateListener");
                float currentPlayTime = valueAnimator.getCurrentPlayTime() * TurbulenceNoiseView.MS_TO_SEC;
                TurbulenceNoiseView.this.turbulenceNoiseShader.setNoiseMove((turbulenceNoiseAnimationConfig.getNoiseMoveSpeedX() * currentPlayTime) + noiseOffsetX, (turbulenceNoiseAnimationConfig.getNoiseMoveSpeedY() * currentPlayTime) + noiseOffsetY, (turbulenceNoiseAnimationConfig.getNoiseMoveSpeedZ() * currentPlayTime) + noiseOffsetZ);
                TurbulenceNoiseView.this.turbulenceNoiseShader.setOpacity(turbulenceNoiseAnimationConfig.getLuminosityMultiplier());
                TurbulenceNoiseView.this.invalidate();
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseView.play.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                TurbulenceNoiseView.this.setCurrentAnimator(null);
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    runnable2.run();
                }
            }
        });
        valueAnimatorOfFloat.start();
        this.currentAnimator = valueAnimatorOfFloat;
    }

    public final void playEaseIn(final float f10, final float f11, final Runnable runnable) {
        final TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig = this.noiseConfig;
        if (turbulenceNoiseAnimationConfig == null) {
            return;
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration((long) turbulenceNoiseAnimationConfig.getEaseInDuration());
        final float noiseOffsetX = this.turbulenceNoiseShader.getNoiseOffsetX();
        final float noiseOffsetY = this.turbulenceNoiseShader.getNoiseOffsetY();
        final float noiseOffsetZ = this.turbulenceNoiseShader.getNoiseOffsetZ();
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseView.playEaseIn.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                k.m(valueAnimator, "updateListener");
                float currentPlayTime = valueAnimator.getCurrentPlayTime() * TurbulenceNoiseView.MS_TO_SEC;
                Object animatedValue = valueAnimator.getAnimatedValue();
                k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                float fFloatValue = ((Float) animatedValue).floatValue();
                TurbulenceNoiseView.this.turbulenceNoiseShader.setNoiseMove((turbulenceNoiseAnimationConfig.getNoiseMoveSpeedX() * currentPlayTime) + f10 + noiseOffsetX, (turbulenceNoiseAnimationConfig.getNoiseMoveSpeedY() * currentPlayTime) + f11 + noiseOffsetY, (turbulenceNoiseAnimationConfig.getNoiseMoveSpeedZ() * currentPlayTime) + noiseOffsetZ);
                TurbulenceNoiseView.this.turbulenceNoiseShader.setOpacity(turbulenceNoiseAnimationConfig.getLuminosityMultiplier() * fFloatValue);
                TurbulenceNoiseView.this.invalidate();
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseView.playEaseIn.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                TurbulenceNoiseView.this.setCurrentAnimator(null);
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    runnable2.run();
                }
            }
        });
        valueAnimatorOfFloat.start();
        this.currentAnimator = valueAnimatorOfFloat;
    }

    public final void playEaseOut(final Runnable runnable) {
        final TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig = this.noiseConfig;
        if (turbulenceNoiseAnimationConfig == null) {
            return;
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration((long) turbulenceNoiseAnimationConfig.getEaseOutDuration());
        final float noiseOffsetX = this.turbulenceNoiseShader.getNoiseOffsetX();
        final float noiseOffsetY = this.turbulenceNoiseShader.getNoiseOffsetY();
        final float noiseOffsetZ = this.turbulenceNoiseShader.getNoiseOffsetZ();
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseView.playEaseOut.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                k.m(valueAnimator, "updateListener");
                float currentPlayTime = valueAnimator.getCurrentPlayTime() * TurbulenceNoiseView.MS_TO_SEC;
                Object animatedValue = valueAnimator.getAnimatedValue();
                k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                float fFloatValue = ((Float) animatedValue).floatValue();
                TurbulenceNoiseView.this.turbulenceNoiseShader.setNoiseMove((turbulenceNoiseAnimationConfig.getNoiseMoveSpeedX() * currentPlayTime) + noiseOffsetX, (turbulenceNoiseAnimationConfig.getNoiseMoveSpeedY() * currentPlayTime) + noiseOffsetY, (turbulenceNoiseAnimationConfig.getNoiseMoveSpeedZ() * currentPlayTime) + noiseOffsetZ);
                TurbulenceNoiseView.this.turbulenceNoiseShader.setOpacity(turbulenceNoiseAnimationConfig.getLuminosityMultiplier() * (1.0f - fFloatValue));
                TurbulenceNoiseView.this.invalidate();
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseView.playEaseOut.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                TurbulenceNoiseView.this.setCurrentAnimator(null);
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    runnable2.run();
                }
            }
        });
        valueAnimatorOfFloat.start();
        this.currentAnimator = valueAnimatorOfFloat;
    }

    public final void setCurrentAnimator(ValueAnimator valueAnimator) {
        this.currentAnimator = valueAnimator;
    }

    public final void setNoiseConfig(TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig) {
        this.noiseConfig = turbulenceNoiseAnimationConfig;
    }

    public final void updateColor$frameworks__base__packages__SystemUI__animation__android_common__SystemUIShaderLib(int i6) {
        TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig = this.noiseConfig;
        if (turbulenceNoiseAnimationConfig != null) {
            this.turbulenceNoiseShader.setColor(a.j(i6, turbulenceNoiseAnimationConfig.getOpacity()));
        }
    }
}
