package ka;

import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16243e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16244h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d1(y1 y1Var, int i6) {
        super(0);
        this.f16243e = i6;
        this.f16244h = y1Var;
    }

    public final void invoke() {
        int i6 = this.f16243e;
        y1 y1Var = this.f16244h;
        switch (i6) {
            case 0:
                ga.c cVar = y1Var.f16424v;
                if (cVar == null) {
                    gi.k.Z("applistContainerBinding");
                    throw null;
                }
                ApplistFastRecyclerView applistFastRecyclerView = cVar.f12092h;
                applistFastRecyclerView.post(new com.honeyspace.ui.common.widget.a(2, applistFastRecyclerView));
                return;
            case 1:
                ApplistViewModel applistViewModelH = y1Var.h();
                applistViewModelH.f6655h0.m(ApplistViewModel.L(applistViewModelH.C));
                return;
            case 2:
                y1Var.h().D0(true);
                return;
            case 3:
                y1Var.h().v();
                return;
            case 4:
                y1Var.h().t();
                return;
            default:
                y1Var.h().u();
                ApplistFastRecyclerView applistFastRecyclerView2 = y1Var.A;
                if (applistFastRecyclerView2 == null) {
                    gi.k.Z("applistFastRecyclerView");
                    throw null;
                }
                int currentPage = applistFastRecyclerView2.getCurrentPage();
                ApplistFastRecyclerView applistFastRecyclerView3 = y1Var.A;
                if (applistFastRecyclerView3 == null) {
                    gi.k.Z("applistFastRecyclerView");
                    throw null;
                }
                applistFastRecyclerView3.snapToPage(y1Var.h().W1, 0);
                y1Var.h().W1 = currentPage;
                return;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f16243e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            case 2:
                invoke();
                break;
            case 3:
                invoke();
                break;
            case 4:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }
}
