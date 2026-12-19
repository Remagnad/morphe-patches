package pe;

import android.content.Context;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import dn.n;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskListViewModel f19972i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f19973j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f19974k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, Task task, TaskListViewModel taskListViewModel) {
        super(context, task);
        k.m(taskListViewModel, "taskListViewModel");
        this.f19972i = taskListViewModel;
        this.f19973j = "OpenSplitMenu";
        String string = context.getString(R.string.task_option_split_screen);
        k.l(string, "context.getString(R.stri…task_option_split_screen)");
        this.f19974k = string;
    }

    @Override // pe.g
    public final String c() {
        return this.f19974k;
    }

    @Override // pe.g
    public final boolean d() {
        return ge.b.d(this.f19989h, this.f19988e, null);
    }

    @Override // pe.g
    public final boolean e() {
        List<String> mWDisableRequesters = MultiWindowManagerWrapper.getInstance().getMWDisableRequesters();
        if (mWDisableRequesters.isEmpty()) {
            return false;
        }
        for (String str : mWDisableRequesters) {
            k.l(str, "requester");
            if (n.h0(str, "SSRM", false)) {
                return true;
            }
        }
        return false;
    }

    @Override // pe.g
    public final void g() {
        LogTagBuildersKt.info(this, "click open in split menu");
        this.f19972i.f7319h.startSplitTaskWithoutAnimation(this.f19989h.key.f4893id);
        Context context = this.f19988e;
        k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Open in split screen view";
        tf.d.a(dVar, aVar);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19973j;
    }
}
