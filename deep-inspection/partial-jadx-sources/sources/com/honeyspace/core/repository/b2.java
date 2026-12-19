package com.honeyspace.core.repository;

import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5853e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f2 f5854h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PostPositionFrontHomeData f5855i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b2(f2 f2Var, PostPositionFrontHomeData postPositionFrontHomeData, Continuation continuation) {
        super(2, continuation);
        this.f5854h = f2Var;
        this.f5855i = postPositionFrontHomeData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b2(this.f5854h, this.f5855i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5853e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.x xVarR = this.f5854h.a().r();
            this.f5853e = 1;
            xVarR.getClass();
            if (gi.k.w(xVarR.f24900a, new w8.s(xVarR, this.f5855i, 0), this) == coroutine_suspended) {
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
