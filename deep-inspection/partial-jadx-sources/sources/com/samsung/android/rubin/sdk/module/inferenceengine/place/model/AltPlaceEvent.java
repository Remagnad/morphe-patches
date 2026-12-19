package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class AltPlaceEvent {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "place_category")
    @ContractMapper(PlaceCategoryMapper.class)
    private final PlaceCategory placeCategory;

    @ContractKey(key = "place_id")
    private final long placeId;

    @ContractKey(key = "time")
    private final long time;

    @ContractKey(key = "timezone_id")
    private final String timezone;

    public AltPlaceEvent() {
        this(null, 0L, 0L, null, 0.0f, 31, null);
    }

    public static /* synthetic */ AltPlaceEvent copy$default(AltPlaceEvent altPlaceEvent, PlaceCategory placeCategory, long j10, long j11, String str, float f10, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            placeCategory = altPlaceEvent.placeCategory;
        }
        if ((i6 & 2) != 0) {
            j10 = altPlaceEvent.placeId;
        }
        long j12 = j10;
        if ((i6 & 4) != 0) {
            j11 = altPlaceEvent.time;
        }
        long j13 = j11;
        if ((i6 & 8) != 0) {
            str = altPlaceEvent.timezone;
        }
        String str2 = str;
        if ((i6 & 16) != 0) {
            f10 = altPlaceEvent.confidence;
        }
        return altPlaceEvent.copy(placeCategory, j12, j13, str2, f10);
    }

    public final PlaceCategory component1() {
        return this.placeCategory;
    }

    public final long component2() {
        return this.placeId;
    }

    public final long component3() {
        return this.time;
    }

    public final String component4() {
        return this.timezone;
    }

    public final float component5() {
        return this.confidence;
    }

    public final AltPlaceEvent copy(PlaceCategory placeCategory, long j10, long j11, String str, float f10) {
        k.m(placeCategory, "placeCategory");
        k.m(str, "timezone");
        return new AltPlaceEvent(placeCategory, j10, j11, str, f10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AltPlaceEvent)) {
            return false;
        }
        AltPlaceEvent altPlaceEvent = (AltPlaceEvent) obj;
        return this.placeCategory == altPlaceEvent.placeCategory && this.placeId == altPlaceEvent.placeId && this.time == altPlaceEvent.time && k.d(this.timezone, altPlaceEvent.timezone) && Float.compare(this.confidence, altPlaceEvent.confidence) == 0;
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

    public final long getTime() {
        return this.time;
    }

    public final String getTimezone() {
        return this.timezone;
    }

    public int hashCode() {
        return Float.hashCode(this.confidence) + e.f(this.timezone, android.support.v4.media.e.h(this.time, android.support.v4.media.e.h(this.placeId, this.placeCategory.hashCode() * 31, 31), 31), 31);
    }

    public String toString() {
        return "AltPlaceEvent(placeCategory=" + this.placeCategory + ", placeId=" + this.placeId + ", time=" + this.time + ", timezone=" + this.timezone + ", confidence=" + this.confidence + ')';
    }

    public AltPlaceEvent(PlaceCategory placeCategory, long j10, long j11, String str, float f10) {
        k.m(placeCategory, "placeCategory");
        k.m(str, "timezone");
        this.placeCategory = placeCategory;
        this.placeId = j10;
        this.time = j11;
        this.timezone = str;
        this.confidence = f10;
    }

    public /* synthetic */ AltPlaceEvent(PlaceCategory placeCategory, long j10, long j11, String str, float f10, int i6, f fVar) {
        this((i6 & 1) != 0 ? PlaceCategory.UNKNOWN : placeCategory, (i6 & 2) != 0 ? -1L : j10, (i6 & 4) == 0 ? j11 : -1L, (i6 & 8) != 0 ? "UNKNOWN" : str, (i6 & 16) != 0 ? -1.0f : f10);
    }
}
