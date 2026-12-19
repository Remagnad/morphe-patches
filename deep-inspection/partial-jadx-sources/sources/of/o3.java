package of;

import android.graphics.Point;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19213e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19214h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19214h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o3 o3Var = new o3(this.f19214h, continuation);
        o3Var.f19213e = obj;
        return o3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o3 o3Var = (o3) create((HomeUpDataSource.WorkspaceGrid) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        o3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.WorkspaceGrid workspaceGrid = (HomeUpDataSource.WorkspaceGrid) this.f19213e;
        b5 b5Var = this.f19214h;
        LogTagBuildersKt.info(b5Var, "workspace grid changed by homeup : " + workspaceGrid);
        int i6 = 0;
        if (gi.k.d(workspaceGrid.getGrid(), b5Var.k().D1.getValue())) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
            if (workspaceFastRecyclerView == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            int i10 = WorkspaceFastRecyclerView.f7525r;
            workspaceFastRecyclerView.s(false);
        } else {
            b5Var.k().M0();
            WorkspaceViewModel workspaceViewModelK = b5Var.k();
            Point grid = workspaceGrid.getGrid();
            workspaceViewModelK.getClass();
            gi.k.m(grid, "newLayoutStyle");
            workspaceViewModelK.f7587i1 = new pf.e0(i6, workspaceViewModelK, grid);
            workspaceViewModelK.f7580f1.set(1);
            um.a aVar = b5Var.k().f7587i1;
            if (aVar != null) {
                aVar.mo181invoke();
            }
            b5Var.k().H0();
            WorkspaceFastRecyclerView workspaceFastRecyclerView2 = b5Var.H;
            if (workspaceFastRecyclerView2 == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView2.updateSyncOnGuideAfterPagedAdded();
        }
        return mm.n.f17980a;
    }
}
