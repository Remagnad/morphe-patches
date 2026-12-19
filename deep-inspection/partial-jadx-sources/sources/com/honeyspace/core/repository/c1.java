package com.honeyspace.core.repository;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5871e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f5872h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ d1 f5873i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(d1 d1Var, Continuation continuation) {
        super(2, continuation);
        this.f5873i = d1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c1 c1Var = new c1(this.f5873i, continuation);
        c1Var.f5872h = obj;
        return c1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c1) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5871e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f5872h;
            d1 d1Var = this.f5873i;
            b1 b1Var = new b1(producerScope, d1Var);
            d1Var.f5885e.getContentResolver().registerContentObserver(d1.f5881t, true, b1Var);
            d1Var.f5885e.getContentResolver().registerContentObserver(d1.f5882u, true, b1Var);
            i1.a aVar = new i1.a(4, d1Var, b1Var);
            this.f5871e = 1;
            if (ProduceKt.awaitClose(producerScope, aVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
