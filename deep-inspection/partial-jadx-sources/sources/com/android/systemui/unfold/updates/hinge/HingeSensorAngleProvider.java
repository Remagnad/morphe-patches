package com.android.systemui.unfold.updates.hinge;

import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Trace;
import com.android.systemui.unfold.dagger.UnfoldSingleThreadBg;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import javax.inject.Inject;
import x0.a;

/* JADX INFO: loaded from: classes.dex */
public final class HingeSensorAngleProvider implements HingeAngleProvider {
    private final List<a> listeners;
    private final HingeAngleSensorListener sensorListener;
    private final SensorManager sensorManager;
    private final Executor singleThreadBgExecutor;
    private boolean started;

    public final class HingeAngleSensorListener implements SensorEventListener {
        public HingeAngleSensorListener() {
        }

        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int i6) {
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent sensorEvent) {
            k.m(sensorEvent, "event");
            Iterator it = HingeSensorAngleProvider.this.listeners.iterator();
            while (it.hasNext()) {
                ((a) it.next()).accept(Float.valueOf(sensorEvent.values[0]));
            }
        }
    }

    @Inject
    public HingeSensorAngleProvider(SensorManager sensorManager, @UnfoldSingleThreadBg Executor executor) {
        k.m(sensorManager, "sensorManager");
        k.m(executor, "singleThreadBgExecutor");
        this.sensorManager = sensorManager;
        this.singleThreadBgExecutor = executor;
        this.sensorListener = new HingeAngleSensorListener();
        this.listeners = new ArrayList();
    }

    public final boolean getStarted() {
        return this.started;
    }

    public final void setStarted(boolean z2) {
        this.started = z2;
    }

    @Override // com.android.systemui.unfold.updates.hinge.HingeAngleProvider
    public void start() {
        this.singleThreadBgExecutor.execute(new Runnable() { // from class: com.android.systemui.unfold.updates.hinge.HingeSensorAngleProvider.start.1
            @Override // java.lang.Runnable
            public final void run() {
                if (HingeSensorAngleProvider.this.getStarted()) {
                    return;
                }
                Trace.beginSection("HingeSensorAngleProvider#start");
                HingeSensorAngleProvider.this.sensorManager.registerListener(HingeSensorAngleProvider.this.sensorListener, HingeSensorAngleProvider.this.sensorManager.getDefaultSensor(36), 0);
                Trace.endSection();
                HingeSensorAngleProvider.this.setStarted(true);
            }
        });
    }

    @Override // com.android.systemui.unfold.updates.hinge.HingeAngleProvider
    public void stop() {
        this.singleThreadBgExecutor.execute(new Runnable() { // from class: com.android.systemui.unfold.updates.hinge.HingeSensorAngleProvider.stop.1
            @Override // java.lang.Runnable
            public final void run() {
                if (HingeSensorAngleProvider.this.getStarted()) {
                    HingeSensorAngleProvider.this.sensorManager.unregisterListener(HingeSensorAngleProvider.this.sensorListener);
                    HingeSensorAngleProvider.this.setStarted(false);
                }
            }
        });
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(a aVar) {
        k.m(aVar, "listener");
        this.listeners.add(aVar);
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(a aVar) {
        k.m(aVar, "listener");
        this.listeners.remove(aVar);
    }
}
