package com.honeyspace.core.repository;

import com.honeyspace.sdk.database.entity.DenyIconData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5995e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f5996h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DenyIconData f5997i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(o oVar, DenyIconData denyIconData, Continuation continuation) {
        super(2, continuation);
        this.f5996h = oVar;
        this.f5997i = denyIconData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f5996h, this.f5997i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5995e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.h hVarR = this.f5996h.f6033e.r();
            this.f5995e = 1;
            if (gi.k.w((f3.d0) hVarR.f24854h, new w8.g(0, hVarR, this.f5997i), this) == coroutine_suspended) {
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
