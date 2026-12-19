package com.android.systemui.surfaceeffects.turbulencenoise;

import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import java.util.Random;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class TurbulenceNoiseController {
    public static final Companion Companion = new Companion(null);
    private final Random random;
    private Companion.AnimationState state;
    private final TurbulenceNoiseView turbulenceNoiseView;

    public static final class Companion {

        public enum AnimationState {
            EASE_IN,
            MAIN,
            EASE_OUT,
            NOT_PLAYING
        }

        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public TurbulenceNoiseController(TurbulenceNoiseView turbulenceNoiseView) {
        k.m(turbulenceNoiseView, "turbulenceNoiseView");
        this.turbulenceNoiseView = turbulenceNoiseView;
        this.random = new Random();
        this.state = Companion.AnimationState.NOT_PLAYING;
        turbulenceNoiseView.setVisibility(4);
    }

    public static /* synthetic */ void getState$annotations() {
    }

    private final void playEaseInAnimation() {
        if (this.state != Companion.AnimationState.NOT_PLAYING) {
            return;
        }
        setState(Companion.AnimationState.EASE_IN);
        this.turbulenceNoiseView.playEaseIn(this.random.nextFloat(), this.random.nextFloat(), new Runnable() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseController.playEaseInAnimation.1
            @Override // java.lang.Runnable
            public final void run() {
                TurbulenceNoiseController.this.playMainAnimation();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void playEaseOutAnimation() {
        if (this.state != Companion.AnimationState.MAIN) {
            return;
        }
        setState(Companion.AnimationState.EASE_OUT);
        this.turbulenceNoiseView.playEaseOut(new Runnable() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseController.playEaseOutAnimation.1
            @Override // java.lang.Runnable
            public final void run() {
                TurbulenceNoiseController.this.setState(Companion.AnimationState.NOT_PLAYING);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void playMainAnimation() {
        if (this.state != Companion.AnimationState.EASE_IN) {
            return;
        }
        setState(Companion.AnimationState.MAIN);
        this.turbulenceNoiseView.play(new Runnable() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseController.playMainAnimation.1
            @Override // java.lang.Runnable
            public final void run() {
                TurbulenceNoiseController.this.playEaseOutAnimation();
            }
        });
    }

    public final void finish() {
        if (this.state == Companion.AnimationState.MAIN) {
            this.turbulenceNoiseView.finish(new Runnable() { // from class: com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseController.finish.1
                @Override // java.lang.Runnable
                public final void run() {
                    TurbulenceNoiseController.this.playEaseOutAnimation();
                }
            });
        }
    }

    public final Companion.AnimationState getState() {
        return this.state;
    }

    public final void play(TurbulenceNoiseAnimationConfig turbulenceNoiseAnimationConfig) {
        k.m(turbulenceNoiseAnimationConfig, FieldName.CONFIG);
        if (this.state != Companion.AnimationState.NOT_PLAYING) {
            return;
        }
        this.turbulenceNoiseView.applyConfig(turbulenceNoiseAnimationConfig);
        playEaseInAnimation();
    }

    public final void setState(Companion.AnimationState animationState) {
        k.m(animationState, "value");
        this.state = animationState;
        if (animationState != Companion.AnimationState.NOT_PLAYING) {
            this.turbulenceNoiseView.setVisibility(0);
        } else {
            this.turbulenceNoiseView.setVisibility(4);
            this.turbulenceNoiseView.clearConfig$frameworks__base__packages__SystemUI__animation__android_common__SystemUIShaderLib();
        }
    }

    public final void updateNoiseColor(int i6) {
        if (this.state == Companion.AnimationState.NOT_PLAYING) {
            return;
        }
        this.turbulenceNoiseView.updateColor$frameworks__base__packages__SystemUI__animation__android_common__SystemUIShaderLib(i6);
    }
}
