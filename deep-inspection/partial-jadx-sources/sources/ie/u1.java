package ie;

import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class u1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TaskView f14505e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u1(TaskView taskView) {
        super(0);
        this.f14505e = taskView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        TaskViewModel viewModel = this.f14505e.getViewModel();
        if (viewModel != null) {
            viewModel.f7364o.updateFullscreenProgress(null);
        }
        return mm.n.f17980a;
    }
}
