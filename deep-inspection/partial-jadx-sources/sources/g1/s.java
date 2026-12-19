package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11532e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11533h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k0 f11534i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(k0 k0Var, Continuation continuation) {
        super(2, continuation);
        this.f11534i = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f11534i, continuation);
        sVar.f11533h = obj;
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((p) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0065  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objF;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11532e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            p pVar = (p) this.f11533h;
            boolean z2 = pVar instanceof n;
            k0 k0Var = this.f11534i;
            if (z2) {
                n nVar2 = (n) pVar;
                this.f11532e = 1;
                l0 l0Var = (l0) k0Var.f11505h.getValue();
                if (l0Var instanceof c) {
                    objF = nVar;
                } else if (!(l0Var instanceof j)) {
                    if (gi.k.d(l0Var, m0.f11515a)) {
                        objF = k0Var.f(this);
                        if (objF != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        }
                    } else if (l0Var instanceof i) {
                        throw new IllegalStateException("Can't read in final state.".toString());
                    }
                    objF = nVar;
                } else if (l0Var != nVar2.f11516a || (objF = k0Var.f(this)) != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    objF = nVar;
                }
                if (objF == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (pVar instanceof o) {
                this.f11532e = 2;
                if (k0.b(k0Var, (o) pVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1 && i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
