package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.PlaceRegisteredType;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.PlaceRegisteredTypeMapper;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class CurrentPlaceEvent {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "place_category")
    @ContractMapper(PlaceCategoryMapper.class)
    private final PlaceCategory placeCategory;

    @ContractKey(key = "place_id")
    private final long placeId;

    @ContractKey(key = "registered_type")
    @ContractMapper(PlaceRegisteredTypeMapper.class)
    private final PlaceRegisteredType placeRegisteredType;

    @ContractKey(key = "time")
    private final long time;

    @ContractKey(key = "timezone_id")
    private final String timezone;

    public CurrentPlaceEvent() {
        this(null, null, 0L, 0L, null, 0.0f, 63, null);
    }

    public final PlaceCategory component1() {
        return this.placeCategory;
    }

    public final PlaceRegisteredType component2() {
        return this.placeRegisteredType;
    }

    public final long component3() {
        return this.placeId;
    }

    public final long component4() {
        return this.time;
    }

    public final String component5() {
        return this.timezone;
    }

    public final float component6() {
        return this.confidence;
    }

    public final CurrentPlaceEvent copy(PlaceCategory placeCategory, PlaceRegisteredType placeRegisteredType, long j10, long j11, String str, float f10) {
        k.m(placeCategory, "placeCategory");
        k.m(placeRegisteredType, "placeRegisteredType");
        k.m(str, "timezone");
        return new CurrentPlaceEvent(placeCategory, placeRegisteredType, j10, j11, str, f10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CurrentPlaceEvent)) {
            return false;
        }
        CurrentPlaceEvent currentPlaceEvent = (CurrentPlaceEvent) obj;
        return this.placeCategory == currentPlaceEvent.placeCategory && this.placeRegisteredType == currentPlaceEvent.placeRegisteredType && this.placeId == currentPlaceEvent.placeId && this.time == currentPlaceEvent.time && k.d(this.timezone, currentPlaceEvent.timezone) && Float.compare(this.confidence, currentPlaceEvent.confidence) == 0;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final PlaceCategory getPlaceCategory() {
        return this.placeCategory;
    }

    public final long getPlaceId() {
        return this.placeId;
    }

    public final PlaceRegisteredType getPlaceRegisteredType() {
        return this.placeRegisteredType;
    }

    public final long getTime() {
        return this.time;
    }

    public final String getTimezone() {
        return this.timezone;
    }

    public int hashCode() {
        return Float.hashCode(this.confidence) + e.f(this.timezone, android.support.v4.media.e.h(this.time, android.support.v4.media.e.h(this.placeId, (this.placeRegisteredType.hashCode() + (this.placeCategory.hashCode() * 31)) * 31, 31), 31), 31);
    }

    public String toString() {
        return "CurrentPlaceEvent(placeCategory=" + this.placeCategory + ", placeRegisteredType=" + this.placeRegisteredType + ", placeId=" + this.placeId + ", time=" + this.time + ", timezone=" + this.timezone + ", confidence=" + this.confidence + ')';
    }

    public CurrentPlaceEvent(PlaceCategory placeCategory, PlaceRegisteredType placeRegisteredType, long j10, long j11, String str, float f10) {
        k.m(placeCategory, "placeCategory");
        k.m(placeRegisteredType, "placeRegisteredType");
        k.m(str, "timezone");
        this.placeCategory = placeCategory;
        this.placeRegisteredType = placeRegisteredType;
        this.placeId = j10;
        this.time = j11;
        this.timezone = str;
        this.confidence = f10;
    }

    public /* synthetic */ CurrentPlaceEvent(PlaceCategory placeCategory, PlaceRegisteredType placeRegisteredType, long j10, long j11, String str, float f10, int i6, f fVar) {
        this((i6 & 1) != 0 ? PlaceCategory.UNKNOWN : placeCategory, (i6 & 2) != 0 ? PlaceRegisteredType.UNKNOWN : placeRegisteredType, (i6 & 4) != 0 ? -1L : j10, (i6 & 8) == 0 ? j11 : -1L, (i6 & 16) != 0 ? "UNKNOWN" : str, (i6 & 32) != 0 ? -1.0f : f10);
    }
}
