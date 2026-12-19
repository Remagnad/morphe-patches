package pf;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d2 extends kotlin.jvm.internal.j implements um.a {
    public d2(WorkspaceViewModel workspaceViewModel) {
        super(0, workspaceViewModel, WorkspaceViewModel.class, "refreshIconAndLabel", "refreshIconAndLabel()V");
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        WorkspaceViewModel workspaceViewModel = (WorkspaceViewModel) this.receiver;
        workspaceViewModel.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new f2(workspaceViewModel, null), 3, null);
        return mm.n.f17980a;
    }
}
