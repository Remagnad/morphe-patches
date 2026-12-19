package of;

import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class z2 extends kotlin.jvm.internal.j implements um.f {
    public z2(Object obj) {
        super(3, obj, b5.class, "createResizableFrameForExternalWidget", "createResizableFrameForExternalWidget(IIJ)V");
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        final int iIntValue = ((Number) obj).intValue();
        final int iIntValue2 = ((Number) obj2).intValue();
        long jLongValue = ((Number) obj3).longValue();
        final WorkspaceFastRecyclerView workspaceFastRecyclerView = ((b5) this.receiver).H;
        if (workspaceFastRecyclerView != null) {
            workspaceFastRecyclerView.postDelayed(new Runnable() { // from class: of.z0
                @Override // java.lang.Runnable
                public final void run() {
                    int i6 = WorkspaceFastRecyclerView.f7525r;
                    WorkspaceFastRecyclerView workspaceFastRecyclerView2 = workspaceFastRecyclerView;
                    gi.k.m(workspaceFastRecyclerView2, "this$0");
                    n1 viewHolder = workspaceFastRecyclerView2.getViewHolder(workspaceFastRecyclerView2.getViewModel().Z(iIntValue));
                    if (viewHolder == null || !(viewHolder instanceof r1)) {
                        return;
                    }
                    ((r1) viewHolder).f19245h.f16511h.J(iIntValue2);
                }
            }, jLongValue);
            return mm.n.f17980a;
        }
        gi.k.Z("workspaceFastRecyclerView");
        throw null;
    }
}
