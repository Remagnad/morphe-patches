package of;

import android.graphics.Point;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19264e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19265h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19265h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s4 s4Var = new s4(this.f19265h, continuation);
        s4Var.f19264e = obj;
        return s4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s4 s4Var = (s4) create((String) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        s4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f19264e;
        int i6 = 0;
        boolean zH0 = dn.n.h0(str, "x", false);
        b5 b5Var = this.f19265h;
        if (zH0) {
            b5Var.getClass();
            List listD0 = dn.n.D0(str, new String[]{"x"});
            Point point = new Point(Integer.parseInt((String) listD0.get(0)), Integer.parseInt((String) listD0.get(1)));
            WorkspaceViewModel workspaceViewModelK = b5Var.k();
            workspaceViewModelK.getClass();
            if (gi.k.d(point, workspaceViewModelK.D1.getValue())) {
                LogTagBuildersKt.info(b5Var, "Grid is identical thus skip grid change actions");
            } else {
                WorkspaceViewModel workspaceViewModelK2 = b5Var.k();
                workspaceViewModelK2.getClass();
                workspaceViewModelK2.f7587i1 = new pf.e0(i6, workspaceViewModelK2, point);
                workspaceViewModelK2.f7580f1.set(1);
            }
        } else if (gi.k.d(str, SharedDataConstants.SAVE_GRID_CHANGE)) {
            b5Var.k().H0();
            WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
            if (workspaceFastRecyclerView == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView.updateSyncOnGuideAfterPagedAdded();
        } else if (gi.k.d(str, SharedDataConstants.CANCEL_GRID_CHANGE)) {
            b5Var.k().h1 = true;
            b5Var.k().Q0();
        }
        return mm.n.f17980a;
    }
}
