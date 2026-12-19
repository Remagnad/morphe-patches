package com.honeyspace.core.repository;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class j2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i2 f5992e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5993h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l2 f5994i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j2(l2 l2Var, Continuation continuation) {
        super(2, continuation);
        this.f5994i = l2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j2(this.f5994i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        i2 i2Var;
        i2 i2Var2;
        i2 i2Var3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5993h;
        l2 l2Var = this.f5994i;
        if (i6 == 0) {
            uh.a.l0(obj);
            i2Var = new i2(l2Var);
            try {
                l2Var.f6010i.y(i2Var);
                MutableSharedFlow mutableSharedFlow = l2Var.f6013l;
                Long lBoxLong = Boxing.boxLong(System.currentTimeMillis());
                this.f5992e = i2Var;
                this.f5993h = 1;
                if (mutableSharedFlow.emit(lBoxLong, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } catch (Throwable th2) {
                th = th2;
                i2Var2 = i2Var;
                l2Var.f6010i.F(i2Var2);
                throw th;
            }
        } else {
            if (i6 != 1) {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                i2Var3 = this.f5992e;
                try {
                    uh.a.l0(obj);
                    throw new androidx.fragment.app.y();
                } catch (Throwable th3) {
                    i2Var2 = i2Var3;
                    th = th3;
                    l2Var.f6010i.F(i2Var2);
                    throw th;
                }
            }
            i2Var2 = this.f5992e;
            try {
                uh.a.l0(obj);
                i2Var = i2Var2;
            } catch (Throwable th4) {
                th = th4;
                l2Var.f6010i.F(i2Var2);
                throw th;
            }
        }
        this.f5992e = i2Var;
        this.f5993h = 2;
        if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        i2Var3 = i2Var;
        throw new androidx.fragment.app.y();
    }
}
