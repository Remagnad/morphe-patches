package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class WakeTime {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "wakeup_timestamp")
    private final long timestamp;

    @ContractKey(key = "wakeup_event_category")
    @ContractMapper(WakeupEventStateMapper.class)
    private final WakeupEventState wakeupEventState;

    public WakeTime() {
        this(null, 0L, 0.0f, 7, null);
    }

    public static /* synthetic */ WakeTime copy$default(WakeTime wakeTime, WakeupEventState wakeupEventState, long j10, float f10, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            wakeupEventState = wakeTime.wakeupEventState;
        }
        if ((i6 & 2) != 0) {
            j10 = wakeTime.timestamp;
        }
        if ((i6 & 4) != 0) {
            f10 = wakeTime.confidence;
        }
        return wakeTime.copy(wakeupEventState, j10, f10);
    }

    public final WakeupEventState component1() {
        return this.wakeupEventState;
    }

    public final long component2() {
        return this.timestamp;
    }

    public final float component3() {
        return this.confidence;
    }

    public final WakeTime copy(WakeupEventState wakeupEventState, long j10, float f10) {
        k.m(wakeupEventState, "wakeupEventState");
        return new WakeTime(wakeupEventState, j10, f10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof WakeTime)) {
            return false;
        }
        WakeTime wakeTime = (WakeTime) obj;
        return this.wakeupEventState == wakeTime.wakeupEventState && this.timestamp == wakeTime.timestamp && Float.compare(this.confidence, wakeTime.confidence) == 0;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getTimestamp() {
        return this.timestamp;
    }

    public final WakeupEventState getWakeupEventState() {
        return this.wakeupEventState;
    }

    public int hashCode() {
        return Float.hashCode(this.confidence) + e.h(this.timestamp, this.wakeupEventState.hashCode() * 31, 31);
    }

    public String toString() {
        return "WakeTime(wakeupEventState=" + this.wakeupEventState + ", timestamp=" + this.timestamp + ", confidence=" + this.confidence + ')';
    }

    public WakeTime(WakeupEventState wakeupEventState, long j10, float f10) {
        k.m(wakeupEventState, "wakeupEventState");
        this.wakeupEventState = wakeupEventState;
        this.timestamp = j10;
        this.confidence = f10;
    }

    public /* synthetic */ WakeTime(WakeupEventState wakeupEventState, long j10, float f10, int i6, f fVar) {
        this((i6 & 1) != 0 ? WakeupEventState.UNKNOWN : wakeupEventState, (i6 & 2) != 0 ? -1L : j10, (i6 & 4) != 0 ? -1.0f : f10);
    }
}
