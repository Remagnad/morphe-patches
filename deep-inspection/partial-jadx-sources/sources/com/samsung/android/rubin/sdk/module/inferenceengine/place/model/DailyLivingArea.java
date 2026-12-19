package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import com.samsung.android.rubin.sdk.common.ContractKey;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class DailyLivingArea {

    @ContractKey(key = "end_lat")
    private final double endLatitude;

    @ContractKey(key = "end_lng")
    private final double endLongitude;

    @ContractKey(key = "geohash")
    private final String geoHash;

    @ContractKey(key = "start_lat")
    private final double startLatitude;

    @ContractKey(key = "start_lng")
    private final double startLongitude;

    public DailyLivingArea() {
        this(null, 0.0d, 0.0d, 0.0d, 0.0d, 31, null);
    }

    public final String component1() {
        return this.geoHash;
    }

    public final double component2() {
        return this.startLatitude;
    }

    public final double component3() {
        return this.startLongitude;
    }

    public final double component4() {
        return this.endLatitude;
    }

    public final double component5() {
        return this.endLongitude;
    }

    public final DailyLivingArea copy(String str, double d3, double d5, double d10, double d11) {
        k.m(str, "geoHash");
        return new DailyLivingArea(str, d3, d5, d10, d11);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DailyLivingArea)) {
            return false;
        }
        DailyLivingArea dailyLivingArea = (DailyLivingArea) obj;
        return k.d(this.geoHash, dailyLivingArea.geoHash) && Double.compare(this.startLatitude, dailyLivingArea.startLatitude) == 0 && Double.compare(this.startLongitude, dailyLivingArea.startLongitude) == 0 && Double.compare(this.endLatitude, dailyLivingArea.endLatitude) == 0 && Double.compare(this.endLongitude, dailyLivingArea.endLongitude) == 0;
    }

    public final double getEndLatitude() {
        return this.endLatitude;
    }

    public final double getEndLongitude() {
        return this.endLongitude;
    }

    public final String getGeoHash() {
        return this.geoHash;
    }

    public final double getStartLatitude() {
        return this.startLatitude;
    }

    public final double getStartLongitude() {
        return this.startLongitude;
    }

    public int hashCode() {
        return Double.hashCode(this.endLongitude) + ((Double.hashCode(this.endLatitude) + ((Double.hashCode(this.startLongitude) + ((Double.hashCode(this.startLatitude) + (this.geoHash.hashCode() * 31)) * 31)) * 31)) * 31);
    }

    public String toString() {
        return "DailyLivingArea(geoHash=" + this.geoHash + ", startLatitude=" + this.startLatitude + ", startLongitude=" + this.startLongitude + ", endLatitude=" + this.endLatitude + ", endLongitude=" + this.endLongitude + ')';
    }

    public DailyLivingArea(String str, double d3, double d5, double d10, double d11) {
        k.m(str, "geoHash");
        this.geoHash = str;
        this.startLatitude = d3;
        this.startLongitude = d5;
        this.endLatitude = d10;
        this.endLongitude = d11;
    }

    public /* synthetic */ DailyLivingArea(String str, double d3, double d5, double d10, double d11, int i6, f fVar) {
        this((i6 & 1) != 0 ? "UNKNOWN" : str, (i6 & 2) != 0 ? Double.NaN : d3, (i6 & 4) != 0 ? Double.NaN : d5, (i6 & 8) != 0 ? Double.NaN : d10, (i6 & 16) == 0 ? d11 : Double.NaN);
    }
}
