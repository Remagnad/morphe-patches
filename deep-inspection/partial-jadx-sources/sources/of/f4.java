package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19062e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19063h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19063h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f4 f4Var = new f4(this.f19063h, continuation);
        f4Var.f19062e = obj;
        return f4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f4 f4Var = (f4) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "receive InvalidateWorkspace, " + ((mm.n) this.f19062e);
        b5 b5Var = this.f19063h;
        LogTagBuildersKt.info(b5Var, str);
        WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
        if (workspaceFastRecyclerView != null) {
            workspaceFastRecyclerView.invalidate();
            return mm.n.f17980a;
        }
        gi.k.Z("workspaceFastRecyclerView");
        throw null;
    }
}
