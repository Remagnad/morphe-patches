package we;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.reflection.RunningTaskInfoExtensionKt;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.dex.ExclusiveTasksKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Set;
import javax.inject.Inject;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements ze.a, LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Set f25014j = tm.a.s0("android", "system");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f25015e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f25016h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Flow f25017i;

    @Inject
    public c(@ApplicationContext Context context) {
        k.m(context, "context");
        this.f25015e = context;
        this.f25016h = "TaskSwitcherRepositoryImpl";
        this.f25017i = FlowKt.callbackFlow(new b(this, null));
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0028  */
    /* JADX WARN: Code duplicated, block: B:18:? A[RETURN, SYNTHETIC] */
    public static final ye.a a(c cVar, int i6) {
        cVar.getClass();
        ActivityManager.RunningTaskInfo[] runningTasks = ActivityManagerWrapper.getInstance().getRunningTasks(false);
        k.l(runningTasks, "tasks");
        for (ActivityManager.RunningTaskInfo runningTaskInfo : runningTasks) {
            if (runningTaskInfo.taskId == i6) {
                if (runningTaskInfo != null) {
                    return cVar.b(runningTaskInfo);
                }
                return null;
            }
        }
        runningTaskInfo = null;
        if (runningTaskInfo != null) {
            return cVar.b(runningTaskInfo);
        }
        return null;
    }

    public final ye.a b(ActivityManager.RunningTaskInfo runningTaskInfo) {
        int i6 = runningTaskInfo.taskId;
        int userId = RunningTaskInfoExtensionKt.getUserId(runningTaskInfo);
        ComponentName component = runningTaskInfo.baseIntent.getComponent();
        ActivityManager.TaskDescription taskDescription = runningTaskInfo.taskDescription;
        boolean zSemIsFreeform = runningTaskInfo.semIsFreeform();
        Context context = this.f25015e;
        return new ye.a(i6, userId, component, taskDescription, zSemIsFreeform, RunningTaskInfoExtensionKt.getDrawable(runningTaskInfo, context), RunningTaskInfoExtensionKt.getDisplayId(runningTaskInfo), RunningTaskInfoExtensionKt.getTitle(runningTaskInfo, context), ExclusiveTasksKt.checkFlags(runningTaskInfo.baseIntent.getFlags(), AppTransitionParams.TransitionParams.FLAG_GESTURE), 128);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25016h;
    }
}
