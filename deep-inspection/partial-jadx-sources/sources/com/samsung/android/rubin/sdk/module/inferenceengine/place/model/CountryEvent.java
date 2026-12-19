package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class CountryEvent {

    @ContractKey(key = "country_type")
    @ContractMapper(CountryTypeMapper.class)
    private final CountryType countryType;

    @ContractKey(key = "current_country")
    private final String currentCountry;

    @ContractKey(key = "home_country")
    private final String homeCountry;

    @ContractKey(key = "time")
    private final long time;

    public CountryEvent() {
        this(null, null, null, 0L, 15, null);
    }

    public static /* synthetic */ CountryEvent copy$default(CountryEvent countryEvent, CountryType countryType, String str, String str2, long j10, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            countryType = countryEvent.countryType;
        }
        if ((i6 & 2) != 0) {
            str = countryEvent.currentCountry;
        }
        String str3 = str;
        if ((i6 & 4) != 0) {
            str2 = countryEvent.homeCountry;
        }
        String str4 = str2;
        if ((i6 & 8) != 0) {
            j10 = countryEvent.time;
        }
        return countryEvent.copy(countryType, str3, str4, j10);
    }

    public final CountryType component1() {
        return this.countryType;
    }

    public final String component2() {
        return this.currentCountry;
    }

    public final String component3() {
        return this.homeCountry;
    }

    public final long component4() {
        return this.time;
    }

    public final CountryEvent copy(CountryType countryType, String str, String str2, long j10) {
        k.m(countryType, "countryType");
        k.m(str, "currentCountry");
        k.m(str2, "homeCountry");
        return new CountryEvent(countryType, str, str2, j10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CountryEvent)) {
            return false;
        }
        CountryEvent countryEvent = (CountryEvent) obj;
        return this.countryType == countryEvent.countryType && k.d(this.currentCountry, countryEvent.currentCountry) && k.d(this.homeCountry, countryEvent.homeCountry) && this.time == countryEvent.time;
    }

    public final CountryType getCountryType() {
        return this.countryType;
    }

    public final String getCurrentCountry() {
        return this.currentCountry;
    }

    public final String getHomeCountry() {
        return this.homeCountry;
    }

    public final long getTime() {
        return this.time;
    }

    public int hashCode() {
        return Long.hashCode(this.time) + e.f(this.homeCountry, e.f(this.currentCountry, this.countryType.hashCode() * 31, 31), 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("CountryEvent(countryType=");
        sb2.append(this.countryType);
        sb2.append(", currentCountry=");
        sb2.append(this.currentCountry);
        sb2.append(", homeCountry=");
        sb2.append(this.homeCountry);
        sb2.append(", time=");
        return e.j(sb2, this.time, ')');
    }

    public CountryEvent(CountryType countryType, String str, String str2, long j10) {
        k.m(countryType, "countryType");
        k.m(str, "currentCountry");
        k.m(str2, "homeCountry");
        this.countryType = countryType;
        this.currentCountry = str;
        this.homeCountry = str2;
        this.time = j10;
    }

    public /* synthetic */ CountryEvent(CountryType countryType, String str, String str2, long j10, int i6, f fVar) {
        this((i6 & 1) != 0 ? CountryType.UNKNOWN : countryType, (i6 & 2) != 0 ? "UNKNOWN" : str, (i6 & 4) == 0 ? str2 : "UNKNOWN", (i6 & 8) != 0 ? -1L : j10);
    }
}
