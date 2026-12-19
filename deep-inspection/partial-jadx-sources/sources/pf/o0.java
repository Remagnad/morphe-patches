package pf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f20206e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20207h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.b0 f20208i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(boolean z2, WorkspaceViewModel workspaceViewModel, lf.b0 b0Var, Continuation continuation) {
        super(2, continuation);
        this.f20206e = z2;
        this.f20207h = workspaceViewModel;
        this.f20208i = b0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o0(this.f20206e, this.f20207h, this.f20208i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o0 o0Var = (o0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        o0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f20206e;
        lf.b0 b0Var = this.f20208i;
        WorkspaceViewModel workspaceViewModel = this.f20207h;
        if (z2) {
            ((jf.q) workspaceViewModel.f7588j).v(b0Var);
        } else {
            ((jf.q) workspaceViewModel.f7588j).D(b0Var);
        }
        LogTagBuildersKt.info(workspaceViewModel, "createNewItem, " + b0Var + ", insert = " + z2);
        return mm.n.f17980a;
    }
}
