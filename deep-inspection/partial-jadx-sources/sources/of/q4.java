package of;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19238e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19239h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19239h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q4 q4Var = new q4(this.f19239h, continuation);
        q4Var.f19238e = obj;
        return q4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q4 q4Var = (q4) create((List) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        q4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19239h.k().B0("RemoveFromHome Event", (List) this.f19238e);
        return mm.n.f17980a;
    }
}
