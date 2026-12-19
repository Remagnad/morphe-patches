package com.honeyspace.core.repository;

import android.app.ActivityManager;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes.dex */
public final class z0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f6195e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ActivityManager f6196h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ d1 f6197i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z0(ActivityManager activityManager, d1 d1Var, Continuation continuation) {
        super(2, continuation);
        this.f6196h = activityManager;
        this.f6197i = d1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z0(this.f6196h, this.f6197i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f6195e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f6195e = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        this.f6196h.semForceStopPackage(this.f6197i.f5885e.getPackageName());
        return mm.n.f17980a;
    }
}
