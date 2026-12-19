package com.honeyspace.common.utils;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.common.utils.ViewExtensionKt$invokeLayoutFinished$1$newJob$1", f = "ViewExtension.kt", i = {}, l = {149}, m = "invokeSuspend", n = {}, s = {})
public final class ViewExtensionKt$invokeLayoutFinished$1$newJob$1 extends SuspendLambda implements e {
    final /* synthetic */ um.a $handler;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ViewExtensionKt$invokeLayoutFinished$1$newJob$1(um.a aVar, Continuation<? super ViewExtensionKt$invokeLayoutFinished$1$newJob$1> continuation) {
        super(2, continuation);
        this.$handler = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ViewExtensionKt$invokeLayoutFinished$1$newJob$1(this.$handler, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.label = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        Log.i(ViewExtensionKt.TAG, "invokeLayoutFinished time elapsed");
        this.$handler.mo181invoke();
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ViewExtensionKt$invokeLayoutFinished$1$newJob$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
