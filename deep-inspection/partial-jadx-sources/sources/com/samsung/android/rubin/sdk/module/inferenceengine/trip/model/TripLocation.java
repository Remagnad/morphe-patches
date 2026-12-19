package com.samsung.android.rubin.sdk.module.inferenceengine.trip.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.database.TableInfo;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class TripLocation {

    @ContractKey(key = "latitude")
    private final double latitude;

    @ContractKey(key = "longitude")
    private final double longitude;

    @ContractKey(key = TableInfo.COLUMN_NAME_TIMESTAMP)
    private final long timestamp;

    @ContractKey(key = "timezone_id")
    private final String timezone;

    public TripLocation() {
        this(0.0d, 0.0d, 0L, null, 15, null);
    }

    public final double component1() {
        return this.latitude;
    }

    public final double component2() {
        return this.longitude;
    }

    public final long component3() {
        return this.timestamp;
    }

    public final String component4() {
        return this.timezone;
    }

    public final TripLocation copy(double d3, double d5, long j10, String str) {
        k.m(str, "timezone");
        return new TripLocation(d3, d5, j10, str);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof TripLocation)) {
            return false;
        }
        TripLocation tripLocation = (TripLocation) obj;
        return Double.compare(this.latitude, tripLocation.latitude) == 0 && Double.compare(this.longitude, tripLocation.longitude) == 0 && this.timestamp == tripLocation.timestamp && k.d(this.timezone, tripLocation.timezone);
    }

    public final double getLatitude() {
        return this.latitude;
    }

    public final double getLongitude() {
        return this.longitude;
    }

    public final long getTimestamp() {
        return this.timestamp;
    }

    public final String getTimezone() {
        return this.timezone;
    }

    public int hashCode() {
        return this.timezone.hashCode() + e.h(this.timestamp, (Double.hashCode(this.longitude) + (Double.hashCode(this.latitude) * 31)) * 31, 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("TripLocation(latitude=");
        sb2.append(this.latitude);
        sb2.append(", longitude=");
        sb2.append(this.longitude);
        sb2.append(", timestamp=");
        sb2.append(this.timestamp);
        sb2.append(", timezone=");
        return i4.e.k(sb2, this.timezone, ')');
    }

    public TripLocation(double d3, double d5, long j10, String str) {
        k.m(str, "timezone");
        this.latitude = d3;
        this.longitude = d5;
        this.timestamp = j10;
        this.timezone = str;
    }

    public /* synthetic */ TripLocation(double d3, double d5, long j10, String str, int i6, f fVar) {
        this((i6 & 1) != 0 ? Double.NaN : d3, (i6 & 2) != 0 ? Double.NaN : d5, (i6 & 4) != 0 ? -1L : j10, (i6 & 8) != 0 ? "UNKNOWN" : str);
    }
}
