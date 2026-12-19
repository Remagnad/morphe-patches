package ue;

import android.app.Activity;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.view.Display;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 implements SensorEventListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23944a;

    public p0(TaskListViewModel taskListViewModel) {
        this.f23944a = taskListViewModel;
    }

    @Override // android.hardware.SensorEventListener
    public final void onAccuracyChanged(Sensor sensor, int i6) {
    }

    @Override // android.hardware.SensorEventListener
    public final void onSensorChanged(SensorEvent sensorEvent) {
        TaskListViewModel taskListViewModel = this.f23944a;
        LogTagBuildersKt.info(taskListViewModel, "rotationChanged");
        Activity activity = taskListViewModel.f7335p.getCurrentActivity().get();
        if (activity != null) {
            if (activity.getRequestedOrientation() == 2) {
                LogTagBuildersKt.info(taskListViewModel, "return: already reset");
                return;
            }
            if (sensorEvent != null) {
                int iM0 = tm.a.m0(sensorEvent.values[0]);
                if (iM0 < 0 || iM0 > 3) {
                    Display display = activity.getDisplay();
                    int rotation = display != null ? display.getRotation() : 0;
                    taskListViewModel.f7348v0 = rotation;
                    LogTagBuildersKt.info(taskListViewModel, "return: invalid range, prevRotation: " + rotation);
                    return;
                }
                LogTagBuildersKt.info(taskListViewModel, "prevRotation: " + taskListViewModel.f7348v0 + ", newRotation: " + iM0);
                int i6 = taskListViewModel.f7348v0;
                if (i6 == -1) {
                    taskListViewModel.f7348v0 = iM0;
                } else if (iM0 != i6) {
                    taskListViewModel.f7348v0 = iM0;
                    taskListViewModel.o();
                }
            }
        }
    }
}
