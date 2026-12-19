package pe;

import android.app.ActivityOptions;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherApps;
import android.os.UserHandle;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f19966i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f19967j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, Task task) {
        super(context, task);
        k.m(task, "task");
        this.f19966i = "AppInfoMenu";
        String string = context.getString(R.string.task_option_app_info);
        k.l(string, "context.getString(R.string.task_option_app_info)");
        this.f19967j = string;
    }

    @Override // pe.g
    public final String c() {
        return this.f19967j;
    }

    @Override // pe.g
    public final void g() {
        LogTagBuildersKt.info(this, "click app info menu");
        Object systemService = a().getSystemService("launcherapps");
        k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
        LauncherApps launcherApps = (LauncherApps) systemService;
        ComponentName component = b().key.sourceComponent;
        if (component == null) {
            component = b().key.getComponent();
        }
        launcherApps.startAppDetailsActivity(component, UserHandle.semOf(b().key.userId), null, ActivityOptions.makeBasic().toBundle());
        tm.a.o0(a(), "Options App info");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19966i;
    }
}
