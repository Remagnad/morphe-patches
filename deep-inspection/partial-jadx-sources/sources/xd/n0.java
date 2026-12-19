package xd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25548e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25549h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25549h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n0(this.f25549h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25548e;
        if (i6 == 0) {
            uh.a.l0(obj);
            r0 r0Var = this.f25549h;
            k kVar = r0Var.taskbarEventHandler;
            if (kVar == null) {
                gi.k.Z("taskbarEventHandler");
                throw null;
            }
            m0 m0Var = new m0(r0Var);
            this.f25548e = 1;
            if (kVar.f25530i.collect(m0Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}
