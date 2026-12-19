package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f20237e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20238h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.e0 f20239i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(boolean z2, WorkspaceViewModel workspaceViewModel, lf.e0 e0Var, Continuation continuation) {
        super(2, continuation);
        this.f20237e = z2;
        this.f20238h = workspaceViewModel;
        this.f20239i = e0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q0(this.f20237e, this.f20238h, this.f20239i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q0 q0Var = (q0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        q0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f20237e;
        lf.e0 e0Var = this.f20239i;
        WorkspaceViewModel workspaceViewModel = this.f20238h;
        if (z2) {
            ((jf.q) workspaceViewModel.f7588j).v(e0Var);
        } else {
            ((jf.q) workspaceViewModel.f7588j).D(e0Var);
        }
        LogTagBuildersKt.info(workspaceViewModel, "createNewItem, " + e0Var + ", insert = " + z2);
        return mm.n.f17980a;
    }
}
