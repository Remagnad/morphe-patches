package ge;

import android.app.ActivityManager;
import android.content.res.Configuration;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12117e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f12118h;

    public a(int i6) {
        this.f12117e = i6;
        if (i6 == 1) {
            this.f12118h = "AppsEdge.StackInfoReflection";
            return;
        }
        if (i6 == 2) {
            this.f12118h = "AppsEdge.TaskInfoReflection";
        } else if (i6 != 3) {
            this.f12118h = Task.TAG;
        } else {
            this.f12118h = "AppsEdge.WindowConfigurationReflection";
        }
    }

    public static Configuration a(ActivityManager.RunningTaskInfo runningTaskInfo) {
        Object obj = runningTaskInfo.getClass().getField("configuration").get(runningTaskInfo);
        k.k(obj, "null cannot be cast to non-null type android.content.res.Configuration");
        return (Configuration) obj;
    }

    public static boolean c(ActivityManager.RunningTaskInfo runningTaskInfo) throws IllegalAccessException {
        Object obj = runningTaskInfo.getClass().getField("originallySupportedMultiWindow").get(runningTaskInfo);
        k.k(obj, "null cannot be cast to non-null type kotlin.Boolean");
        return ((Boolean) obj).booleanValue();
    }

    public static int d(ActivityManager.RunningTaskInfo runningTaskInfo) throws IllegalAccessException {
        Object obj = runningTaskInfo.getClass().getField(ExternalMethodEvent.USER_ID).get(runningTaskInfo);
        k.k(obj, "null cannot be cast to non-null type kotlin.Int");
        return ((Integer) obj).intValue();
    }

    public static int e(Configuration configuration) {
        Object objInvoke = Class.forName("android.app.WindowConfiguration").getMethod("getWindowingMode", new Class[0]).invoke(Configuration.class.getField("windowConfiguration").get(configuration), new Object[0]);
        if (objInvoke != null) {
            return ((Integer) objInvoke).intValue();
        }
        return 0;
    }

    public final int b(ActivityManager.RunningTaskInfo runningTaskInfo) throws IllegalAccessException {
        switch (this.f12117e) {
            case 1:
                k.m(runningTaskInfo, "stackInfoObj");
                Object obj = runningTaskInfo.getClass().getField("displayId").get(runningTaskInfo);
                k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                return ((Integer) obj).intValue();
            default:
                k.m(runningTaskInfo, "taskInfoObj");
                Object obj2 = runningTaskInfo.getClass().getField("displayId").get(runningTaskInfo);
                k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
                return ((Integer) obj2).intValue();
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12118h;
    }
}
