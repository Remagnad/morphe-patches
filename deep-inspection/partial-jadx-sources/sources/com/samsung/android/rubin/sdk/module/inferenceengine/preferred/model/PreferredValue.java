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
public final class PreferredValue {

    @ContractKey(key = "category")
    @ContractMapper(ValueCategoryTypeMapper.class)
    private final ValueCategoryType category;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "extra")
    private final String extra;

    @ContractKey(key = "hit_count")
    private final int hitCount;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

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
    private final String value;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public PreferredValue() {
        this(0L, 0L, null, null, 0L, null, null, null, 0.0f, false, 0, 0, 0L, 8191, null);
    }

    public final long component1() {
        return this.startTime;
    }

    public final boolean component10() {
        return this.isConfident;
    }

    public final int component11() {
        return this.hitCount;
    }

    public final int component12() {
        return this.totalCount;
    }

    public final long component13() {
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

    public final ValueCategoryType component6() {
        return this.category;
    }

    public final String component7() {
        return this.value;
    }

    public final String component8() {
        return this.extra;
    }

    public final float component9() {
        return this.confidence;
    }

    public final PreferredValue copy(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, ValueCategoryType valueCategoryType, String str, String str2, float f10, boolean z2, int i6, int i10, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(valueCategoryType, "category");
        k.m(str, "value");
        k.m(str2, "extra");
        return new PreferredValue(j10, j11, weekType, tpoContext, j12, valueCategoryType, str, str2, f10, z2, i6, i10, j13);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PreferredValue)) {
            return false;
        }
        PreferredValue preferredValue = (PreferredValue) obj;
        return this.startTime == preferredValue.startTime && this.endTime == preferredValue.endTime && this.weekType == preferredValue.weekType && k.d(this.tpoContext, preferredValue.tpoContext) && this.tpoReferenceId == preferredValue.tpoReferenceId && this.category == preferredValue.category && k.d(this.value, preferredValue.value) && k.d(this.extra, preferredValue.extra) && Float.compare(this.confidence, preferredValue.confidence) == 0 && this.isConfident == preferredValue.isConfident && this.hitCount == preferredValue.hitCount && this.totalCount == preferredValue.totalCount && this.updatedTime == preferredValue.updatedTime;
    }

    public final ValueCategoryType getCategory() {
        return this.category;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final String getExtra() {
        return this.extra;
    }

    public final int getHitCount() {
        return this.hitCount;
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

    public final String getValue() {
        return this.value;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v13, types: [int] */
    /* JADX WARN: Type inference failed for: r1v13, types: [int] */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18 */
    public int hashCode() {
        int iG = e.g(this.confidence, i4.e.f(this.extra, i4.e.f(this.value, (this.category.hashCode() + e.h(this.tpoReferenceId, (this.tpoContext.hashCode() + ((this.weekType.hashCode() + e.h(this.endTime, Long.hashCode(this.startTime) * 31, 31)) * 31)) * 31, 31)) * 31, 31), 31), 31);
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
        StringBuilder sb2 = new StringBuilder("PreferredValue(startTime=");
        sb2.append(this.startTime);
        sb2.append(", endTime=");
        sb2.append(this.endTime);
        sb2.append(", weekType=");
        sb2.append(this.weekType);
        sb2.append(", tpoContext=");
        sb2.append(this.tpoContext);
        sb2.append(", tpoReferenceId=");
        sb2.append(this.tpoReferenceId);
        sb2.append(", category=");
        sb2.append(this.category);
        sb2.append(", value=");
        sb2.append(this.value);
        sb2.append(", extra=");
        sb2.append(this.extra);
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

    public PreferredValue(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, ValueCategoryType valueCategoryType, String str, String str2, float f10, boolean z2, int i6, int i10, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(valueCategoryType, "category");
        k.m(str, "value");
        k.m(str2, "extra");
        this.startTime = j10;
        this.endTime = j11;
        this.weekType = weekType;
        this.tpoContext = tpoContext;
        this.tpoReferenceId = j12;
        this.category = valueCategoryType;
        this.value = str;
        this.extra = str2;
        this.confidence = f10;
        this.isConfident = z2;
        this.hitCount = i6;
        this.totalCount = i10;
        this.updatedTime = j13;
    }

    public /* synthetic */ PreferredValue(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, ValueCategoryType valueCategoryType, String str, String str2, float f10, boolean z2, int i6, int i10, long j13, int i11, f fVar) {
        this((i11 & 1) != 0 ? -1L : j10, (i11 & 2) != 0 ? -1L : j11, (i11 & 4) != 0 ? WeekType.UNKNOWN : weekType, (i11 & 8) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i11 & 16) != 0 ? -1L : j12, (i11 & 32) != 0 ? ValueCategoryType.UNKNOWN : valueCategoryType, (i11 & 64) != 0 ? "UNKNOWN" : str, (i11 & 128) == 0 ? str2 : "UNKNOWN", (i11 & 256) != 0 ? -1.0f : f10, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? false : z2, (i11 & 1024) != 0 ? -1 : i6, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? -1 : i10, (i11 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? -1L : j13);
    }
}
