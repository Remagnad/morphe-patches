package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f20260e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20261h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.h0 f20262i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(boolean z2, WorkspaceViewModel workspaceViewModel, lf.h0 h0Var, Continuation continuation) {
        super(2, continuation);
        this.f20260e = z2;
        this.f20261h = workspaceViewModel;
        this.f20262i = h0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t0(this.f20260e, this.f20261h, this.f20262i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t0 t0Var = (t0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f20260e;
        lf.h0 h0Var = this.f20262i;
        WorkspaceViewModel workspaceViewModel = this.f20261h;
        if (z2) {
            ((jf.q) workspaceViewModel.f7588j).v(h0Var);
        } else {
            ((jf.q) workspaceViewModel.f7588j).D(h0Var);
        }
        LogTagBuildersKt.info(workspaceViewModel, "createWidgetItem, " + h0Var);
        return mm.n.f17980a;
    }
}
