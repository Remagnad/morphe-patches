package com.honeyspace.transition.anim;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Outline;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewOutlineProvider;
import gi.k;
import y0.g1;

/* JADX INFO: loaded from: classes.dex */
public abstract class RevealOutlineAnimation extends ViewOutlineProvider {
    private Rect outline = new Rect();
    private float outlineRadius;

    public static /* synthetic */ ValueAnimator createRevealAnimator$default(RevealOutlineAnimation revealOutlineAnimation, View view, boolean z2, float f10, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: createRevealAnimator");
        }
        if ((i6 & 4) != 0) {
            f10 = 0.0f;
        }
        return revealOutlineAnimation.createRevealAnimator(view, z2, f10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createRevealAnimator$lambda$0(RevealOutlineAnimation revealOutlineAnimation, View view, ValueAnimator valueAnimator) {
        k.m(revealOutlineAnimation, "this$0");
        k.m(view, "$revealView");
        k.m(valueAnimator, "v");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        revealOutlineAnimation.setProgress(((Float) animatedValue).floatValue());
        view.invalidateOutline();
    }

    public final ValueAnimator createRevealAnimator(final View view, boolean z2, float f10) {
        k.m(view, "revealView");
        ValueAnimator valueAnimatorOfFloat = z2 ? ValueAnimator.ofFloat(1.0f - f10, 0.0f) : ValueAnimator.ofFloat(f10, 1.0f);
        final float elevation = view.getElevation();
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.anim.RevealOutlineAnimation.createRevealAnimator.1
            private boolean isClippedToOutline;
            private ViewOutlineProvider oldOutlineProvider;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                view.setOutlineProvider(this.oldOutlineProvider);
                view.setClipToOutline(this.isClippedToOutline);
                if (this.shouldRemoveElevationDuringAnimation()) {
                    view.setTranslationZ(0.0f);
                }
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                this.isClippedToOutline = view.getClipToOutline();
                this.oldOutlineProvider = view.getOutlineProvider();
                view.setOutlineProvider(this);
                view.setClipToOutline(true);
                if (this.shouldRemoveElevationDuringAnimation()) {
                    view.setTranslationZ(-elevation);
                }
            }
        });
        valueAnimatorOfFloat.addUpdateListener(new g1(3, this, view));
        return valueAnimatorOfFloat;
    }

    public final Rect getOutline() {
        return this.outline;
    }

    public final float getOutlineRadius() {
        return this.outlineRadius;
    }

    public final void setOutline(Rect rect) {
        k.m(rect, "<set-?>");
        this.outline = rect;
    }

    public final void setOutlineRadius(float f10) {
        this.outlineRadius = f10;
    }

    public abstract void setProgress(float f10);

    public abstract boolean shouldRemoveElevationDuringAnimation();

    @Override // android.view.ViewOutlineProvider
    public void getOutline(View view, Outline outline) {
        k.m(view, "v");
        k.m(outline, "outline");
        outline.setRoundRect(this.outline, this.outlineRadius);
    }

    public final void getOutline(Rect rect) {
        k.m(rect, "out");
        rect.set(this.outline);
    }
}
