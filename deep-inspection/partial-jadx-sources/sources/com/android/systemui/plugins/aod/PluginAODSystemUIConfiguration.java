package com.android.systemui.plugins.aod;

import android.util.SparseArray;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class PluginAODSystemUIConfiguration {
    public static final int KEY_EMERGENCY_MODE = 1;
    public static final int KEY_FOLDER_CLOSED = 3;
    public static final int KEY_FULLSCREEN_BOUNCER_STATE = 7;
    public static final int KEY_NOTI_MAP = 8;
    public static final int KEY_OCCLUDED_STATE = 5;
    public static final int KEY_PHONE_STATE = 2;
    public static final int KEY_SHOULD_CONTROL_SCREEN_OFF = 9;
    public static final int KEY_SOM_STATE = 6;
    public static final int KEY_UNLOCKED_STATE = 4;
    private final SparseArray<Object> mData = new SparseArray<>();

    public int get(int i6, int i10) {
        synchronized (this.mData) {
            Object obj = this.mData.get(i6);
            if (obj == null || !(obj instanceof Integer)) {
                return i10;
            }
            return ((Integer) obj).intValue();
        }
    }

    public HashMap getNotiMap() {
        synchronized (this.mData) {
            Object obj = this.mData.get(8);
            if (obj == null || !(obj instanceof HashMap)) {
                return null;
            }
            return (HashMap) obj;
        }
    }

    public void set(int i6, int i10) {
        synchronized (this.mData) {
            this.mData.put(i6, Integer.valueOf(i10));
        }
    }

    public void setNotiMap(HashMap map) {
        synchronized (this.mData) {
            this.mData.put(8, map);
        }
    }

    public void set(int i6, boolean z2) {
        synchronized (this.mData) {
            this.mData.put(i6, Boolean.valueOf(z2));
        }
    }

    public boolean get(int i6, boolean z2) {
        synchronized (this.mData) {
            Object obj = this.mData.get(i6);
            if (obj == null || !(obj instanceof Boolean)) {
                return z2;
            }
            return ((Boolean) obj).booleanValue();
        }
    }

    public void set(int i6, String str) {
        synchronized (this.mData) {
            this.mData.put(i6, str);
        }
    }

    public String get(int i6, String str) {
        synchronized (this.mData) {
            Object obj = this.mData.get(i6);
            if (obj == null || !(obj instanceof String)) {
                return str;
            }
            return (String) obj;
        }
    }
}
