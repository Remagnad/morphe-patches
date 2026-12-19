package ue;

import com.android.systemui.shared.system.TaskStackChangeListener;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 implements TaskStackChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23952a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f23953b;

    public r0(TaskListViewModel taskListViewModel, ProducerScope producerScope) {
        this.f23952a = taskListViewModel;
        this.f23953b = producerScope;
    }

    @Override // com.android.systemui.shared.system.TaskStackChangeListener
    public final void onTaskRemoved(int i6) {
        LogTagBuildersKt.info(this.f23952a, "onTaskRemoved : " + i6);
        this.f23953b.mo204trySendJP2dKIU(Integer.valueOf(i6));
    }
}
