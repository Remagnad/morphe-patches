package com.honeyspace.gesture.inputconsumer;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$startCollect$1$1", f = "OtherActivityInputConsumer.kt", i = {0, 0}, l = {198}, m = "emit", n = {"this", "it"}, s = {"L$0", "L$1"})
public final class OtherActivityInputConsumer$startCollect$1$1$emit$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ OtherActivityInputConsumer.C01601.C00191<T> this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public OtherActivityInputConsumer$startCollect$1$1$emit$1(OtherActivityInputConsumer.C01601.C00191<? super T> c00191, Continuation<? super OtherActivityInputConsumer$startCollect$1$1$emit$1> continuation) {
        super(continuation);
        this.this$0 = c00191;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    /*  JADX ERROR: JadxRuntimeException in pass: ModVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't change immutable type kotlin.coroutines.Continuation to com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$startCollect$1$1$emit$1 for r1v2 'this'  kotlin.coroutines.Continuation
        	at jadx.core.dex.instructions.args.SSAVar.setType(SSAVar.java:114)
        	at jadx.core.dex.instructions.args.RegisterArg.setType(RegisterArg.java:52)
        	at jadx.core.dex.visitors.ModVisitor.removeCheckCast(ModVisitor.java:417)
        	at jadx.core.dex.visitors.ModVisitor.replaceStep(ModVisitor.java:152)
        	at jadx.core.dex.visitors.ModVisitor.visit(ModVisitor.java:96)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r2) {
        /*
            r1 = this;
            r1.result = r2
            int r2 = r1.label
            r0 = -2147483648(0xffffffff80000000, float:-0.0)
            r2 = r2 | r0
            r1.label = r2
            com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$startCollect$1$1<T> r2 = r1.this$0
            r0 = 0
            java.lang.Object r1 = r2.emit(r0, r1)
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$startCollect$1$1$emit$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
