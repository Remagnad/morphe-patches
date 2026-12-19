package com.honeyspace.gesture.inputconsumer;

import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: loaded from: classes.dex */
public final class InputConsumer$inputConsumerScope$2 extends k implements um.a {
    final /* synthetic */ InputConsumer this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InputConsumer$inputConsumerScope$2(InputConsumer inputConsumer) {
        super(0);
        this.this$0 = inputConsumer;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final CoroutineScope mo181invoke() {
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getMain().getImmediate()));
        this.this$0.repeatOnFinish(new InputConsumer$inputConsumerScope$2$1$1(CoroutineScope));
        return CoroutineScope;
    }
}
