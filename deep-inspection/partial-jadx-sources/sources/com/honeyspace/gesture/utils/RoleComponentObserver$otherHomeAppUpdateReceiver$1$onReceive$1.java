package com.honeyspace.gesture.utils;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.utils.RoleComponentObserver$otherHomeAppUpdateReceiver$1$onReceive$1", f = "RoleComponentObserver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class RoleComponentObserver$otherHomeAppUpdateReceiver$1$onReceive$1 extends SuspendLambda implements e {
    int label;
    final /* synthetic */ RoleComponentObserver this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RoleComponentObserver$otherHomeAppUpdateReceiver$1$onReceive$1(RoleComponentObserver roleComponentObserver, Continuation<? super RoleComponentObserver$otherHomeAppUpdateReceiver$1$onReceive$1> continuation) {
        super(2, continuation);
        this.this$0 = roleComponentObserver;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new RoleComponentObserver$otherHomeAppUpdateReceiver$1$onReceive$1(this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        LogTagBuildersKt.info(this.this$0, "package changed");
        this.this$0.updateRoleComponents();
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((RoleComponentObserver$otherHomeAppUpdateReceiver$1$onReceive$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
