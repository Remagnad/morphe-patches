package com.samsung.android.rubin.sdk.module.inferenceengine.commuting.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class CommutingTimeStats {

    @ContractKey(key = "analyzed_time")
    private final long analyzedTime;

    @ContractKey(key = "home_in_time")
    private final long homeInTime;

    @ContractKey(key = "home_out_time")
    private final long homeOutTime;

    @ContractKey(key = "work_in_time")
    private final long workInTime;

    @ContractKey(key = "work_out_time")
    private final long workOutTime;

    public CommutingTimeStats() {
        this(0L, 0L, 0L, 0L, 0L, 31, null);
    }

    public final long component1() {
        return this.workInTime;
    }

    public final long component2() {
        return this.workOutTime;
    }

    public final long component3() {
        return this.homeInTime;
    }

    public final long component4() {
        return this.homeOutTime;
    }

    public final long component5() {
        return this.analyzedTime;
    }

    public final CommutingTimeStats copy(long j10, long j11, long j12, long j13, long j14) {
        return new CommutingTimeStats(j10, j11, j12, j13, j14);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CommutingTimeStats)) {
            return false;
        }
        CommutingTimeStats commutingTimeStats = (CommutingTimeStats) obj;
        return this.workInTime == commutingTimeStats.workInTime && this.workOutTime == commutingTimeStats.workOutTime && this.homeInTime == commutingTimeStats.homeInTime && this.homeOutTime == commutingTimeStats.homeOutTime && this.analyzedTime == commutingTimeStats.analyzedTime;
    }

    public final long getAnalyzedTime() {
        return this.analyzedTime;
    }

    public final long getHomeInTime() {
        return this.homeInTime;
    }

    public final long getHomeOutTime() {
        return this.homeOutTime;
    }

    public final long getWorkInTime() {
        return this.workInTime;
    }

    public final long getWorkOutTime() {
        return this.workOutTime;
    }

    public int hashCode() {
        return Long.hashCode(this.analyzedTime) + e.h(this.homeOutTime, e.h(this.homeInTime, e.h(this.workOutTime, Long.hashCode(this.workInTime) * 31, 31), 31), 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("CommutingTimeStats(workInTime=");
        sb2.append(this.workInTime);
        sb2.append(", workOutTime=");
        sb2.append(this.workOutTime);
        sb2.append(", homeInTime=");
        sb2.append(this.homeInTime);
        sb2.append(", homeOutTime=");
        sb2.append(this.homeOutTime);
        sb2.append(", analyzedTime=");
        return i4.e.j(sb2, this.analyzedTime, ')');
    }

    public CommutingTimeStats(long j10, long j11, long j12, long j13, long j14) {
        this.workInTime = j10;
        this.workOutTime = j11;
        this.homeInTime = j12;
        this.homeOutTime = j13;
        this.analyzedTime = j14;
    }

    public /* synthetic */ CommutingTimeStats(long j10, long j11, long j12, long j13, long j14, int i6, f fVar) {
        this((i6 & 1) != 0 ? -1L : j10, (i6 & 2) != 0 ? -1L : j11, (i6 & 4) != 0 ? -1L : j12, (i6 & 8) != 0 ? -1L : j13, (i6 & 16) != 0 ? -1L : j14);
    }
}
