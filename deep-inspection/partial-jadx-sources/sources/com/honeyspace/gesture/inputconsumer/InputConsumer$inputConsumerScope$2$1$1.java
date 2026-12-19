package com.honeyspace.gesture.inputconsumer;

import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class InputConsumer$inputConsumerScope$2$1$1 extends k implements um.c {
    final /* synthetic */ CoroutineScope $this_apply;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InputConsumer$inputConsumerScope$2$1$1(CoroutineScope coroutineScope) {
        super(1);
        this.$this_apply = coroutineScope;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((InputConsumer) obj);
        return n.f17980a;
    }

    public final void invoke(InputConsumer inputConsumer) {
        gi.k.m(inputConsumer, "it");
        CoroutineScopeKt.cancel$default(this.$this_apply, null, 1, null);
    }
}
