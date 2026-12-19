package ka;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class o1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16318e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ boolean f16319h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ y1 f16320i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16320i = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o1 o1Var = new o1(this.f16320i, continuation);
        o1Var.f16319h = ((Boolean) obj).booleanValue();
        return o1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o1) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16318e;
        if (i6 == 0) {
            uh.a.l0(obj);
            boolean z3 = this.f16319h;
            this.f16319h = z3;
            this.f16318e = 1;
            if (DelayKt.delay(200L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            z2 = z3;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            z2 = this.f16319h;
            uh.a.l0(obj);
        }
        y1 y1Var = this.f16320i;
        y1Var.f16418p.b(z2);
        y1Var.h().J0.setValue(Boolean.valueOf(z2));
        if (z2) {
            y1Var.h().z0();
        } else {
            y1Var.h().R();
            y1.b(y1Var, false);
            y1.d(y1Var);
            y1Var.h().U0 = false;
            y1Var.n("Personal");
        }
        y1Var.h().H0(y1Var.getContext());
        return mm.n.f17980a;
    }
}
