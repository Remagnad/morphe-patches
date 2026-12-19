package com.honeyspace.transition.anim;

import androidx.dynamicanimation.animation.h;
import androidx.dynamicanimation.animation.k;

/* JADX INFO: loaded from: classes.dex */
public final class RectFAnimation$springAnimation$3$1 implements h {
    final /* synthetic */ um.a $onEnd;

    public RectFAnimation$springAnimation$3$1(um.a aVar) {
        this.$onEnd = aVar;
    }

    @Override // androidx.dynamicanimation.animation.h
    public final void onAnimationEnd(k kVar, boolean z2, float f10, float f11) {
        this.$onEnd.mo181invoke();
    }
}
