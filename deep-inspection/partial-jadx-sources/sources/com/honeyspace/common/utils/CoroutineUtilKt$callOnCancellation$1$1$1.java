package com.honeyspace.common.utils;

import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class CoroutineUtilKt$callOnCancellation$1$1$1 extends k implements c {
    final /* synthetic */ um.a $handler;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CoroutineUtilKt$callOnCancellation$1$1$1(um.a aVar) {
        super(1);
        this.$handler = aVar;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    public final void invoke(Throwable th2) {
        this.$handler.mo181invoke();
    }
}
