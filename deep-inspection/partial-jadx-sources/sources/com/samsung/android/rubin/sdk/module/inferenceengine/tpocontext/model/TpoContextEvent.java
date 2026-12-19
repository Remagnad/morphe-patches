package com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import com.samsung.android.rubin.sdk.common.Tpo;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.TpoContextMapper;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class TpoContextEvent {

    @ContractKey(key = "base_time")
    private final long baseTime;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "event_time")
    private final long eventTime;

    @ContractKey(key = "expired_time")
    private final long expiredTime;

    @ContractKey(key = "is_enough_sampling")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isEnoughSampling;

    @ContractKey(key = "is_trigger_context")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isTriggeredContext;

    @ContractKey(key = "time")
    private final long time;

    @ContractKey(isMandatory = true, key = "tpo_context")
    @ContractMapper(TpoContextMapper.class)
    private final TpoContext tpoContext;

    public TpoContextEvent() {
        this(null, false, 0L, 0L, 0L, 0L, 0.0f, false, ScoverState.TYPE_NFC_SMART_COVER, null);
    }

    public final TpoContext component1() {
        return this.tpoContext;
    }

    public final boolean component2() {
        return this.isTriggeredContext;
    }

    public final long component3() {
        return this.time;
    }

    public final long component4() {
        return this.expiredTime;
    }

    public final long component5() {
        return this.baseTime;
    }

    public final long component6() {
        return this.eventTime;
    }

    public final float component7() {
        return this.confidence;
    }

    public final boolean component8() {
        return this.isEnoughSampling;
    }

    public final TpoContextEvent copy(TpoContext tpoContext, boolean z2, long j10, long j11, long j12, long j13, float f10, boolean z3) {
        k.m(tpoContext, "tpoContext");
        return new TpoContextEvent(tpoContext, z2, j10, j11, j12, j13, f10, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof TpoContextEvent)) {
            return false;
        }
        TpoContextEvent tpoContextEvent = (TpoContextEvent) obj;
        return k.d(this.tpoContext, tpoContextEvent.tpoContext) && this.isTriggeredContext == tpoContextEvent.isTriggeredContext && this.time == tpoContextEvent.time && this.expiredTime == tpoContextEvent.expiredTime && this.baseTime == tpoContextEvent.baseTime && this.eventTime == tpoContextEvent.eventTime && Float.compare(this.confidence, tpoContextEvent.confidence) == 0 && this.isEnoughSampling == tpoContextEvent.isEnoughSampling;
    }

    public final long getBaseTime() {
        return this.baseTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getEventTime() {
        return this.eventTime;
    }

    public final long getExpiredTime() {
        return this.expiredTime;
    }

    public final long getTime() {
        return this.time;
    }

    public final TpoContext getTpoContext() {
        return this.tpoContext;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = this.tpoContext.hashCode() * 31;
        boolean z2 = this.isTriggeredContext;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int iG = e.g(this.confidence, e.h(this.eventTime, e.h(this.baseTime, e.h(this.expiredTime, e.h(this.time, (iHashCode + r10) * 31, 31), 31), 31), 31), 31);
        boolean z3 = this.isEnoughSampling;
        return iG + (z3 ? 1 : z3);
    }

    public final boolean isEnoughSampling() {
        return this.isEnoughSampling;
    }

    public final boolean isTriggeredContext() {
        return this.isTriggeredContext;
    }

    public String toString() {
        return "TpoContextEvent(tpoContext=" + this.tpoContext + ", isTriggeredContext=" + this.isTriggeredContext + ", time=" + this.time + ", expiredTime=" + this.expiredTime + ", baseTime=" + this.baseTime + ", eventTime=" + this.eventTime + ", confidence=" + this.confidence + ", isEnoughSampling=" + this.isEnoughSampling + ')';
    }

    public TpoContextEvent(TpoContext tpoContext, boolean z2, long j10, long j11, long j12, long j13, float f10, boolean z3) {
        k.m(tpoContext, "tpoContext");
        this.tpoContext = tpoContext;
        this.isTriggeredContext = z2;
        this.time = j10;
        this.expiredTime = j11;
        this.baseTime = j12;
        this.eventTime = j13;
        this.confidence = f10;
        this.isEnoughSampling = z3;
    }

    public /* synthetic */ TpoContextEvent(TpoContext tpoContext, boolean z2, long j10, long j11, long j12, long j13, float f10, boolean z3, int i6, f fVar) {
        this((i6 & 1) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i6 & 2) != 0 ? false : z2, (i6 & 4) != 0 ? -1L : j10, (i6 & 8) != 0 ? -1L : j11, (i6 & 16) != 0 ? -1L : j12, (i6 & 32) == 0 ? j13 : -1L, (i6 & 64) != 0 ? -1.0f : f10, (i6 & 128) == 0 ? z3 : false);
    }
}
