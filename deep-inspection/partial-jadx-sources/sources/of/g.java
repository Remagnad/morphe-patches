package of;

import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19064e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeletePageLayout f19065h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f19066i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(DeletePageLayout deletePageLayout, WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19065h = deletePageLayout;
        this.f19066i = workspaceFastRecyclerViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f19065h, this.f19066i, continuation);
        gVar.f19064e = ((Number) obj).intValue();
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f19064e;
        DeletePageLayout deletePageLayout = this.f19065h;
        WorkspaceViewModel viewModel = deletePageLayout.getViewModel();
        int iS = (viewModel == null || !viewModel.a0().isStartedPageReordering()) ? -1 : ((jf.q) viewModel.f7588j).s(viewModel.a0().getFromRank(), false);
        deletePageLayout.f7453n = iS;
        if (iS == -1) {
            deletePageLayout.f7453n = ((jf.q) this.f19066i.f7539h).s(i6, false);
        }
        DeletePageLayout.h(deletePageLayout, 2);
        return mm.n.f17980a;
    }
}
