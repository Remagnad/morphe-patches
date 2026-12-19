package com.samsung.android.rubin.sdk.module.inferenceengine.commuting.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import com.samsung.android.rubin.sdk.common.WeekType;
import com.samsung.android.rubin.sdk.common.WeekTypeMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class CommutingPattern {

    @ContractKey(key = "analyzed_time")
    private final long analyzedTime;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "home_in_time")
    private final long homeInTime;

    @ContractKey(key = "home_out_time")
    private final long homeOutTime;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "is_enough_sampling")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isEnoughSampling;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    @ContractKey(key = "work_in_time")
    private final long workInTime;

    @ContractKey(key = "work_out_time")
    private final long workOutTime;

    public CommutingPattern() {
        this(null, 0L, 0L, 0L, 0L, 0.0f, false, false, 0L, 511, null);
    }

    public final WeekType component1() {
        return this.weekType;
    }

    public final long component2() {
        return this.workInTime;
    }

    public final long component3() {
        return this.workOutTime;
    }

    public final long component4() {
        return this.homeInTime;
    }

    public final long component5() {
        return this.homeOutTime;
    }

    public final float component6() {
        return this.confidence;
    }

    public final boolean component7() {
        return this.isConfident;
    }

    public final boolean component8() {
        return this.isEnoughSampling;
    }

    public final long component9() {
        return this.analyzedTime;
    }

    public final CommutingPattern copy(WeekType weekType, long j10, long j11, long j12, long j13, float f10, boolean z2, boolean z3, long j14) {
        k.m(weekType, "weekType");
        return new CommutingPattern(weekType, j10, j11, j12, j13, f10, z2, z3, j14);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CommutingPattern)) {
            return false;
        }
        CommutingPattern commutingPattern = (CommutingPattern) obj;
        return this.weekType == commutingPattern.weekType && this.workInTime == commutingPattern.workInTime && this.workOutTime == commutingPattern.workOutTime && this.homeInTime == commutingPattern.homeInTime && this.homeOutTime == commutingPattern.homeOutTime && Float.compare(this.confidence, commutingPattern.confidence) == 0 && this.isConfident == commutingPattern.isConfident && this.isEnoughSampling == commutingPattern.isEnoughSampling && this.analyzedTime == commutingPattern.analyzedTime;
    }

    public final long getAnalyzedTime() {
        return this.analyzedTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getHomeInTime() {
        return this.homeInTime;
    }

    public final long getHomeOutTime() {
        return this.homeOutTime;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    public final long getWorkInTime() {
        return this.workInTime;
    }

    public final long getWorkOutTime() {
        return this.workOutTime;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v6, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public int hashCode() {
        int iG = e.g(this.confidence, e.h(this.homeOutTime, e.h(this.homeInTime, e.h(this.workOutTime, e.h(this.workInTime, this.weekType.hashCode() * 31, 31), 31), 31), 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iG + r10) * 31;
        boolean z3 = this.isEnoughSampling;
        return Long.hashCode(this.analyzedTime) + ((i6 + (z3 ? 1 : z3)) * 31);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public final boolean isEnoughSampling() {
        return this.isEnoughSampling;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("CommutingPattern(weekType=");
        sb2.append(this.weekType);
        sb2.append(", workInTime=");
        sb2.append(this.workInTime);
        sb2.append(", workOutTime=");
        sb2.append(this.workOutTime);
        sb2.append(", homeInTime=");
        sb2.append(this.homeInTime);
        sb2.append(", homeOutTime=");
        sb2.append(this.homeOutTime);
        sb2.append(", confidence=");
        sb2.append(this.confidence);
        sb2.append(", isConfident=");
        sb2.append(this.isConfident);
        sb2.append(", isEnoughSampling=");
        sb2.append(this.isEnoughSampling);
        sb2.append(", analyzedTime=");
        return i4.e.j(sb2, this.analyzedTime, ')');
    }

    public CommutingPattern(WeekType weekType, long j10, long j11, long j12, long j13, float f10, boolean z2, boolean z3, long j14) {
        k.m(weekType, "weekType");
        this.weekType = weekType;
        this.workInTime = j10;
        this.workOutTime = j11;
        this.homeInTime = j12;
        this.homeOutTime = j13;
        this.confidence = f10;
        this.isConfident = z2;
        this.isEnoughSampling = z3;
        this.analyzedTime = j14;
    }

    public /* synthetic */ CommutingPattern(WeekType weekType, long j10, long j11, long j12, long j13, float f10, boolean z2, boolean z3, long j14, int i6, f fVar) {
        this((i6 & 1) != 0 ? WeekType.Companion.fromString("UNKNOWN") : weekType, (i6 & 2) != 0 ? -1L : j10, (i6 & 4) != 0 ? -1L : j11, (i6 & 8) != 0 ? -1L : j12, (i6 & 16) != 0 ? -1L : j13, (i6 & 32) != 0 ? -1.0f : f10, (i6 & 64) != 0 ? false : z2, (i6 & 128) == 0 ? z3 : false, (i6 & 256) == 0 ? j14 : -1L);
    }
}
