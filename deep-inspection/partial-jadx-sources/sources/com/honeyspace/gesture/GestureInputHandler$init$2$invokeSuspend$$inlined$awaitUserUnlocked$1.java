package com.honeyspace.gesture;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.common.utils.UserUnlockSource$awaitUserUnlocked$2", f = "UserUnlockSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class GestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1 extends SuspendLambda implements e {
    /* synthetic */ boolean Z$0;
    int label;

    public GestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1(Continuation continuation) {
        super(2, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        GestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1 gestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1 = new GestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1(continuation);
        gestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1.Z$0 = ((Boolean) obj).booleanValue();
        return gestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1;
    }

    @Override // um.e
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        return invoke(((Boolean) obj).booleanValue(), (Continuation<? super Boolean>) obj2);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        return Boxing.boxBoolean(this.Z$0);
    }

    public final Object invoke(boolean z2, Continuation<? super Boolean> continuation) {
        return ((GestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1) create(Boolean.valueOf(z2), continuation)).invokeSuspend(n.f17980a);
    }
}
