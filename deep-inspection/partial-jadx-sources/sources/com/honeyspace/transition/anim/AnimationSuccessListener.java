package com.honeyspace.transition.anim;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class AnimationSuccessListener extends AnimatorListenerAdapter {
    private boolean cancelled;

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
        k.m(animator, "animation");
        this.cancelled = true;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        k.m(animator, "animation");
        if (this.cancelled) {
            return;
        }
        onAnimationSuccess(animator);
    }

    public abstract void onAnimationSuccess(Animator animator);
}
