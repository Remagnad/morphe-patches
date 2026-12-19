package pe;

import android.content.Context;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskListViewModel f19979i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ee.b f19980j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f19981k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f19982l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f19983m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public e(Context context, Task task, TaskListViewModel taskListViewModel, ee.b bVar) {
        super(context, task);
        k.m(taskListViewModel, "taskListVM");
        k.m(bVar, "itemData");
        this.f19979i = taskListViewModel;
        this.f19980j = bVar;
        this.f19981k = "TaskLockMenu";
        Boolean bool = (Boolean) ((MutableLiveData) bVar.f9707c.f24860a).getValue();
        boolean zBooleanValue = bool == null ? false : bool.booleanValue();
        this.f19982l = zBooleanValue;
        String string = taskListViewModel.T ? zBooleanValue ? context.getString(R.string.task_option_dedicated_app_off) : context.getString(R.string.task_option_dedicated_app) : zBooleanValue ? context.getString(R.string.task_option_task_unlock) : context.getString(R.string.task_option_task_lock);
        k.l(string, "if (taskListVM.isDrzLock…)\n            }\n        }");
        this.f19983m = string;
    }

    @Override // pe.g
    public final String c() {
        return this.f19983m;
    }

    @Override // pe.g
    public final boolean d() {
        return ge.b.c(this.f19989h, this.f19988e, this.f19979i.T);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0019  */
    @Override // pe.g
    public final boolean f() {
        boolean z2;
        if (this.f19982l) {
            return true;
        }
        TaskListViewModel taskListViewModel = this.f19979i;
        if (taskListViewModel.T) {
            if (taskListViewModel.S > taskListViewModel.U.f(taskListViewModel.F)) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = true;
        }
        return z2;
    }

    @Override // pe.g
    public final void g() {
        LogTagBuildersKt.info(this, "click keep open menu");
        boolean z2 = this.f19982l;
        ee.b bVar = this.f19980j;
        TaskListViewModel taskListViewModel = this.f19979i;
        if (z2) {
            taskListViewModel.c(bVar, false);
            return;
        }
        taskListViewModel.getClass();
        if (bVar != null) {
            taskListViewModel.U.d(bVar.f9705a, new hc.c(25, taskListViewModel));
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19981k;
    }
}
