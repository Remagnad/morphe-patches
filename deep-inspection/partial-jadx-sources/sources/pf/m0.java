package pf;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20175e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f20176h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f20177i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(WorkspaceViewModel workspaceViewModel, int i6, List list, Continuation continuation) {
        super(2, continuation);
        this.f20175e = workspaceViewModel;
        this.f20176h = i6;
        this.f20177i = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m0(this.f20175e, this.f20176h, this.f20177i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m0 m0Var = (m0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        m0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceViewModel workspaceViewModel = this.f20175e;
        lf.i0 i0VarH0 = workspaceViewModel.h0(this.f20176h);
        if (i0VarH0 != null) {
            LogTagBuildersKt.info(workspaceViewModel, "createFolderByDrop targetItem=" + i0VarH0);
            mf.b bVar = workspaceViewModel.f7588j;
            int iQ = ((jf.q) bVar).q();
            lf.d0 d0VarI = WorkspaceViewModel.i(workspaceViewModel, iQ, i0VarH0.c(), i0VarH0.d(), i0VarH0.e());
            ((jf.q) bVar).E(i0VarH0, iQ, 0, ContainerType.FOLDER);
            ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
            observableArrayList.remove(i0VarH0);
            Iterator it = this.f20177i.iterator();
            while (it.hasNext()) {
                lf.i0 i0VarH1 = workspaceViewModel.h0(((DragItem) it.next()).getItem().getId());
                if (i0VarH1 != null) {
                    LogTagBuildersKt.info(workspaceViewModel, "createFolderByDrop dragItem=" + i0VarH1);
                    observableArrayList.remove(i0VarH1);
                }
            }
            observableArrayList.add(d0VarI);
        }
        return mm.n.f17980a;
    }
}
