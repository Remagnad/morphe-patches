package of;

import android.view.View;
import com.honeyspace.ui.common.ScrollableHomeItem;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19022e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f19023h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e1(int i6, WorkspaceFastRecyclerView workspaceFastRecyclerView) {
        super(1);
        this.f19022e = i6;
        this.f19023h = workspaceFastRecyclerView;
    }

    public final Boolean invoke(View view) {
        int i6 = this.f19022e;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19023h;
        switch (i6) {
            case 0:
                gi.k.m(view, "it");
                int i10 = WorkspaceFastRecyclerView.f7525r;
                workspaceFastRecyclerView.getClass();
                return Boolean.valueOf(view instanceof ScrollableHomeItem);
            case 1:
                gi.k.m(view, "it");
                int i11 = WorkspaceFastRecyclerView.f7525r;
                workspaceFastRecyclerView.getClass();
                return Boolean.valueOf(WorkspaceFastRecyclerView.l(view));
            default:
                gi.k.m(view, "it");
                int i12 = WorkspaceFastRecyclerView.f7525r;
                workspaceFastRecyclerView.getClass();
                return Boolean.valueOf(WorkspaceFastRecyclerView.l(view));
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        switch (this.f19022e) {
            case 0:
                return invoke((View) obj);
            case 1:
                return invoke((View) obj);
            case 2:
                return invoke((View) obj);
            default:
                View childAt = this.f19023h.getChildAt(((Number) obj).intValue());
                gi.k.l(childAt, "getChildAt(it)");
                return Boolean.valueOf(WorkspaceFastRecyclerView.l(childAt));
        }
    }
}
