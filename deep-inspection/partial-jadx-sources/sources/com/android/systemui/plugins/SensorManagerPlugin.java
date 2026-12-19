package com.android.systemui.plugins;

import com.android.systemui.plugins.annotations.ProvidesInterface;
import com.honeyspace.ui.common.parser.a;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(action = SensorManagerPlugin.ACTION, version = 1)
public interface SensorManagerPlugin extends Plugin {
    public static final String ACTION = "com.android.systemui.action.PLUGIN_SENSOR_MANAGER";
    public static final int VERSION = 1;

    public static class Sensor {
        public static final int TYPE_SKIP_STATUS = 4;
        public static final int TYPE_SWIPE = 3;
        public static final int TYPE_WAKE_DISPLAY = 2;
        public static final int TYPE_WAKE_LOCK_SCREEN = 1;
        private int mType;

        public Sensor(int i6) {
            this.mType = i6;
        }

        public int getType() {
            return this.mType;
        }

        public String toString() {
            return a.l(new StringBuilder("{PluginSensor type=\""), this.mType, "\"}");
        }
    }

    public static class SensorEvent {
        Sensor mSensor;
        float[] mValues;
        int mVendorType;

        public SensorEvent(Sensor sensor, int i6) {
            this(sensor, i6, null);
        }

        public Sensor getSensor() {
            return this.mSensor;
        }

        public float[] getValues() {
            return this.mValues;
        }

        public int getVendorType() {
            return this.mVendorType;
        }

        public SensorEvent(Sensor sensor, int i6, float[] fArr) {
            this.mSensor = sensor;
            this.mVendorType = i6;
            this.mValues = fArr;
        }
    }

    public interface SensorEventListener {
        void onSensorChanged(SensorEvent sensorEvent);
    }

    void registerListener(Sensor sensor, SensorEventListener sensorEventListener);

    void unregisterListener(Sensor sensor, SensorEventListener sensorEventListener);
}
