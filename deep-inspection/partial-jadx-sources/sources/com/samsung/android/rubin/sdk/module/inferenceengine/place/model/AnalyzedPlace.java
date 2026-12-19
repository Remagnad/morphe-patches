package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class AnalyzedPlace {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "is_periodic")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isPeriodic;

    @ContractKey(key = "latitude")
    private final double latitude;

    @ContractKey(key = "longitude")
    private final double longitude;

    @ContractKey(key = "place_category")
    @ContractMapper(PlaceCategoryMapper.class)
    private final PlaceCategory placeCategory;

    @ContractKey(key = "_id")
    private final long placeId;

    public AnalyzedPlace() {
        this(null, 0L, 0.0f, false, false, 0.0d, 0.0d, 127, null);
    }

    public final PlaceCategory component1() {
        return this.placeCategory;
    }

    public final long component2() {
        return this.placeId;
    }

    public final float component3() {
        return this.confidence;
    }

    public final boolean component4() {
        return this.isConfident;
    }

    public final boolean component5() {
        return this.isPeriodic;
    }

    public final double component6() {
        return this.latitude;
    }

    public final double component7() {
        return this.longitude;
    }

    public final AnalyzedPlace copy(PlaceCategory placeCategory, long j10, float f10, boolean z2, boolean z3, double d3, double d5) {
        k.m(placeCategory, "placeCategory");
        return new AnalyzedPlace(placeCategory, j10, f10, z2, z3, d3, d5);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof AnalyzedPlace)) {
            return false;
        }
        AnalyzedPlace analyzedPlace = (AnalyzedPlace) obj;
        return this.placeCategory == analyzedPlace.placeCategory && this.placeId == analyzedPlace.placeId && Float.compare(this.confidence, analyzedPlace.confidence) == 0 && this.isConfident == analyzedPlace.isConfident && this.isPeriodic == analyzedPlace.isPeriodic && Double.compare(this.latitude, analyzedPlace.latitude) == 0 && Double.compare(this.longitude, analyzedPlace.longitude) == 0;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final double getLatitude() {
        return this.latitude;
    }

    public final double getLongitude() {
        return this.longitude;
    }

    public final PlaceCategory getPlaceCategory() {
        return this.placeCategory;
    }

    public final long getPlaceId() {
        return this.placeId;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r0v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v4 */
    public int hashCode() {
        int iG = e.g(this.confidence, e.h(this.placeId, this.placeCategory.hashCode() * 31, 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iG + r10) * 31;
        boolean z3 = this.isPeriodic;
        return Double.hashCode(this.longitude) + ((Double.hashCode(this.latitude) + ((i6 + (z3 ? 1 : z3)) * 31)) * 31);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public final boolean isPeriodic() {
        return this.isPeriodic;
    }

    public String toString() {
        return "AnalyzedPlace(placeCategory=" + this.placeCategory + ", placeId=" + this.placeId + ", confidence=" + this.confidence + ", isConfident=" + this.isConfident + ", isPeriodic=" + this.isPeriodic + ", latitude=" + this.latitude + ", longitude=" + this.longitude + ')';
    }

    public AnalyzedPlace(PlaceCategory placeCategory, long j10, float f10, boolean z2, boolean z3, double d3, double d5) {
        k.m(placeCategory, "placeCategory");
        this.placeCategory = placeCategory;
        this.placeId = j10;
        this.confidence = f10;
        this.isConfident = z2;
        this.isPeriodic = z3;
        this.latitude = d3;
        this.longitude = d5;
    }

    public /* synthetic */ AnalyzedPlace(PlaceCategory placeCategory, long j10, float f10, boolean z2, boolean z3, double d3, double d5, int i6, f fVar) {
        this((i6 & 1) != 0 ? PlaceCategory.UNKNOWN : placeCategory, (i6 & 2) != 0 ? -1L : j10, (i6 & 4) != 0 ? -1.0f : f10, (i6 & 8) != 0 ? false : z2, (i6 & 16) == 0 ? z3 : false, (i6 & 32) != 0 ? Double.NaN : d3, (i6 & 64) == 0 ? d5 : Double.NaN);
    }
}
