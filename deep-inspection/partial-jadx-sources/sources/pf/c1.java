package pf;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20034e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20035h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(WorkspaceViewModel workspaceViewModel, lf.i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f20034e = workspaceViewModel;
        this.f20035h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c1(this.f20034e, this.f20035h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c1 c1Var = (c1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        c1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceViewModel workspaceViewModel = this.f20034e;
        lf.i0 i0Var = this.f20035h;
        workspaceViewModel.L0(i0Var);
        workspaceViewModel.f7578e0.remove(i0Var);
        ((jf.q) workspaceViewModel.f7588j).i(i0Var, "shortcut changed");
        return mm.n.f17980a;
    }
}
