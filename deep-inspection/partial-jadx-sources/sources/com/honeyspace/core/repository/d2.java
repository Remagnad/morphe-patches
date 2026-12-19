package com.honeyspace.core.repository;

import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class d2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5898e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f2 f5899h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PostPositionAppsData f5900i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d2(f2 f2Var, PostPositionAppsData postPositionAppsData, Continuation continuation) {
        super(2, continuation);
        this.f5899h = f2Var;
        this.f5900i = postPositionAppsData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d2(this.f5899h, this.f5900i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5898e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.x xVarR = this.f5899h.a().r();
            this.f5898e = 1;
            xVarR.getClass();
            if (gi.k.w(xVarR.f24900a, new w8.q(xVarR, this.f5900i, 1), this) == coroutine_suspended) {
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
