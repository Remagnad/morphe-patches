package of;

import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class k3 extends kotlin.jvm.internal.a implements um.c {
    public k3(b5 b5Var) {
        super(1, b5Var, b5.class, "addEmptyPages", "addEmptyPages(I)Lkotlin/Unit;", 8);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int iIntValue = ((Number) obj).intValue();
        WorkspaceFastRecyclerView workspaceFastRecyclerView = ((b5) this.receiver).H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
        if (adapter != null) {
            for (int i6 = 0; i6 < iIntValue; i6++) {
                adapter.bindViewHolder(FastRecyclerView.createViewHolder$default(workspaceFastRecyclerView, i6, false, 2, null), i6);
            }
        }
        return mm.n.f17980a;
    }
}
