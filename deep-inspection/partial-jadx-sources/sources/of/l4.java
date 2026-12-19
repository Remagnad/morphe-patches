package of;

import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19162e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19162e = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l4(this.f19162e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l4 l4Var = (l4) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        b5 b5Var = this.f19162e;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(4);
        }
        b5Var.h().updateIndicatorAccessibility(4);
        return mm.n.f17980a;
    }
}
