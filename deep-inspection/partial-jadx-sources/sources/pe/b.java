package pe;

import android.app.ActivityOptions;
import android.content.Context;
import com.android.systemui.shared.launcher.ActivityOptionsCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import dn.n;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskListViewModel f19968i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f19969j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f19970k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f19971l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, Task task, TaskListViewModel taskListViewModel, boolean z2) {
        super(context, task);
        k.m(taskListViewModel, "taskListViewModel");
        this.f19968i = taskListViewModel;
        this.f19969j = z2;
        this.f19970k = "OpenPopupMenu";
        String string = z2 ? context.getString(R.string.task_option_full_window) : context.getString(R.string.task_option_popup_window);
        k.l(string, "if (isFreeFormType) {\n  …ption_popup_window)\n    }");
        this.f19971l = string;
    }

    @Override // pe.g
    public final String c() {
        return this.f19971l;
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
        ActivityOptions activityOptionsMakeFreeformOptions;
        LogTagBuildersKt.info(this, "click open in popup menu");
        boolean z2 = this.f19969j;
        if (z2) {
            activityOptionsMakeFreeformOptions = ActivityOptionsCompat.makeFullScreenOptions();
            k.l(activityOptionsMakeFreeformOptions, "{\n            ActivityOp…ScreenOptions()\n        }");
        } else {
            activityOptionsMakeFreeformOptions = ActivityOptionsCompat.makeFreeformOptions();
            k.l(activityOptionsMakeFreeformOptions, "{\n            ActivityOp…eeformOptions()\n        }");
        }
        activityOptionsMakeFreeformOptions.setPendingIntentBackgroundActivityStartMode(1);
        activityOptionsMakeFreeformOptions.setSplashScreenStyle(1);
        if (ActivityManagerWrapper.getInstance().startActivityFromRecents(b().key.f4893id, activityOptionsMakeFreeformOptions)) {
            this.f19968i.g();
        }
        if (z2) {
            tm.a.o0(a(), "Open in full screen view");
        } else {
            tm.a.o0(a(), "Open in popup view");
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19970k;
    }
}
