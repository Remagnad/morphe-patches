package com.android.systemui.animation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.drawable.GradientDrawable;
import android.support.v4.media.e;
import android.util.MathUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewGroupOverlay;
import android.view.ViewOverlay;
import android.view.animation.Interpolator;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.v;
import kotlin.jvm.internal.w;
import kotlin.jvm.internal.x;
import mm.n;
import tm.a;

/* JADX INFO: loaded from: classes.dex */
public final class LaunchAnimator {
    public static final boolean DEBUG = false;
    private final float[] cornerRadii;
    private final Interpolators interpolators;
    private final int[] launchContainerLocation;
    private final Timings timings;
    public static final Companion Companion = new Companion(null);
    private static final PorterDuffXfermode SRC_MODE = new PorterDuffXfermode(PorterDuff.Mode.SRC);

    public interface Animation {
        void cancel();
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final float getProgress(Timings timings, float f10, long j10, long j11) {
            k.m(timings, "timings");
            return MathUtils.constrain(((f10 * timings.getTotalDuration()) - j10) / j11, 0.0f, 1.0f);
        }
    }

    public interface Controller {
        State createAnimatorState();

        ViewGroup getLaunchContainer();

        default View getOpeningWindowSyncView() {
            return null;
        }

        default void onLaunchAnimationEnd(boolean z2) {
        }

        default void onLaunchAnimationProgress(State state, float f10, float f11) {
            k.m(state, "state");
        }

        default void onLaunchAnimationStart(boolean z2) {
        }

        void setLaunchContainer(ViewGroup viewGroup);
    }

    public static class State {
        private int bottom;
        private float bottomCornerRadius;
        private int left;
        private int right;
        private final int startTop;
        private int top;
        private float topCornerRadius;
        private boolean visible;

        public State() {
            this(0, 0, 0, 0, 0.0f, 0.0f, 63, null);
        }

        public final int getBottom() {
            return this.bottom;
        }

        public final float getBottomCornerRadius() {
            return this.bottomCornerRadius;
        }

        public final float getCenterX() {
            return (getWidth() / 2.0f) + this.left;
        }

        public final float getCenterY() {
            return (getHeight() / 2.0f) + this.top;
        }

        public final int getHeight() {
            return this.bottom - this.top;
        }

        public final int getLeft() {
            return this.left;
        }

        public final int getRight() {
            return this.right;
        }

        public final int getTop() {
            return this.top;
        }

        public int getTopChange() {
            return this.top - this.startTop;
        }

        public final float getTopCornerRadius() {
            return this.topCornerRadius;
        }

        public final boolean getVisible() {
            return this.visible;
        }

        public final int getWidth() {
            return this.right - this.left;
        }

        public final void setBottom(int i6) {
            this.bottom = i6;
        }

        public final void setBottomCornerRadius(float f10) {
            this.bottomCornerRadius = f10;
        }

        public final void setLeft(int i6) {
            this.left = i6;
        }

        public final void setRight(int i6) {
            this.right = i6;
        }

        public final void setTop(int i6) {
            this.top = i6;
        }

        public final void setTopCornerRadius(float f10) {
            this.topCornerRadius = f10;
        }

        public final void setVisible(boolean z2) {
            this.visible = z2;
        }

        public State(int i6, int i10, int i11, int i12, float f10, float f11) {
            this.top = i6;
            this.bottom = i10;
            this.left = i11;
            this.right = i12;
            this.topCornerRadius = f10;
            this.bottomCornerRadius = f11;
            this.startTop = i6;
            this.visible = true;
        }

        public /* synthetic */ State(int i6, int i10, int i11, int i12, float f10, float f11, int i13, f fVar) {
            this((i13 & 1) != 0 ? 0 : i6, (i13 & 2) != 0 ? 0 : i10, (i13 & 4) != 0 ? 0 : i11, (i13 & 8) != 0 ? 0 : i12, (i13 & 16) != 0 ? 0.0f : f10, (i13 & 32) != 0 ? 0.0f : f11);
        }
    }

    public static final class Timings {
        private final long contentAfterFadeInDelay;
        private final long contentAfterFadeInDuration;
        private final long contentBeforeFadeOutDelay;
        private final long contentBeforeFadeOutDuration;
        private final long totalDuration;

        public Timings(long j10, long j11, long j12, long j13, long j14) {
            this.totalDuration = j10;
            this.contentBeforeFadeOutDelay = j11;
            this.contentBeforeFadeOutDuration = j12;
            this.contentAfterFadeInDelay = j13;
            this.contentAfterFadeInDuration = j14;
        }

        public final long component1() {
            return this.totalDuration;
        }

        public final long component2() {
            return this.contentBeforeFadeOutDelay;
        }

        public final long component3() {
            return this.contentBeforeFadeOutDuration;
        }

        public final long component4() {
            return this.contentAfterFadeInDelay;
        }

        public final long component5() {
            return this.contentAfterFadeInDuration;
        }

        public final Timings copy(long j10, long j11, long j12, long j13, long j14) {
            return new Timings(j10, j11, j12, j13, j14);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Timings)) {
                return false;
            }
            Timings timings = (Timings) obj;
            return this.totalDuration == timings.totalDuration && this.contentBeforeFadeOutDelay == timings.contentBeforeFadeOutDelay && this.contentBeforeFadeOutDuration == timings.contentBeforeFadeOutDuration && this.contentAfterFadeInDelay == timings.contentAfterFadeInDelay && this.contentAfterFadeInDuration == timings.contentAfterFadeInDuration;
        }

        public final long getContentAfterFadeInDelay() {
            return this.contentAfterFadeInDelay;
        }

        public final long getContentAfterFadeInDuration() {
            return this.contentAfterFadeInDuration;
        }

        public final long getContentBeforeFadeOutDelay() {
            return this.contentBeforeFadeOutDelay;
        }

        public final long getContentBeforeFadeOutDuration() {
            return this.contentBeforeFadeOutDuration;
        }

        public final long getTotalDuration() {
            return this.totalDuration;
        }

        public int hashCode() {
            return Long.hashCode(this.contentAfterFadeInDuration) + e.h(this.contentAfterFadeInDelay, e.h(this.contentBeforeFadeOutDuration, e.h(this.contentBeforeFadeOutDelay, Long.hashCode(this.totalDuration) * 31, 31), 31), 31);
        }

        public String toString() {
            return "Timings(totalDuration=" + this.totalDuration + ", contentBeforeFadeOutDelay=" + this.contentBeforeFadeOutDelay + ", contentBeforeFadeOutDuration=" + this.contentBeforeFadeOutDuration + ", contentAfterFadeInDelay=" + this.contentAfterFadeInDelay + ", contentAfterFadeInDuration=" + this.contentAfterFadeInDuration + ")";
        }
    }

    public LaunchAnimator(Timings timings, Interpolators interpolators) {
        k.m(timings, "timings");
        k.m(interpolators, "interpolators");
        this.timings = timings;
        this.interpolators = interpolators;
        this.launchContainerLocation = new int[2];
        this.cornerRadii = new float[8];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void applyStateToWindowBackgroundLayer(GradientDrawable gradientDrawable, State state, float f10, View view, boolean z2, boolean z3) {
        view.getLocationOnScreen(this.launchContainerLocation);
        gradientDrawable.setBounds(state.getLeft() - this.launchContainerLocation[0], state.getTop() - this.launchContainerLocation[1], state.getRight() - this.launchContainerLocation[0], state.getBottom() - this.launchContainerLocation[1]);
        this.cornerRadii[0] = state.getTopCornerRadius();
        this.cornerRadii[1] = state.getTopCornerRadius();
        this.cornerRadii[2] = state.getTopCornerRadius();
        this.cornerRadii[3] = state.getTopCornerRadius();
        this.cornerRadii[4] = state.getBottomCornerRadius();
        this.cornerRadii[5] = state.getBottomCornerRadius();
        this.cornerRadii[6] = state.getBottomCornerRadius();
        this.cornerRadii[7] = state.getBottomCornerRadius();
        gradientDrawable.setCornerRadii(this.cornerRadii);
        Companion companion = Companion;
        Timings timings = this.timings;
        float progress = companion.getProgress(timings, f10, timings.getContentBeforeFadeOutDelay(), this.timings.getContentBeforeFadeOutDuration());
        if (progress < 1.0f) {
            gradientDrawable.setAlpha(a.m0(this.interpolators.getContentBeforeFadeOutInterpolator().getInterpolation(progress) * ScoverState.TYPE_NFC_SMART_COVER));
            return;
        }
        if (!z2) {
            gradientDrawable.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
            return;
        }
        Timings timings2 = this.timings;
        gradientDrawable.setAlpha(a.m0((1 - this.interpolators.getContentAfterFadeInInterpolator().getInterpolation(companion.getProgress(timings2, f10, timings2.getContentAfterFadeInDelay(), this.timings.getContentAfterFadeInDuration()))) * ScoverState.TYPE_NFC_SMART_COVER));
        if (z3) {
            gradientDrawable.setXfermode(SRC_MODE);
        }
    }

    public static final float getProgress(Timings timings, float f10, long j10, long j11) {
        return Companion.getProgress(timings, f10, j10, j11);
    }

    public static /* synthetic */ Animation startAnimation$default(LaunchAnimator launchAnimator, Controller controller, State state, int i6, boolean z2, boolean z3, int i10, Object obj) {
        if ((i10 & 8) != 0) {
            z2 = true;
        }
        boolean z9 = z2;
        if ((i10 & 16) != 0) {
            z3 = false;
        }
        return launchAnimator.startAnimation(controller, state, i6, z9, z3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startAnimation$maybeUpdateEndState(x xVar, State state, x xVar2, x xVar3, x xVar4, w wVar, x xVar5) {
        if (xVar.f16617e == state.getTop() && xVar2.f16617e == state.getBottom() && xVar3.f16617e == state.getLeft() && xVar4.f16617e == state.getRight()) {
            return;
        }
        xVar.f16617e = state.getTop();
        xVar2.f16617e = state.getBottom();
        xVar3.f16617e = state.getLeft();
        int right = state.getRight();
        xVar4.f16617e = right;
        int i6 = xVar3.f16617e;
        wVar.f16616e = (i6 + right) / 2.0f;
        xVar5.f16617e = right - i6;
    }

    public final boolean isExpandingFullyAbove$frameworks__base__packages__SystemUI__animation__android_common__SystemUIAnimationLib(View view, State state) {
        k.m(view, "launchContainer");
        k.m(state, "endState");
        view.getLocationOnScreen(this.launchContainerLocation);
        if (state.getTop() <= this.launchContainerLocation[1]) {
            if (state.getBottom() >= view.getHeight() + this.launchContainerLocation[1] && state.getLeft() <= this.launchContainerLocation[0]) {
                if (state.getRight() >= view.getWidth() + this.launchContainerLocation[0]) {
                    return true;
                }
            }
        }
        return false;
    }

    public final Animation startAnimation(final Controller controller, final State state, int i6, final boolean z2, final boolean z3) {
        k.m(controller, "controller");
        k.m(state, "endState");
        final State stateCreateAnimatorState = controller.createAnimatorState();
        final int top = stateCreateAnimatorState.getTop();
        final int bottom = stateCreateAnimatorState.getBottom();
        int left = stateCreateAnimatorState.getLeft();
        int right = stateCreateAnimatorState.getRight();
        final float f10 = (left + right) / 2.0f;
        final int i10 = right - left;
        final float topCornerRadius = stateCreateAnimatorState.getTopCornerRadius();
        final float bottomCornerRadius = stateCreateAnimatorState.getBottomCornerRadius();
        final x xVar = new x();
        xVar.f16617e = state.getTop();
        final x xVar2 = new x();
        xVar2.f16617e = state.getBottom();
        final x xVar3 = new x();
        xVar3.f16617e = state.getLeft();
        final x xVar4 = new x();
        int right2 = state.getRight();
        xVar4.f16617e = right2;
        final w wVar = new w();
        int i11 = xVar3.f16617e;
        wVar.f16616e = (i11 + right2) / 2.0f;
        final x xVar5 = new x();
        xVar5.f16617e = right2 - i11;
        final float topCornerRadius2 = state.getTopCornerRadius();
        final float bottomCornerRadius2 = state.getBottomCornerRadius();
        final ViewGroup launchContainer = controller.getLaunchContainer();
        final boolean zIsExpandingFullyAbove$frameworks__base__packages__SystemUI__animation__android_common__SystemUIAnimationLib = isExpandingFullyAbove$frameworks__base__packages__SystemUI__animation__android_common__SystemUIAnimationLib(launchContainer, state);
        final GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i6);
        gradientDrawable.setAlpha(0);
        final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(this.timings.getTotalDuration());
        valueAnimatorOfFloat.setInterpolator(o4.a.f18549e);
        final View openingWindowSyncView = controller.getOpeningWindowSyncView();
        final ViewOverlay overlay = openingWindowSyncView != null ? openingWindowSyncView.getOverlay() : null;
        boolean z9 = (openingWindowSyncView == null || k.d(openingWindowSyncView.getViewRootImpl(), controller.getLaunchContainer().getViewRootImpl())) ? false : true;
        final ViewGroupOverlay overlay2 = launchContainer.getOverlay();
        final v vVar = new v();
        final v vVar2 = new v();
        final boolean z10 = z9;
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.animation.LaunchAnimator.startAnimation.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                ViewOverlay viewOverlay;
                controller.onLaunchAnimationEnd(zIsExpandingFullyAbove$frameworks__base__packages__SystemUI__animation__android_common__SystemUIAnimationLib);
                overlay2.remove(gradientDrawable);
                if (!z10 || (viewOverlay = overlay) == null) {
                    return;
                }
                viewOverlay.remove(gradientDrawable);
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator, boolean z11) {
                controller.onLaunchAnimationStart(zIsExpandingFullyAbove$frameworks__base__packages__SystemUI__animation__android_common__SystemUIAnimationLib);
                overlay2.add(gradientDrawable);
            }
        });
        final boolean z11 = z9;
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.animation.LaunchAnimator.startAnimation.2

            /* JADX INFO: renamed from: com.android.systemui.animation.LaunchAnimator$startAnimation$2$1, reason: invalid class name */
            public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements um.a {
                public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

                public AnonymousClass1() {
                    super(0);
                }

                /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                public final void m48invoke() {
                }

                @Override // um.a
                /* JADX INFO: renamed from: invoke */
                public /* bridge */ /* synthetic */ Object mo181invoke() {
                    m48invoke();
                    return n.f17980a;
                }
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                View launchContainer2;
                if (vVar.f16615e) {
                    return;
                }
                LaunchAnimator.startAnimation$maybeUpdateEndState(xVar, state, xVar2, xVar3, xVar4, wVar, xVar5);
                float animatedFraction = valueAnimator.getAnimatedFraction();
                float interpolation = this.interpolators.getPositionInterpolator().getInterpolation(animatedFraction);
                float fLerp = MathUtils.lerp(f10, wVar.f16616e, this.interpolators.getPositionXInterpolator().getInterpolation(animatedFraction));
                float fLerp2 = MathUtils.lerp(i10, xVar5.f16617e, interpolation) / 2.0f;
                stateCreateAnimatorState.setTop(a.m0(MathUtils.lerp(top, xVar.f16617e, interpolation)));
                stateCreateAnimatorState.setBottom(a.m0(MathUtils.lerp(bottom, xVar2.f16617e, interpolation)));
                stateCreateAnimatorState.setLeft(a.m0(fLerp - fLerp2));
                stateCreateAnimatorState.setRight(a.m0(fLerp + fLerp2));
                stateCreateAnimatorState.setTopCornerRadius(MathUtils.lerp(topCornerRadius, topCornerRadius2, interpolation));
                stateCreateAnimatorState.setBottomCornerRadius(MathUtils.lerp(bottomCornerRadius, bottomCornerRadius2, interpolation));
                stateCreateAnimatorState.setVisible(LaunchAnimator.Companion.getProgress(this.timings, animatedFraction, this.timings.getContentBeforeFadeOutDelay(), this.timings.getContentBeforeFadeOutDuration()) < 1.0f);
                if (z11 && !stateCreateAnimatorState.getVisible()) {
                    v vVar3 = vVar2;
                    if (!vVar3.f16615e) {
                        vVar3.f16615e = true;
                        overlay2.remove(gradientDrawable);
                        ViewOverlay viewOverlay = overlay;
                        k.j(viewOverlay);
                        viewOverlay.add(gradientDrawable);
                        ViewRootSync.INSTANCE.synchronizeNextDraw(launchContainer, openingWindowSyncView, AnonymousClass1.INSTANCE);
                    }
                }
                if (vVar2.f16615e) {
                    launchContainer2 = openingWindowSyncView;
                    k.j(launchContainer2);
                } else {
                    launchContainer2 = controller.getLaunchContainer();
                }
                this.applyStateToWindowBackgroundLayer(gradientDrawable, stateCreateAnimatorState, animatedFraction, launchContainer2, z2, z3);
                controller.onLaunchAnimationProgress(stateCreateAnimatorState, interpolation, animatedFraction);
            }
        });
        valueAnimatorOfFloat.start();
        return new Animation() { // from class: com.android.systemui.animation.LaunchAnimator.startAnimation.3
            @Override // com.android.systemui.animation.LaunchAnimator.Animation
            public void cancel() {
                vVar.f16615e = true;
                valueAnimatorOfFloat.cancel();
            }
        };
    }

    public static final class Interpolators {
        private final Interpolator contentAfterFadeInInterpolator;
        private final Interpolator contentBeforeFadeOutInterpolator;
        private final Interpolator positionInterpolator;
        private final Interpolator positionXInterpolator;

        public Interpolators(Interpolator interpolator, Interpolator interpolator2, Interpolator interpolator3, Interpolator interpolator4) {
            k.m(interpolator, "positionInterpolator");
            k.m(interpolator2, "positionXInterpolator");
            k.m(interpolator3, "contentBeforeFadeOutInterpolator");
            k.m(interpolator4, "contentAfterFadeInInterpolator");
            this.positionInterpolator = interpolator;
            this.positionXInterpolator = interpolator2;
            this.contentBeforeFadeOutInterpolator = interpolator3;
            this.contentAfterFadeInInterpolator = interpolator4;
        }

        public static /* synthetic */ Interpolators copy$default(Interpolators interpolators, Interpolator interpolator, Interpolator interpolator2, Interpolator interpolator3, Interpolator interpolator4, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                interpolator = interpolators.positionInterpolator;
            }
            if ((i6 & 2) != 0) {
                interpolator2 = interpolators.positionXInterpolator;
            }
            if ((i6 & 4) != 0) {
                interpolator3 = interpolators.contentBeforeFadeOutInterpolator;
            }
            if ((i6 & 8) != 0) {
                interpolator4 = interpolators.contentAfterFadeInInterpolator;
            }
            return interpolators.copy(interpolator, interpolator2, interpolator3, interpolator4);
        }

        public final Interpolator component1() {
            return this.positionInterpolator;
        }

        public final Interpolator component2() {
            return this.positionXInterpolator;
        }

        public final Interpolator component3() {
            return this.contentBeforeFadeOutInterpolator;
        }

        public final Interpolator component4() {
            return this.contentAfterFadeInInterpolator;
        }

        public final Interpolators copy(Interpolator interpolator, Interpolator interpolator2, Interpolator interpolator3, Interpolator interpolator4) {
            k.m(interpolator, "positionInterpolator");
            k.m(interpolator2, "positionXInterpolator");
            k.m(interpolator3, "contentBeforeFadeOutInterpolator");
            k.m(interpolator4, "contentAfterFadeInInterpolator");
            return new Interpolators(interpolator, interpolator2, interpolator3, interpolator4);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Interpolators)) {
                return false;
            }
            Interpolators interpolators = (Interpolators) obj;
            return k.d(this.positionInterpolator, interpolators.positionInterpolator) && k.d(this.positionXInterpolator, interpolators.positionXInterpolator) && k.d(this.contentBeforeFadeOutInterpolator, interpolators.contentBeforeFadeOutInterpolator) && k.d(this.contentAfterFadeInInterpolator, interpolators.contentAfterFadeInInterpolator);
        }

        public final Interpolator getContentAfterFadeInInterpolator() {
            return this.contentAfterFadeInInterpolator;
        }

        public final Interpolator getContentBeforeFadeOutInterpolator() {
            return this.contentBeforeFadeOutInterpolator;
        }

        public final Interpolator getPositionInterpolator() {
            return this.positionInterpolator;
        }

        public final Interpolator getPositionXInterpolator() {
            return this.positionXInterpolator;
        }

        public int hashCode() {
            return this.contentAfterFadeInInterpolator.hashCode() + ((this.contentBeforeFadeOutInterpolator.hashCode() + ((this.positionXInterpolator.hashCode() + (this.positionInterpolator.hashCode() * 31)) * 31)) * 31);
        }

        public String toString() {
            return "Interpolators(positionInterpolator=" + this.positionInterpolator + ", positionXInterpolator=" + this.positionXInterpolator + ", contentBeforeFadeOutInterpolator=" + this.contentBeforeFadeOutInterpolator + ", contentAfterFadeInInterpolator=" + this.contentAfterFadeInInterpolator + ")";
        }

        public /* synthetic */ Interpolators(Interpolator interpolator, Interpolator interpolator2, Interpolator interpolator3, Interpolator interpolator4, int i6, f fVar) {
            this(interpolator, (i6 & 2) != 0 ? interpolator : interpolator2, interpolator3, interpolator4);
        }
    }
}
