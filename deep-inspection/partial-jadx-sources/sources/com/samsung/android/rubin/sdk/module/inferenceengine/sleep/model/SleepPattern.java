package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import com.samsung.android.rubin.sdk.common.WeekType;
import com.samsung.android.rubin.sdk.common.WeekTypeMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class SleepPattern {

    @ContractKey(key = "bedtime")
    private final long bedTime;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "is_enough_sampling")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isEnoughSampling;

    @ContractKey(key = "wakeup_time")
    private final long wakeupTime;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public SleepPattern() {
        this(null, 0L, 0L, 0.0f, false, false, 63, null);
    }

    public final WeekType component1() {
        return this.weekType;
    }

    public final long component2() {
        return this.bedTime;
    }

    public final long component3() {
        return this.wakeupTime;
    }

    public final float component4() {
        return this.confidence;
    }

    public final boolean component5() {
        return this.isConfident;
    }

    public final boolean component6() {
        return this.isEnoughSampling;
    }

    public final SleepPattern copy(WeekType weekType, long j10, long j11, float f10, boolean z2, boolean z3) {
        k.m(weekType, "weekType");
        return new SleepPattern(weekType, j10, j11, f10, z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SleepPattern)) {
            return false;
        }
        SleepPattern sleepPattern = (SleepPattern) obj;
        return this.weekType == sleepPattern.weekType && this.bedTime == sleepPattern.bedTime && this.wakeupTime == sleepPattern.wakeupTime && Float.compare(this.confidence, sleepPattern.confidence) == 0 && this.isConfident == sleepPattern.isConfident && this.isEnoughSampling == sleepPattern.isEnoughSampling;
    }

    public final long getBedTime() {
        return this.bedTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getWakeupTime() {
        return this.wakeupTime;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4, types: [int] */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public int hashCode() {
        int iG = e.g(this.confidence, e.h(this.wakeupTime, e.h(this.bedTime, this.weekType.hashCode() * 31, 31), 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iG + r10) * 31;
        boolean z3 = this.isEnoughSampling;
        return i6 + (z3 ? 1 : z3);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public final boolean isEnoughSampling() {
        return this.isEnoughSampling;
    }

    public String toString() {
        return "SleepPattern(weekType=" + this.weekType + ", bedTime=" + this.bedTime + ", wakeupTime=" + this.wakeupTime + ", confidence=" + this.confidence + ", isConfident=" + this.isConfident + ", isEnoughSampling=" + this.isEnoughSampling + ')';
    }

    public SleepPattern(WeekType weekType, long j10, long j11, float f10, boolean z2, boolean z3) {
        k.m(weekType, "weekType");
        this.weekType = weekType;
        this.bedTime = j10;
        this.wakeupTime = j11;
        this.confidence = f10;
        this.isConfident = z2;
        this.isEnoughSampling = z3;
    }

    public /* synthetic */ SleepPattern(WeekType weekType, long j10, long j11, float f10, boolean z2, boolean z3, int i6, f fVar) {
        this((i6 & 1) != 0 ? WeekType.Companion.fromString("UNKNOWN") : weekType, (i6 & 2) != 0 ? -1L : j10, (i6 & 4) == 0 ? j11 : -1L, (i6 & 8) != 0 ? -1.0f : f10, (i6 & 16) != 0 ? false : z2, (i6 & 32) == 0 ? z3 : false);
    }
}
