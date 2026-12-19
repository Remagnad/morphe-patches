package com.google.api.services.youtube.model;

import com.google.api.client.json.GenericJson;
import com.google.api.client.util.Key;

/* JADX INFO: loaded from: classes.dex */
public final class GeoPoint extends GenericJson {

    @Key
    private Double altitude;

    @Key
    private Double latitude;

    @Key
    private Double longitude;

    public Double getAltitude() {
        return this.altitude;
    }

    public Double getLatitude() {
        return this.latitude;
    }

    public Double getLongitude() {
        return this.longitude;
    }

    public GeoPoint setAltitude(Double d3) {
        this.altitude = d3;
        return this;
    }

    public GeoPoint setLatitude(Double d3) {
        this.latitude = d3;
        return this;
    }

    public GeoPoint setLongitude(Double d3) {
        this.longitude = d3;
        return this;
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData
    public GeoPoint set(String str, Object obj) {
        return (GeoPoint) super.set(str, obj);
    }

    @Override // com.google.api.client.json.GenericJson, com.google.api.client.util.GenericData, java.util.AbstractMap
    public GeoPoint clone() {
        return (GeoPoint) super.clone();
    }
}
