package com.android.systemui.util;

import androidx.core.animation.Animator;
import gi.k;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class AnimatorExtensionsKt$addListener$listener$1 implements Animator.AnimatorListener {
    final /* synthetic */ c $onCancel;
    final /* synthetic */ c $onEnd;
    final /* synthetic */ c $onRepeat;
    final /* synthetic */ c $onStart;

    public AnimatorExtensionsKt$addListener$listener$1(c cVar, c cVar2, c cVar3, c cVar4) {
        this.$onRepeat = cVar;
        this.$onEnd = cVar2;
        this.$onCancel = cVar3;
        this.$onStart = cVar4;
    }

    public void onAnimationCancel(Animator animator) {
        k.m(animator, "animator");
        this.$onCancel.invoke(animator);
    }

    public void onAnimationEnd(Animator animator) {
        k.m(animator, "animator");
        this.$onEnd.invoke(animator);
    }

    public void onAnimationRepeat(Animator animator) {
        k.m(animator, "animator");
        this.$onRepeat.invoke(animator);
    }

    public void onAnimationStart(Animator animator) {
        k.m(animator, "animator");
        this.$onStart.invoke(animator);
    }
}
