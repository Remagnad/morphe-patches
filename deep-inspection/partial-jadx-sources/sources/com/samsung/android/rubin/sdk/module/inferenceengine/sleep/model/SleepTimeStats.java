package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class SleepTimeStats {

    @ContractKey(key = "analyzed_time")
    private final long analyzedTime;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "start_time")
    private final long startTime;

    public SleepTimeStats() {
        this(0L, 0L, 0L, 7, null);
    }

    public static /* synthetic */ SleepTimeStats copy$default(SleepTimeStats sleepTimeStats, long j10, long j11, long j12, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            j10 = sleepTimeStats.startTime;
        }
        long j13 = j10;
        if ((i6 & 2) != 0) {
            j11 = sleepTimeStats.endTime;
        }
        long j14 = j11;
        if ((i6 & 4) != 0) {
            j12 = sleepTimeStats.analyzedTime;
        }
        return sleepTimeStats.copy(j13, j14, j12);
    }

    public final long component1() {
        return this.startTime;
    }

    public final long component2() {
        return this.endTime;
    }

    public final long component3() {
        return this.analyzedTime;
    }

    public final SleepTimeStats copy(long j10, long j11, long j12) {
        return new SleepTimeStats(j10, j11, j12);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SleepTimeStats)) {
            return false;
        }
        SleepTimeStats sleepTimeStats = (SleepTimeStats) obj;
        return this.startTime == sleepTimeStats.startTime && this.endTime == sleepTimeStats.endTime && this.analyzedTime == sleepTimeStats.analyzedTime;
    }

    public final long getAnalyzedTime() {
        return this.analyzedTime;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final long getStartTime() {
        return this.startTime;
    }

    public int hashCode() {
        return Long.hashCode(this.analyzedTime) + e.h(this.endTime, Long.hashCode(this.startTime) * 31, 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("SleepTimeStats(startTime=");
        sb2.append(this.startTime);
        sb2.append(", endTime=");
        sb2.append(this.endTime);
        sb2.append(", analyzedTime=");
        return i4.e.j(sb2, this.analyzedTime, ')');
    }

    public SleepTimeStats(long j10, long j11, long j12) {
        this.startTime = j10;
        this.endTime = j11;
        this.analyzedTime = j12;
    }

    public /* synthetic */ SleepTimeStats(long j10, long j11, long j12, int i6, f fVar) {
        this((i6 & 1) != 0 ? -1L : j10, (i6 & 2) != 0 ? -1L : j11, (i6 & 4) != 0 ? -1L : j12);
    }
}
