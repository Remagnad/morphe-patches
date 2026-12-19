package of;

import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f19099e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i1(WorkspaceFastRecyclerView workspaceFastRecyclerView) {
        super(1);
        this.f19099e = workspaceFastRecyclerView;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        FastRecyclerViewModel.PageMoveInfo pageMoveInfo = (FastRecyclerViewModel.PageMoveInfo) obj;
        int pageRank = pageMoveInfo.getPageRank();
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19099e;
        if (pageRank == -1) {
            workspaceFastRecyclerView.getViewModel().O0();
        } else {
            if (pageMoveInfo.getAnimationDuration() > 0) {
                workspaceFastRecyclerView.snapToPage(pageMoveInfo.getPageRank(), pageMoveInfo.getAnimationDuration());
            } else {
                workspaceFastRecyclerView.snapToPage(pageMoveInfo.getPageRank());
            }
            workspaceFastRecyclerView.insertNavigatePageEventLog(true);
        }
        return mm.n.f17980a;
    }
}
