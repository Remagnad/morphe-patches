package sk;

import android.app.ActivityManager;
import android.app.SemTaskChangeCallback;
import android.content.ComponentName;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements SemTaskChangeCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ FromRecentViewModel f22613a;

    public d(FromRecentViewModel fromRecentViewModel) {
        this.f22613a = fromRecentViewModel;
    }

    public final void onActivityRequestedOrientationChanged(int i6, int i10) {
    }

    public final void onTaskCreated(int i6, ComponentName componentName) {
        LogTagBuildersKt.info(this.f22613a, "onTaskCreated " + i6 + ", " + componentName);
        FromRecentViewModel.a(this.f22613a, componentName);
    }

    public final void onTaskDisplayChanged(int i6, int i10) {
    }

    public final void onTaskMovedToBack(ActivityManager.RunningTaskInfo runningTaskInfo) {
        k.m(runningTaskInfo, "runningTaskInfo");
        ComponentName componentName = runningTaskInfo.topActivity;
        if (componentName == null) {
            componentName = runningTaskInfo.baseActivity;
        }
        LogTagBuildersKt.info(this.f22613a, "onTaskMovedToBack " + componentName);
        FromRecentViewModel.a(this.f22613a, componentName);
    }

    public final void onTaskMovedToFront(ActivityManager.RunningTaskInfo runningTaskInfo) {
        k.m(runningTaskInfo, "runningTaskInfo");
        ComponentName componentName = runningTaskInfo.topActivity;
        if (componentName == null) {
            componentName = runningTaskInfo.baseActivity;
        }
        LogTagBuildersKt.info(this.f22613a, "onTaskMovedToFront " + componentName);
        FromRecentViewModel.a(this.f22613a, componentName);
    }

    public final void onTaskRemoved(int i6) {
        LogTagBuildersKt.info(this.f22613a, "onTaskRemoved " + i6);
        FromRecentViewModel.a(this.f22613a, null);
    }
}
