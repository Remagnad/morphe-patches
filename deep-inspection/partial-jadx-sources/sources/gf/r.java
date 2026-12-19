package gf;

import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.x1;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class r implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12193e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0 f12194h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f12195i;

    public /* synthetic */ r(a0 a0Var, WidgetListViewModel widgetListViewModel, int i6) {
        this.f12193e = i6;
        this.f12194h = a0Var;
        this.f12195i = widgetListViewModel;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f12193e;
        WidgetListViewModel widgetListViewModel = this.f12195i;
        a0 a0Var = this.f12194h;
        switch (i6) {
            case 0:
                gi.k.m(a0Var, "this$0");
                gi.k.m(widgetListViewModel, "$this_with");
                ListRecyclerView listRecyclerView = a0Var.f12129m;
                if (listRecyclerView != null) {
                    listRecyclerView.scrollToPosition(widgetListViewModel.H);
                    return;
                } else {
                    gi.k.Z("listRecyclerView");
                    throw null;
                }
            default:
                gi.k.m(a0Var, "this$0");
                gi.k.m(widgetListViewModel, "$this_with");
                ListRecyclerView listRecyclerView2 = a0Var.f12129m;
                if (listRecyclerView2 == null) {
                    gi.k.Z("listRecyclerView");
                    throw null;
                }
                int i10 = widgetListViewModel.H - 1;
                x1 layoutManager = listRecyclerView2.getLayoutManager();
                gi.k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.LinearLayoutManager");
                ((LinearLayoutManager) layoutManager).k1(i10, i10);
                return;
        }
    }
}
