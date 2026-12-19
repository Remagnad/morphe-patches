package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

import android.support.v4.media.e;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import com.samsung.android.rubin.sdk.common.Tpo;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.TpoContextMapper;
import com.samsung.android.rubin.sdk.common.WeekType;
import com.samsung.android.rubin.sdk.common.WeekTypeMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class PreferredSetting {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "hit_count")
    private final int hitCount;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "setting_id")
    private final String settingId;

    @ContractKey(key = "start_time")
    private final long startTime;

    @ContractKey(key = "total_count")
    private final int totalCount;

    @ContractKey(key = "tpo_context")
    @ContractMapper(TpoContextMapper.class)
    private final TpoContext tpoContext;

    @ContractKey(key = "tpo_reference_id")
    private final long tpoReferenceId;

    @ContractKey(key = "updated_time")
    private final long updatedTime;

    @ContractKey(key = "value")
    private final int value;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public PreferredSetting() {
        this(0L, 0L, null, null, 0L, null, 0, 0.0f, false, 0, 0, 0L, 4095, null);
    }

    public final long component1() {
        return this.startTime;
    }

    public final int component10() {
        return this.hitCount;
    }

    public final int component11() {
        return this.totalCount;
    }

    public final long component12() {
        return this.updatedTime;
    }

    public final long component2() {
        return this.endTime;
    }

    public final WeekType component3() {
        return this.weekType;
    }

    public final TpoContext component4() {
        return this.tpoContext;
    }

    public final long component5() {
        return this.tpoReferenceId;
    }

    public final String component6() {
        return this.settingId;
    }

    public final int component7() {
        return this.value;
    }

    public final float component8() {
        return this.confidence;
    }

    public final boolean component9() {
        return this.isConfident;
    }

    public final PreferredSetting copy(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, int i6, float f10, boolean z2, int i10, int i11, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "settingId");
        return new PreferredSetting(j10, j11, weekType, tpoContext, j12, str, i6, f10, z2, i10, i11, j13);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PreferredSetting)) {
            return false;
        }
        PreferredSetting preferredSetting = (PreferredSetting) obj;
        return this.startTime == preferredSetting.startTime && this.endTime == preferredSetting.endTime && this.weekType == preferredSetting.weekType && k.d(this.tpoContext, preferredSetting.tpoContext) && this.tpoReferenceId == preferredSetting.tpoReferenceId && k.d(this.settingId, preferredSetting.settingId) && this.value == preferredSetting.value && Float.compare(this.confidence, preferredSetting.confidence) == 0 && this.isConfident == preferredSetting.isConfident && this.hitCount == preferredSetting.hitCount && this.totalCount == preferredSetting.totalCount && this.updatedTime == preferredSetting.updatedTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final int getHitCount() {
        return this.hitCount;
    }

    public final String getSettingId() {
        return this.settingId;
    }

    public final long getStartTime() {
        return this.startTime;
    }

    public final int getTotalCount() {
        return this.totalCount;
    }

    public final TpoContext getTpoContext() {
        return this.tpoContext;
    }

    public final long getTpoReferenceId() {
        return this.tpoReferenceId;
    }

    public final long getUpdatedTime() {
        return this.updatedTime;
    }

    public final int getValue() {
        return this.value;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v12, types: [int] */
    /* JADX WARN: Type inference failed for: r1v10, types: [int] */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v15 */
    public int hashCode() {
        int iG = e.g(this.confidence, i4.e.e(this.value, i4.e.f(this.settingId, e.h(this.tpoReferenceId, (this.tpoContext.hashCode() + ((this.weekType.hashCode() + e.h(this.endTime, Long.hashCode(this.startTime) * 31, 31)) * 31)) * 31, 31), 31), 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return Long.hashCode(this.updatedTime) + i4.e.e(this.totalCount, i4.e.e(this.hitCount, (iG + r10) * 31, 31), 31);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("PreferredSetting(startTime=");
        sb2.append(this.startTime);
        sb2.append(", endTime=");
        sb2.append(this.endTime);
        sb2.append(", weekType=");
        sb2.append(this.weekType);
        sb2.append(", tpoContext=");
        sb2.append(this.tpoContext);
        sb2.append(", tpoReferenceId=");
        sb2.append(this.tpoReferenceId);
        sb2.append(", settingId=");
        sb2.append(this.settingId);
        sb2.append(", value=");
        sb2.append(this.value);
        sb2.append(", confidence=");
        sb2.append(this.confidence);
        sb2.append(", isConfident=");
        sb2.append(this.isConfident);
        sb2.append(", hitCount=");
        sb2.append(this.hitCount);
        sb2.append(", totalCount=");
        sb2.append(this.totalCount);
        sb2.append(", updatedTime=");
        return i4.e.j(sb2, this.updatedTime, ')');
    }

    public PreferredSetting(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, int i6, float f10, boolean z2, int i10, int i11, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "settingId");
        this.startTime = j10;
        this.endTime = j11;
        this.weekType = weekType;
        this.tpoContext = tpoContext;
        this.tpoReferenceId = j12;
        this.settingId = str;
        this.value = i6;
        this.confidence = f10;
        this.isConfident = z2;
        this.hitCount = i10;
        this.totalCount = i11;
        this.updatedTime = j13;
    }

    public /* synthetic */ PreferredSetting(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, int i6, float f10, boolean z2, int i10, int i11, long j13, int i12, f fVar) {
        this((i12 & 1) != 0 ? -1L : j10, (i12 & 2) != 0 ? -1L : j11, (i12 & 4) != 0 ? WeekType.Companion.fromString("UNKNOWN") : weekType, (i12 & 8) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i12 & 16) != 0 ? -1L : j12, (i12 & 32) == 0 ? str : "UNKNOWN", (i12 & 64) != 0 ? -1 : i6, (i12 & 128) != 0 ? -1.0f : f10, (i12 & 256) != 0 ? false : z2, (i12 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? -1 : i10, (i12 & 1024) == 0 ? i11 : -1, (i12 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? -1L : j13);
    }
}
