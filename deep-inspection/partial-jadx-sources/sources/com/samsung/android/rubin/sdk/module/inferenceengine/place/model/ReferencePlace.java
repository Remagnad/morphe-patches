package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ReferencePlace {

    @ContractKey(key = "bluetooth_address")
    private final String bluetoothAddress;

    @ContractKey(key = "bluetooth_name")
    private final String bluetoothName;

    @ContractKey(key = "latitude")
    private final double latitude;

    @ContractKey(key = "longitude")
    private final double longitude;

    @ContractKey(key = "place_category")
    @ContractMapper(PlaceCategoryMapper.class)
    private final PlaceCategory placeCategory;

    @ContractKey(key = "wifi_bssid")
    private final String wifiBSSID;

    @ContractKey(key = "wifi_name")
    private final String wifiName;

    public ReferencePlace() {
        this(null, 0.0d, 0.0d, null, null, null, null, 127, null);
    }

    public final PlaceCategory component1() {
        return this.placeCategory;
    }

    public final double component2() {
        return this.latitude;
    }

    public final double component3() {
        return this.longitude;
    }

    public final String component4() {
        return this.bluetoothName;
    }

    public final String component5() {
        return this.bluetoothAddress;
    }

    public final String component6() {
        return this.wifiName;
    }

    public final String component7() {
        return this.wifiBSSID;
    }

    public final ReferencePlace copy(PlaceCategory placeCategory, double d3, double d5, String str, String str2, String str3, String str4) {
        k.m(placeCategory, "placeCategory");
        k.m(str, "bluetoothName");
        k.m(str2, "bluetoothAddress");
        k.m(str3, "wifiName");
        k.m(str4, "wifiBSSID");
        return new ReferencePlace(placeCategory, d3, d5, str, str2, str3, str4);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ReferencePlace)) {
            return false;
        }
        ReferencePlace referencePlace = (ReferencePlace) obj;
        return this.placeCategory == referencePlace.placeCategory && Double.compare(this.latitude, referencePlace.latitude) == 0 && Double.compare(this.longitude, referencePlace.longitude) == 0 && k.d(this.bluetoothName, referencePlace.bluetoothName) && k.d(this.bluetoothAddress, referencePlace.bluetoothAddress) && k.d(this.wifiName, referencePlace.wifiName) && k.d(this.wifiBSSID, referencePlace.wifiBSSID);
    }

    public final String getBluetoothAddress() {
        return this.bluetoothAddress;
    }

    public final String getBluetoothName() {
        return this.bluetoothName;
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

    public final String getWifiBSSID() {
        return this.wifiBSSID;
    }

    public final String getWifiName() {
        return this.wifiName;
    }

    public int hashCode() {
        return this.wifiBSSID.hashCode() + e.f(this.wifiName, e.f(this.bluetoothAddress, e.f(this.bluetoothName, (Double.hashCode(this.longitude) + ((Double.hashCode(this.latitude) + (this.placeCategory.hashCode() * 31)) * 31)) * 31, 31), 31), 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("ReferencePlace(placeCategory=");
        sb2.append(this.placeCategory);
        sb2.append(", latitude=");
        sb2.append(this.latitude);
        sb2.append(", longitude=");
        sb2.append(this.longitude);
        sb2.append(", bluetoothName=");
        sb2.append(this.bluetoothName);
        sb2.append(", bluetoothAddress=");
        sb2.append(this.bluetoothAddress);
        sb2.append(", wifiName=");
        sb2.append(this.wifiName);
        sb2.append(", wifiBSSID=");
        return e.k(sb2, this.wifiBSSID, ')');
    }

    public ReferencePlace(PlaceCategory placeCategory, double d3, double d5, String str, String str2, String str3, String str4) {
        k.m(placeCategory, "placeCategory");
        k.m(str, "bluetoothName");
        k.m(str2, "bluetoothAddress");
        k.m(str3, "wifiName");
        k.m(str4, "wifiBSSID");
        this.placeCategory = placeCategory;
        this.latitude = d3;
        this.longitude = d5;
        this.bluetoothName = str;
        this.bluetoothAddress = str2;
        this.wifiName = str3;
        this.wifiBSSID = str4;
    }

    public /* synthetic */ ReferencePlace(PlaceCategory placeCategory, double d3, double d5, String str, String str2, String str3, String str4, int i6, f fVar) {
        this((i6 & 1) != 0 ? PlaceCategory.UNKNOWN : placeCategory, (i6 & 2) != 0 ? Double.NaN : d3, (i6 & 4) == 0 ? d5 : Double.NaN, (i6 & 8) != 0 ? "UNKNOWN" : str, (i6 & 16) != 0 ? "UNKNOWN" : str2, (i6 & 32) != 0 ? "UNKNOWN" : str3, (i6 & 64) == 0 ? str4 : "UNKNOWN");
    }
}
