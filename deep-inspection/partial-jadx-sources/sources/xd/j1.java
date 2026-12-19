package xd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class j1 extends kotlin.jvm.internal.j implements um.a {
    public j1(Object obj) {
        super(0, obj, TaskbarView.class, "closeFloatingTaskbar", "closeFloatingTaskbar()V");
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        TaskbarView taskbarView = (TaskbarView) this.receiver;
        int i6 = TaskbarView.f7227u;
        taskbarView.getClass();
        LogTagBuildersKt.debug(taskbarView, "closeFloatingTaskbar");
        taskbarView.a(false, 0.0f, false);
        return mm.n.f17980a;
    }
}
