package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class SleepTime {

    @ContractKey(key = "base_time")
    private final long baseTime;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "sleep_event_category")
    @ContractMapper(SleepTimeEventStateMapper.class)
    private final SleepTimeEventState sleepTimeEvent;

    @ContractKey(key = "start_time")
    private final long startTime;

    public SleepTime() {
        this(null, 0L, 0L, 0L, 0.0f, 31, null);
    }

    public final SleepTimeEventState component1() {
        return this.sleepTimeEvent;
    }

    public final long component2() {
        return this.startTime;
    }

    public final long component3() {
        return this.endTime;
    }

    public final long component4() {
        return this.baseTime;
    }

    public final float component5() {
        return this.confidence;
    }

    public final SleepTime copy(SleepTimeEventState sleepTimeEventState, long j10, long j11, long j12, float f10) {
        k.m(sleepTimeEventState, "sleepTimeEvent");
        return new SleepTime(sleepTimeEventState, j10, j11, j12, f10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SleepTime)) {
            return false;
        }
        SleepTime sleepTime = (SleepTime) obj;
        return this.sleepTimeEvent == sleepTime.sleepTimeEvent && this.startTime == sleepTime.startTime && this.endTime == sleepTime.endTime && this.baseTime == sleepTime.baseTime && Float.compare(this.confidence, sleepTime.confidence) == 0;
    }

    public final long getBaseTime() {
        return this.baseTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final SleepTimeEventState getSleepTimeEvent() {
        return this.sleepTimeEvent;
    }

    public final long getStartTime() {
        return this.startTime;
    }

    public int hashCode() {
        return Float.hashCode(this.confidence) + e.h(this.baseTime, e.h(this.endTime, e.h(this.startTime, this.sleepTimeEvent.hashCode() * 31, 31), 31), 31);
    }

    public String toString() {
        return "SleepTime(sleepTimeEvent=" + this.sleepTimeEvent + ", startTime=" + this.startTime + ", endTime=" + this.endTime + ", baseTime=" + this.baseTime + ", confidence=" + this.confidence + ')';
    }

    public SleepTime(SleepTimeEventState sleepTimeEventState, long j10, long j11, long j12, float f10) {
        k.m(sleepTimeEventState, "sleepTimeEvent");
        this.sleepTimeEvent = sleepTimeEventState;
        this.startTime = j10;
        this.endTime = j11;
        this.baseTime = j12;
        this.confidence = f10;
    }

    public /* synthetic */ SleepTime(SleepTimeEventState sleepTimeEventState, long j10, long j11, long j12, float f10, int i6, f fVar) {
        this((i6 & 1) != 0 ? SleepTimeEventState.UNKNOWN : sleepTimeEventState, (i6 & 2) != 0 ? -1L : j10, (i6 & 4) != 0 ? -1L : j11, (i6 & 8) == 0 ? j12 : -1L, (i6 & 16) != 0 ? -1.0f : f10);
    }
}
