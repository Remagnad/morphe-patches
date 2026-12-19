package dc;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.os.UserHandle;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.reflection.RunningTaskInfoExtensionKt;
import com.honeyspace.common.reflection.UserManagerReflection;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.dex.ExclusiveTasksKt;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.Set;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class r implements gc.b, LogTag {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Set f8742m = tm.a.s0("android", "system");

    @Inject
    public DisplayHelper displayHelper;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f8743e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final IconItemDataCreator f8744h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f8745i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final UserManagerReflection f8746j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f8747k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Flow f8748l;

    @Inject
    public r(@ApplicationContext Context context, IconItemDataCreator iconItemDataCreator, HoneyDataSource honeyDataSource, UserManagerReflection userManagerReflection) {
        gi.k.m(context, "context");
        gi.k.m(iconItemDataCreator, "iconItemCreator");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(userManagerReflection, "userManagerReflection");
        this.f8743e = context;
        this.f8744h = iconItemDataCreator;
        this.f8745i = honeyDataSource;
        this.f8746j = userManagerReflection;
        this.f8747k = "RunningTaskRepositoryImpl";
        this.f8748l = FlowKt.callbackFlow(new q(this, null));
    }

    public final Object a(ComponentName componentName, int i6, Continuation continuation) {
        IconItemDataCreator iconItemDataCreator = this.f8744h;
        int newHoneyId = this.f8745i.getNewHoneyId();
        UserHandle userHandleSemOf = UserHandle.semOf(i6);
        gi.k.l(userHandleSemOf, "semOf(userId)");
        return IconItemDataCreator.createAppItem$default(iconItemDataCreator, newHoneyId, new ComponentKey(componentName, userHandleSemOf), (IconStyle) null, false, continuation, 12, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0029  */
    /* JADX WARN: Code duplicated, block: B:18:? A[RETURN, SYNTHETIC] */
    public final yc.g b(int i6) {
        ActivityManager.RunningTaskInfo[] runningTasks = ActivityManagerWrapper.getInstance().getRunningTasks(Integer.MAX_VALUE, false, -1);
        gi.k.l(runningTasks, "getInstance().getRunning…INVALID_DISPLAY\n        )");
        for (ActivityManager.RunningTaskInfo runningTaskInfo : runningTasks) {
            if (runningTaskInfo.taskId == i6) {
                if (runningTaskInfo != null) {
                    return c(runningTaskInfo);
                }
                return null;
            }
        }
        runningTaskInfo = null;
        if (runningTaskInfo != null) {
            return c(runningTaskInfo);
        }
        return null;
    }

    public final yc.g c(ActivityManager.RunningTaskInfo runningTaskInfo) {
        return new yc.g(runningTaskInfo.taskId, RunningTaskInfoExtensionKt.getUserId(runningTaskInfo), runningTaskInfo.baseIntent.getComponent(), runningTaskInfo.taskDescription, runningTaskInfo.semIsFreeform(), RunningTaskInfoExtensionKt.getDrawable(runningTaskInfo, this.f8743e), RunningTaskInfoExtensionKt.getDisplayId(runningTaskInfo), ExclusiveTasksKt.checkFlags(runningTaskInfo.baseIntent.getFlags(), AppTransitionParams.TransitionParams.FLAG_GESTURE), 384);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8747k;
    }
}
