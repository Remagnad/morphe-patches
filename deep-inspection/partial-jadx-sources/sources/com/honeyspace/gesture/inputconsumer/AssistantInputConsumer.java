package com.honeyspace.gesture.inputconsumer;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.PointF;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.animation.DecelerateInterpolator;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import kotlin.jvm.internal.f;
import y0.g1;

/* JADX INFO: loaded from: classes.dex */
public final class AssistantInputConsumer extends InputConsumer {
    public static final Companion Companion = new Companion(null);
    public static final long RETRACT_ANIMATION_DURATION_MS = 300;
    public static final int TIME_THRESHOLD = 200;
    private float distance;
    private final PointF downPos;
    private final float dragDistThreshold;
    private long dragTime;
    private final float flingDistThreshold;
    private float lastProgress;
    private final String name;
    private boolean startAssistant;
    private final PointF startDragPos;
    private final SystemUiProxy systemUiProxy;
    private float timeFraction;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public AssistantInputConsumer(@ApplicationContext Context context, SystemUiProxy systemUiProxy) {
        k.m(context, "context");
        k.m(systemUiProxy, "systemUiProxy");
        this.systemUiProxy = systemUiProxy;
        this.name = "AssistantInputConsumer";
        this.dragDistThreshold = context.getResources().getDimension(R.dimen.gestures_assistant_drag_threshold);
        this.flingDistThreshold = context.getResources().getDimension(R.dimen.gestures_assistant_fling_threshold);
        this.downPos = new PointF();
        this.startDragPos = new PointF();
    }

    private final void onFling(float f10, float f11) {
        if (!getActivated() || this.startAssistant || this.distance < this.flingDistThreshold) {
            return;
        }
        this.lastProgress = 1.0f;
        this.systemUiProxy.onAssistantGestureCompletion((float) Math.sqrt((f11 * f11) + (f10 * f10)));
        startAssistantInternal();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onMotionEvent$lambda$1$lambda$0(AssistantInputConsumer assistantInputConsumer, ValueAnimator valueAnimator, ValueAnimator valueAnimator2) {
        k.m(assistantInputConsumer, "this$0");
        SystemUiProxy systemUiProxy = assistantInputConsumer.systemUiProxy;
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        systemUiProxy.onAssistantProgress(((Float) animatedValue).floatValue());
    }

    private final void startAssistant(MotionEvent motionEvent) {
        setActivated(true);
        this.startDragPos.set(motionEvent.getX(), motionEvent.getY());
        this.dragTime = SystemClock.uptimeMillis();
    }

    private final void startAssistantInternal() {
        LogTagBuildersKt.info(this, "startAssistantInternal");
        getSettledAction().onSettledEvent(new SettledEvent.StartAssistantEvent());
        this.startAssistant = true;
    }

    private final void updateAssistantProgress() {
        if (this.startAssistant) {
            return;
        }
        float fMin = Math.min(this.distance / this.dragDistThreshold, 1.0f);
        float f10 = this.timeFraction;
        float f11 = fMin * f10;
        this.lastProgress = f11;
        if (this.distance < this.dragDistThreshold || f10 < 1.0f) {
            this.systemUiProxy.onAssistantProgress(f11);
        } else {
            this.systemUiProxy.onAssistantGestureCompletion(0.0f);
            startAssistantInternal();
        }
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        k.m(gestureMotionEvent, "event");
        if (getCancelByActivated()) {
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeUp) {
            GestureMotionEvent.SwipeUp swipeUp = (GestureMotionEvent.SwipeUp) gestureMotionEvent;
            LogTagBuildersKt.info(this, "SwipeUp, angle = " + swipeUp.getAngle());
            startAssistant(swipeUp.getEvent());
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.FlingUp) {
            GestureMotionEvent.FlingUp flingUp = (GestureMotionEvent.FlingUp) gestureMotionEvent;
            onFling(flingUp.getVelocityX(), flingUp.getVelocityY());
        } else if (gestureMotionEvent instanceof GestureMotionEvent.FlingRight) {
            GestureMotionEvent.FlingRight flingRight = (GestureMotionEvent.FlingRight) gestureMotionEvent;
            onFling(flingRight.getVelocityX(), flingRight.getVelocityY());
        } else if (gestureMotionEvent instanceof GestureMotionEvent.FlingLeft) {
            GestureMotionEvent.FlingLeft flingLeft = (GestureMotionEvent.FlingLeft) gestureMotionEvent;
            onFling(flingLeft.getVelocityX(), flingLeft.getVelocityY());
        }
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0054  */
    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onMotionEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            int i6 = 1;
            if (actionMasked == 1) {
                if (getActivated() && !this.startAssistant) {
                    ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.lastProgress, 0.0f);
                    valueAnimatorOfFloat.setDuration(300L);
                    valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator(2.0f));
                    valueAnimatorOfFloat.addUpdateListener(new g1(i6, this, valueAnimatorOfFloat));
                    valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.gesture.inputconsumer.AssistantInputConsumer$onMotionEvent$1$2
                        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator) {
                            k.m(animator, "animation");
                            this.this$0.systemUiProxy.onAssistantProgress(0.0f);
                        }
                    });
                    valueAnimatorOfFloat.start();
                }
            } else if (actionMasked != 2) {
                if (actionMasked == 3) {
                    if (getActivated()) {
                        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(this.lastProgress, 0.0f);
                        valueAnimatorOfFloat2.setDuration(300L);
                        valueAnimatorOfFloat2.setInterpolator(new DecelerateInterpolator(2.0f));
                        valueAnimatorOfFloat2.addUpdateListener(new g1(i6, this, valueAnimatorOfFloat2));
                        valueAnimatorOfFloat2.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.gesture.inputconsumer.AssistantInputConsumer$onMotionEvent$1$2
                            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                            public void onAnimationEnd(Animator animator) {
                                k.m(animator, "animation");
                                this.this$0.systemUiProxy.onAssistantProgress(0.0f);
                            }
                        });
                        valueAnimatorOfFloat2.start();
                    }
                }
            } else if (getActivated()) {
                float fHypot = (float) Math.hypot(motionEvent.getX() - this.startDragPos.x, motionEvent.getY() - this.startDragPos.y);
                this.distance = fHypot;
                if (fHypot >= 0.0f) {
                    this.timeFraction = Math.min((SystemClock.uptimeMillis() - this.dragTime) / 200, 1.0f);
                    updateAssistantProgress();
                }
            }
        } else {
            this.downPos.set(motionEvent.getX(), motionEvent.getY());
        }
        super.onMotionEvent(motionEvent);
    }
}
