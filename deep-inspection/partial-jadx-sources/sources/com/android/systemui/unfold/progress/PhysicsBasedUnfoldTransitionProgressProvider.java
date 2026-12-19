package com.android.systemui.unfold.progress;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.os.Trace;
import android.util.FloatProperty;
import android.util.Log;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import androidx.dynamicanimation.animation.h;
import androidx.dynamicanimation.animation.o;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import com.android.systemui.unfold.UnfoldTransitionProgressProvider;
import com.android.systemui.unfold.updates.DeviceFoldStateProviderKt;
import com.android.systemui.unfold.updates.FoldStateProvider;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class PhysicsBasedUnfoldTransitionProgressProvider implements UnfoldTransitionProgressProvider, FoldStateProvider.FoldUpdatesListener, h {
    private ValueAnimator cannedAnimator;
    private final Interpolator emphasizedInterpolator;
    private final FoldStateProvider foldStateProvider;
    private boolean isAnimatedCancelRunning;
    private boolean isTransitionRunning;
    private final List<UnfoldTransitionProgressProvider.TransitionProgressListener> listeners;
    private final q springAnimation;
    private float transitionProgress;

    public static final class AnimationProgressProperty extends FloatProperty<PhysicsBasedUnfoldTransitionProgressProvider> {
        public static final AnimationProgressProperty INSTANCE = new AnimationProgressProperty();

        private AnimationProgressProperty() {
            super("animation_progress");
        }

        @Override // android.util.Property
        public Float get(PhysicsBasedUnfoldTransitionProgressProvider physicsBasedUnfoldTransitionProgressProvider) {
            k.m(physicsBasedUnfoldTransitionProgressProvider, "provider");
            return Float.valueOf(physicsBasedUnfoldTransitionProgressProvider.transitionProgress);
        }

        @Override // android.util.FloatProperty
        public void setValue(PhysicsBasedUnfoldTransitionProgressProvider physicsBasedUnfoldTransitionProgressProvider, float f10) {
            k.m(physicsBasedUnfoldTransitionProgressProvider, "provider");
            physicsBasedUnfoldTransitionProgressProvider.setTransitionProgress(f10);
        }
    }

    public final class CannedAnimationListener extends AnimatorListenerAdapter {
        public CannedAnimationListener() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            k.m(animator, "animator");
            PhysicsBasedUnfoldTransitionProgressProvider.this.cancelTransition(1.0f, false);
            Trace.endAsyncSection("PhysicsBasedUnfoldTransitionProgressProvider#cannedAnimatorRunning", 0);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            k.m(animator, "animator");
            Trace.beginAsyncSection("PhysicsBasedUnfoldTransitionProgressProvider#cannedAnimatorRunning", 0);
        }
    }

    @Inject
    public PhysicsBasedUnfoldTransitionProgressProvider(Context context, FoldStateProvider foldStateProvider) {
        k.m(context, "context");
        k.m(foldStateProvider, "foldStateProvider");
        this.foldStateProvider = foldStateProvider;
        this.emphasizedInterpolator = AnimationUtils.loadInterpolator(context, R.interpolator.fast_out_extra_slow_in);
        q qVar = new q(this, o.createFloatPropertyCompat(AnimationProgressProperty.INSTANCE));
        qVar.a(this);
        this.springAnimation = qVar;
        this.listeners = new ArrayList();
        foldStateProvider.addCallback(this);
        foldStateProvider.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelTransition(float f10, boolean z2) {
        if (this.isTransitionRunning && z2) {
            if ((f10 == 1.0f) && !this.isAnimatedCancelRunning) {
                Iterator<T> it = this.listeners.iterator();
                while (it.hasNext()) {
                    ((UnfoldTransitionProgressProvider.TransitionProgressListener) it.next()).onTransitionFinishing();
                }
            }
            this.isAnimatedCancelRunning = true;
            startCannedCancelAnimation();
            return;
        }
        setTransitionProgress(f10);
        this.isAnimatedCancelRunning = false;
        this.isTransitionRunning = false;
        this.springAnimation.c();
        ValueAnimator valueAnimator = this.cannedAnimator;
        if (valueAnimator != null) {
            valueAnimator.removeAllListeners();
        }
        ValueAnimator valueAnimator2 = this.cannedAnimator;
        if (valueAnimator2 != null) {
            valueAnimator2.cancel();
        }
        this.cannedAnimator = null;
        Iterator<T> it2 = this.listeners.iterator();
        while (it2.hasNext()) {
            ((UnfoldTransitionProgressProvider.TransitionProgressListener) it2.next()).onTransitionFinished();
        }
        Log.d("PhysicsBasedUnfoldTransitionProgressProvider", "onTransitionFinished");
    }

    private final void onStartTransition() {
        Trace.beginSection("PhysicsBasedUnfoldTransitionProgressProvider#onStartTransition");
        Iterator<T> it = this.listeners.iterator();
        while (it.hasNext()) {
            ((UnfoldTransitionProgressProvider.TransitionProgressListener) it.next()).onTransitionStarted();
        }
        Trace.endSection();
        this.isTransitionRunning = true;
        Log.d("PhysicsBasedUnfoldTransitionProgressProvider", "onTransitionStarted");
    }

    private final float saturate(float f10, float f11, float f12) {
        if (f10 < f11) {
            return f11;
        }
        return f10 > f12 ? f12 : f10;
    }

    public static /* synthetic */ float saturate$default(PhysicsBasedUnfoldTransitionProgressProvider physicsBasedUnfoldTransitionProgressProvider, float f10, float f11, float f12, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            f11 = 0.0f;
        }
        if ((i6 & 4) != 0) {
            f12 = 1.0f;
        }
        return physicsBasedUnfoldTransitionProgressProvider.saturate(f10, f11, f12);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setTransitionProgress(float f10) {
        if (this.isTransitionRunning) {
            Iterator<T> it = this.listeners.iterator();
            while (it.hasNext()) {
                ((UnfoldTransitionProgressProvider.TransitionProgressListener) it.next()).onTransitionProgress(f10);
            }
        }
        this.transitionProgress = f10;
    }

    private final void startCannedCancelAnimation() {
        ValueAnimator valueAnimator = this.cannedAnimator;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        this.cannedAnimator = null;
        ArrayList arrayList = this.springAnimation.f1935k;
        int iIndexOf = arrayList.indexOf(this);
        if (iIndexOf >= 0) {
            arrayList.set(iIndexOf, null);
        }
        this.springAnimation.c();
        this.springAnimation.a(this);
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, AnimationProgressProperty.INSTANCE, this.transitionProgress, 1.0f);
        objectAnimatorOfFloat.addListener(new CannedAnimationListener());
        objectAnimatorOfFloat.setDuration((long) ((1.0f - this.transitionProgress) * 1000.0f));
        objectAnimatorOfFloat.setInterpolator(this.emphasizedInterpolator);
        objectAnimatorOfFloat.start();
        this.cannedAnimator = objectAnimatorOfFloat;
    }

    private final void startTransition(float f10) {
        if (!this.isTransitionRunning) {
            onStartTransition();
        }
        q qVar = this.springAnimation;
        r rVar = new r();
        rVar.f1954i = f10;
        rVar.a(1.0f);
        rVar.b(600.0f);
        qVar.f1943s = rVar;
        qVar.e(0.001f);
        qVar.g(f10);
        qVar.f1932h = 0.0f;
        qVar.f1931g = 1.0f;
        this.springAnimation.i();
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider
    public void destroy() {
        this.foldStateProvider.stop();
    }

    @Override // androidx.dynamicanimation.animation.h
    public void onAnimationEnd(androidx.dynamicanimation.animation.k kVar, boolean z2, float f10, float f11) {
        k.m(kVar, "animation");
        if (this.isAnimatedCancelRunning) {
            cancelTransition(f10, false);
        }
    }

    @Override // com.android.systemui.unfold.updates.FoldStateProvider.FoldUpdatesListener
    public void onFoldUpdate(int i6) {
        if (i6 != 1) {
            if (i6 == 2 || i6 == 3) {
                if (this.isTransitionRunning) {
                    cancelTransition(1.0f, true);
                }
            } else if (i6 == 4) {
                cancelTransition(0.0f, false);
            }
        } else if (!this.isTransitionRunning) {
            startTransition(1.0f);
        } else if (this.isAnimatedCancelRunning) {
            this.isAnimatedCancelRunning = false;
            this.springAnimation.k(1.0f);
            ValueAnimator valueAnimator = this.cannedAnimator;
            if (valueAnimator != null) {
                valueAnimator.removeAllListeners();
            }
            ValueAnimator valueAnimator2 = this.cannedAnimator;
            if (valueAnimator2 != null) {
                valueAnimator2.cancel();
            }
            this.cannedAnimator = null;
        }
        Log.d("PhysicsBasedUnfoldTransitionProgressProvider", "onFoldUpdate = " + DeviceFoldStateProviderKt.name(i6));
        Trace.setCounter("fold_update", (long) i6);
    }

    @Override // com.android.systemui.unfold.updates.FoldStateProvider.FoldUpdatesListener
    public void onHingeAngleUpdate(float f10) {
        if (!this.isTransitionRunning || this.isAnimatedCancelRunning) {
            return;
        }
        this.springAnimation.k(saturate$default(this, f10 / 165.0f, 0.0f, 0.0f, 6, null));
    }

    @Override // com.android.systemui.unfold.updates.FoldStateProvider.FoldUpdatesListener
    public void onUnfoldedScreenAvailable() {
        startTransition(0.0f);
        if (this.foldStateProvider.isFinishedOpening()) {
            cancelTransition(1.0f, true);
        }
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.listeners.add(transitionProgressListener);
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(UnfoldTransitionProgressProvider.TransitionProgressListener transitionProgressListener) {
        k.m(transitionProgressListener, "listener");
        this.listeners.remove(transitionProgressListener);
    }
}
