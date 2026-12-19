package of;

import androidx.databinding.DataBindingUtil;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class j1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19116e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f19117h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j1(int i6, WorkspaceFastRecyclerView workspaceFastRecyclerView) {
        super(0);
        this.f19116e = i6;
        this.f19117h = workspaceFastRecyclerView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f19116e;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19117h;
        switch (i6) {
            case 0:
                kf.m mVar = (kf.m) DataBindingUtil.findBinding(workspaceFastRecyclerView);
                if (mVar != null) {
                    return mVar.f16530o;
                }
                return null;
            default:
                FastRecyclerViewModel frViewModel = workspaceFastRecyclerView.getFrViewModel();
                gi.k.k(frViewModel, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel");
                return (WorkspaceFastRecyclerViewModel) frViewModel;
        }
    }
}
