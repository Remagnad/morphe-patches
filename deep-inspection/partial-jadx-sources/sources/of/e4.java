package of;

import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19027e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19027e = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e4(this.f19027e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e4 e4Var = (e4) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19027e.H;
        if (workspaceFastRecyclerView != null) {
            workspaceFastRecyclerView.s(true);
            return mm.n.f17980a;
        }
        gi.k.Z("workspaceFastRecyclerView");
        throw null;
    }
}
