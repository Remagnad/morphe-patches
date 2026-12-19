package com.honeyspace.ui.common.util;

import com.honeyspace.common.Rune;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.util.TaskbarUtil$searcleEnabled$1", f = "TaskbarUtil.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class TaskbarUtil$searcleEnabled$1 extends SuspendLambda implements um.f {
    /* synthetic */ Object L$0;
    /* synthetic */ Object L$1;
    int label;

    public TaskbarUtil$searcleEnabled$1(Continuation<? super TaskbarUtil$searcleEnabled$1> continuation) {
        super(3, continuation);
    }

    @Override // um.f
    public final Object invoke(Integer num, Integer num2, Continuation<? super Boolean> continuation) {
        TaskbarUtil$searcleEnabled$1 taskbarUtil$searcleEnabled$1 = new TaskbarUtil$searcleEnabled$1(continuation);
        taskbarUtil$searcleEnabled$1.L$0 = num;
        taskbarUtil$searcleEnabled$1.L$1 = num2;
        return taskbarUtil$searcleEnabled$1.invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002e  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        Integer num = (Integer) this.L$0;
        Integer num2 = (Integer) this.L$1;
        if (!Rune.Companion.getSUPPORT_SEARCLE() || num == null) {
            z2 = false;
        } else {
            z2 = true;
            if (num.intValue() != 1 || (num2 != null && num2.intValue() == 0)) {
                z2 = false;
            }
        }
        return Boxing.boxBoolean(z2);
    }
}
