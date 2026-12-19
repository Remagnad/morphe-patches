package pe;

import android.app.ActivityManager;
import android.content.Context;
import android.provider.Settings;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.samsung.android.desktopmode.SemDesktopModeManager;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskListViewModel f19975i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final um.f f19976j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f19977k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f19978l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, Task task, TaskListViewModel taskListViewModel, se.f fVar) {
        super(context, task);
        k.m(taskListViewModel, "taskListViewModel");
        this.f19975i = taskListViewModel;
        this.f19976j = fVar;
        this.f19977k = "PinMenu";
        String string = context.getString(R.string.task_option_pin);
        k.l(string, "context.getString(R.string.task_option_pin)");
        this.f19978l = string;
    }

    @Override // pe.g
    public final String c() {
        return this.f19978l;
    }

    @Override // pe.g
    public final boolean d() {
        Context context = this.f19988e;
        if (!(Settings.System.getInt(context.getContentResolver(), "lock_to_app_enabled", 0) != 0)) {
            LogTagBuildersKt.info(this, "disable screen pinning");
            return false;
        }
        Object systemService = context.getSystemService("activity");
        k.k(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
        if (((ActivityManager) systemService).getLockTaskModeState() != 0) {
            LogTagBuildersKt.info(this, "shouldn't be able to pin while an app is locked");
            return false;
        }
        Task task = this.f19989h;
        if (task.key == null) {
            LogTagBuildersKt.warn(this, "invalid task : " + task);
            return false;
        }
        PackageManagerWrapper packageManagerWrapper = PackageManagerWrapper.getInstance();
        Task.TaskKey taskKey = task.key;
        if (packageManagerWrapper.isLockTaskLaunchModeNever(taskKey.baseActivity, taskKey.userId)) {
            LogTagBuildersKt.info(this, "lockTaskLaunchMode of this task is NEVER");
            return false;
        }
        SemDesktopModeManager semDesktopModeManager = (SemDesktopModeManager) a().getSystemService("desktopmode");
        if (!(semDesktopModeManager != null && semDesktopModeManager.getDesktopModeState().enabled == 4)) {
            return true;
        }
        LogTagBuildersKt.info(this, "is Dex mode");
        return false;
    }

    @Override // pe.g
    public final void g() {
        LogTagBuildersKt.info(this, "click pin menu");
        this.f19976j.invoke(Boolean.TRUE, Boolean.FALSE, new com.honeyspace.ui.common.widget.a(15, this));
        Context context = this.f19988e;
        k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Options Pin this app";
        tf.d.a(dVar, aVar);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19977k;
    }
}
