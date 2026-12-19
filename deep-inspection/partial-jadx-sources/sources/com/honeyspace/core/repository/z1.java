package com.honeyspace.core.repository;

import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class z1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f6198e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f2 f6199h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PostPositionHomeData f6200i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z1(f2 f2Var, PostPositionHomeData postPositionHomeData, Continuation continuation) {
        super(2, continuation);
        this.f6199h = f2Var;
        this.f6200i = postPositionHomeData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z1(this.f6199h, this.f6200i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f6198e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.x xVarR = this.f6199h.a().r();
            this.f6198e = 1;
            xVarR.getClass();
            if (gi.k.w(xVarR.f24900a, new w8.r(xVarR, this.f6200i, 0), this) == coroutine_suspended) {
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
