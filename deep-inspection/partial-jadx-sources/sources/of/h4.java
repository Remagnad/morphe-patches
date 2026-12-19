package of;

import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19092e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19093h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19093h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h4 h4Var = new h4(this.f19093h, continuation);
        h4Var.f19092e = obj;
        return h4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h4 h4Var = (h4) create((lf.i0) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        lf.i0 i0Var = (lf.i0) this.f19092e;
        b5 b5Var = this.f19093h;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
        if (workspaceFastRecyclerView != null) {
            workspaceFastRecyclerView.snapToPage(b5Var.k().Z(i0Var.c()), 0);
            return mm.n.f17980a;
        }
        gi.k.Z("workspaceFastRecyclerView");
        throw null;
    }
}
