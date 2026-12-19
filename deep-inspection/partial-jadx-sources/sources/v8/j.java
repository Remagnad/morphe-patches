package v8;

import android.content.Intent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24319e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f24320h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f24320h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f24320h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((Intent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x004c A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        MutableSharedFlow mutableSharedFlow;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24319e;
        mm.n nVar = mm.n.f17980a;
        i0 i0Var = this.f24320h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else if (i6 == 2) {
                uh.a.l0(obj);
                mutableSharedFlow = i0Var.f24311r;
                this.f24319e = 3;
                if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar;
        }
        uh.a.l0(obj);
        this.f24319e = 1;
        if (DelayKt.delay(100L, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        this.f24319e = 2;
        if (i0Var.p("changing locale", this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        mutableSharedFlow = i0Var.f24311r;
        this.f24319e = 3;
        if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return nVar;
    }
}
