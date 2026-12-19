package com.honeyspace.gesture.region;

import android.graphics.RectF;
import com.honeyspace.gesture.entity.DeviceState;

/* JADX INFO: loaded from: classes.dex */
public interface RegionManager {

    public enum RegionType {
        NONE,
        GESTURE,
        ASSISTANT,
        RECENT,
        HOME,
        BACK,
        SPAY,
        SEARCLE
    }

    boolean contains(float f10, float f11);

    RectF getDisableQuickSwitchRegion();

    RectF getInsensitiveRegion();

    RectF getRegion();

    RegionPosition getRegionPosition();

    RegionType getRegionType(float f10, float f11);

    RegionType getRegionType(float f10, float f11, int i6);

    void resetSwipeRegion(DeviceState deviceState);
}
