package com.honeyspace.common.utils;

import com.honeyspace.common.performance.PerformancePolicy;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.common.utils.TaskChangerSource$2$2", f = "TaskChangerSource.kt", i = {0, 0}, l = {77, 78}, m = "emit", n = {"this", PerformancePolicy.ENABLED}, s = {"L$0", "Z$0"})
public final class TaskChangerSource$2$2$emit$1 extends ContinuationImpl {
    Object L$0;
    boolean Z$0;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ TaskChangerSource.AnonymousClass2.C00132<T> this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public TaskChangerSource$2$2$emit$1(TaskChangerSource.AnonymousClass2.C00132<? super T> c00132, Continuation<? super TaskChangerSource$2$2$emit$1> continuation) {
        super(continuation);
        this.this$0 = c00132;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    /*  JADX ERROR: JadxRuntimeException in pass: ModVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't change immutable type kotlin.coroutines.Continuation to com.honeyspace.common.utils.TaskChangerSource$2$2$emit$1 for r1v2 'this'  kotlin.coroutines.Continuation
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
            com.honeyspace.common.utils.TaskChangerSource$2$2<T> r2 = r1.this$0
            r0 = 0
            java.lang.Object r1 = r2.emit(r0, r1)
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.common.utils.TaskChangerSource$2$2$emit$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
