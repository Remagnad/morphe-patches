package com.samsung.android.rubin.sdk.module.inferenceengine.driving.model;

import android.support.v4.media.e;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.PlaceRegisteredType;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.PlaceRegisteredTypeMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class DrivingEvent {

    @ContractKey(key = "parking_longitude")
    private final double ParkingLongitude;

    @ContractKey(key = "car_id")
    private final String carId;

    @ContractKey(key = "driving_status")
    @ContractMapper(DrivingStateMapper.class)
    private final DrivingState drivingState;

    @ContractKey(key = "parking_latitude")
    private final double parkingLatitude;

    @ContractKey(key = "place_id")
    private final long placeId;

    @ContractKey(key = "registered_type")
    @ContractMapper(PlaceRegisteredTypeMapper.class)
    private final PlaceRegisteredType registeredType;

    @ContractKey(key = "time")
    private final long time;

    public DrivingEvent() {
        this(null, 0L, null, null, 0L, 0.0d, 0.0d, 127, null);
    }

    public final PlaceRegisteredType component1() {
        return this.registeredType;
    }

    public final long component2() {
        return this.placeId;
    }

    public final String component3() {
        return this.carId;
    }

    public final DrivingState component4() {
        return this.drivingState;
    }

    public final long component5() {
        return this.time;
    }

    public final double component6() {
        return this.parkingLatitude;
    }

    public final double component7() {
        return this.ParkingLongitude;
    }

    public final DrivingEvent copy(PlaceRegisteredType placeRegisteredType, long j10, String str, DrivingState drivingState, long j11, double d3, double d5) {
        k.m(placeRegisteredType, "registeredType");
        k.m(str, "carId");
        k.m(drivingState, "drivingState");
        return new DrivingEvent(placeRegisteredType, j10, str, drivingState, j11, d3, d5);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DrivingEvent)) {
            return false;
        }
        DrivingEvent drivingEvent = (DrivingEvent) obj;
        return this.registeredType == drivingEvent.registeredType && this.placeId == drivingEvent.placeId && k.d(this.carId, drivingEvent.carId) && this.drivingState == drivingEvent.drivingState && this.time == drivingEvent.time && Double.compare(this.parkingLatitude, drivingEvent.parkingLatitude) == 0 && Double.compare(this.ParkingLongitude, drivingEvent.ParkingLongitude) == 0;
    }

    public final String getCarId() {
        return this.carId;
    }

    public final DrivingState getDrivingState() {
        return this.drivingState;
    }

    public final double getParkingLatitude() {
        return this.parkingLatitude;
    }

    public final double getParkingLongitude() {
        return this.ParkingLongitude;
    }

    public final long getPlaceId() {
        return this.placeId;
    }

    public final PlaceRegisteredType getRegisteredType() {
        return this.registeredType;
    }

    public final long getTime() {
        return this.time;
    }

    public int hashCode() {
        return Double.hashCode(this.ParkingLongitude) + ((Double.hashCode(this.parkingLatitude) + e.h(this.time, (this.drivingState.hashCode() + i4.e.f(this.carId, e.h(this.placeId, this.registeredType.hashCode() * 31, 31), 31)) * 31, 31)) * 31);
    }

    public String toString() {
        return "DrivingEvent(registeredType=" + this.registeredType + ", placeId=" + this.placeId + ", carId=" + this.carId + ", drivingState=" + this.drivingState + ", time=" + this.time + ", parkingLatitude=" + this.parkingLatitude + ", ParkingLongitude=" + this.ParkingLongitude + ')';
    }

    public DrivingEvent(PlaceRegisteredType placeRegisteredType, long j10, String str, DrivingState drivingState, long j11, double d3, double d5) {
        k.m(placeRegisteredType, "registeredType");
        k.m(str, "carId");
        k.m(drivingState, "drivingState");
        this.registeredType = placeRegisteredType;
        this.placeId = j10;
        this.carId = str;
        this.drivingState = drivingState;
        this.time = j11;
        this.parkingLatitude = d3;
        this.ParkingLongitude = d5;
    }

    public /* synthetic */ DrivingEvent(PlaceRegisteredType placeRegisteredType, long j10, String str, DrivingState drivingState, long j11, double d3, double d5, int i6, f fVar) {
        this((i6 & 1) != 0 ? PlaceRegisteredType.UNKNOWN : placeRegisteredType, (i6 & 2) != 0 ? -1L : j10, (i6 & 4) != 0 ? "UNKNOWN" : str, (i6 & 8) != 0 ? DrivingState.UNKNOWN : drivingState, (i6 & 16) == 0 ? j11 : -1L, (i6 & 32) != 0 ? Double.NaN : d3, (i6 & 64) == 0 ? d5 : Double.NaN);
    }
}
