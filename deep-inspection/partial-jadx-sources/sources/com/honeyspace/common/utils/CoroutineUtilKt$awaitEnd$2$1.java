package com.honeyspace.common.utils;

import android.animation.Animator;
import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class CoroutineUtilKt$awaitEnd$2$1 extends k implements c {
    final /* synthetic */ Animator $this_awaitEnd;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CoroutineUtilKt$awaitEnd$2$1(Animator animator) {
        super(1);
        this.$this_awaitEnd = animator;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    public final void invoke(Throwable th2) {
        this.$this_awaitEnd.cancel();
    }
}
