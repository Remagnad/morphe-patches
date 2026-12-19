package pf;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20231e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20232h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20233i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20233i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p1 p1Var = new p1(this.f20233i, continuation);
        p1Var.f20232h = obj;
        return p1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p1) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20231e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.f20232h;
            WorkspaceViewModel workspaceViewModel = this.f20233i;
            if (!((Boolean) workspaceViewModel.f7584h0.getValue()).booleanValue()) {
                HoneyState honeyStateN = workspaceViewModel.N();
                if (!(honeyStateN instanceof HomeScreen.Edit ? true : gi.k.d(honeyStateN, HomeScreen.Drag.INSTANCE) ? true : gi.k.d(honeyStateN, HomeScreen.Grid.INSTANCE))) {
                    this.f20231e = 1;
                    if (WorkspaceViewModel.g(packageOperation, workspaceViewModel, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            workspaceViewModel.f7591k.pendingPackageOperation(packageOperation);
            return nVar;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        return nVar;
    }
}
