package com.honeyspace.core.repository;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class y1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f6190e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f2 f6191h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f6192i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y1(f2 f2Var, String str, Continuation continuation) {
        super(2, continuation);
        this.f6191h = f2Var;
        this.f6192i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y1(this.f6191h, this.f6192i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f6190e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.x xVarR = this.f6191h.a().r();
            this.f6190e = 1;
            xVarR.getClass();
            if (gi.k.w(xVarR.f24900a, new w8.t(xVarR, this.f6192i, 1), this) == coroutine_suspended) {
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
