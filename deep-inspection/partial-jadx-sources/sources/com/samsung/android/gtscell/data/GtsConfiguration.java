package com.samsung.android.gtscell.data;

import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.media.e;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.internal.f;
import z7.b;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsConfiguration implements Parcelable {
    public static final Parcelable.Creator CREATOR = new Creator();

    @b(FieldName.CONFIG_BUILD_CHARACTERISTICS)
    private final String buildCharacteristics;

    @b(FieldName.CONFIG_CSC_COUNTRY_CODE)
    private final String cscCountryCode;

    @b(FieldName.CONFIG_CSC_SALES_CODE)
    private final String cscSalesCode;

    @b(FieldName.CONFIG_DEVICE_NAME)
    private final String deviceName;

    @b(FieldName.CONFIG_EXTRA)
    private final Map<String, String> extra;

    @b(FieldName.CONFIG_OS_VERSION)
    private final int osVersion;

    @b(FieldName.CONFIG_PACKAGE_NAME)
    private final String packageName;

    @b(FieldName.CONFIG_PACKAGE_VERSION_CODE)
    private final long packageVersionCode;

    @b(FieldName.CONFIG_PACKAGE_VERSION_NAME)
    private final String packageVersionName;

    @b(FieldName.CONFIG_PRODUCT_NAME)
    private final String productName;

    @b(FieldName.CONFIG_SEP_VERSION)
    private final int sepVersion;

    public static class Creator implements Parcelable.Creator {
        @Override // android.os.Parcelable.Creator
        public final Object createFromParcel(Parcel parcel) {
            k.n(parcel, "in");
            String string = parcel.readString();
            long j10 = parcel.readLong();
            String string2 = parcel.readString();
            String string3 = parcel.readString();
            String string4 = parcel.readString();
            String string5 = parcel.readString();
            String string6 = parcel.readString();
            String string7 = parcel.readString();
            int i6 = parcel.readInt();
            int i10 = parcel.readInt();
            int i11 = parcel.readInt();
            LinkedHashMap linkedHashMap = new LinkedHashMap(i11);
            while (i11 != 0) {
                linkedHashMap.put(parcel.readString(), parcel.readString());
                i11--;
            }
            return new GtsConfiguration(string, j10, string2, string3, string4, string5, string6, string7, i6, i10, linkedHashMap);
        }

        @Override // android.os.Parcelable.Creator
        public final Object[] newArray(int i6) {
            return new GtsConfiguration[i6];
        }
    }

    public GtsConfiguration(String str, long j10, String str2, String str3, String str4, String str5, String str6, String str7, int i6, int i10, Map<String, String> map) {
        k.n(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.n(str2, "packageVersionName");
        k.n(str3, "productName");
        k.n(str4, "deviceName");
        k.n(str5, "cscCountryCode");
        k.n(str6, "cscSalesCode");
        k.n(str7, "buildCharacteristics");
        k.n(map, "extra");
        this.packageName = str;
        this.packageVersionCode = j10;
        this.packageVersionName = str2;
        this.productName = str3;
        this.deviceName = str4;
        this.cscCountryCode = str5;
        this.cscSalesCode = str6;
        this.buildCharacteristics = str7;
        this.osVersion = i6;
        this.sepVersion = i10;
        this.extra = map;
    }

    public final String component1() {
        return this.packageName;
    }

    public final int component10() {
        return this.sepVersion;
    }

    public final Map<String, String> component11() {
        return this.extra;
    }

    public final long component2() {
        return this.packageVersionCode;
    }

    public final String component3() {
        return this.packageVersionName;
    }

    public final String component4() {
        return this.productName;
    }

    public final String component5() {
        return this.deviceName;
    }

    public final String component6() {
        return this.cscCountryCode;
    }

    public final String component7() {
        return this.cscSalesCode;
    }

    public final String component8() {
        return this.buildCharacteristics;
    }

    public final int component9() {
        return this.osVersion;
    }

    public final GtsConfiguration copy(String str, long j10, String str2, String str3, String str4, String str5, String str6, String str7, int i6, int i10, Map<String, String> map) {
        k.n(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.n(str2, "packageVersionName");
        k.n(str3, "productName");
        k.n(str4, "deviceName");
        k.n(str5, "cscCountryCode");
        k.n(str6, "cscSalesCode");
        k.n(str7, "buildCharacteristics");
        k.n(map, "extra");
        return new GtsConfiguration(str, j10, str2, str3, str4, str5, str6, str7, i6, i10, map);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsConfiguration)) {
            return false;
        }
        GtsConfiguration gtsConfiguration = (GtsConfiguration) obj;
        return k.d(this.packageName, gtsConfiguration.packageName) && this.packageVersionCode == gtsConfiguration.packageVersionCode && k.d(this.packageVersionName, gtsConfiguration.packageVersionName) && k.d(this.productName, gtsConfiguration.productName) && k.d(this.deviceName, gtsConfiguration.deviceName) && k.d(this.cscCountryCode, gtsConfiguration.cscCountryCode) && k.d(this.cscSalesCode, gtsConfiguration.cscSalesCode) && k.d(this.buildCharacteristics, gtsConfiguration.buildCharacteristics) && this.osVersion == gtsConfiguration.osVersion && this.sepVersion == gtsConfiguration.sepVersion && k.d(this.extra, gtsConfiguration.extra);
    }

    public final String getBuildCharacteristics() {
        return this.buildCharacteristics;
    }

    public final String getCscCountryCode() {
        return this.cscCountryCode;
    }

    public final String getCscSalesCode() {
        return this.cscSalesCode;
    }

    public final String getDeviceName() {
        return this.deviceName;
    }

    public final Map<String, String> getExtra() {
        return this.extra;
    }

    public final int getOsVersion() {
        return this.osVersion;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final long getPackageVersionCode() {
        return this.packageVersionCode;
    }

    public final String getPackageVersionName() {
        return this.packageVersionName;
    }

    public final String getProductName() {
        return this.productName;
    }

    public final int getSepVersion() {
        return this.sepVersion;
    }

    public int hashCode() {
        String str = this.packageName;
        int iH = e.h(this.packageVersionCode, (str != null ? str.hashCode() : 0) * 31, 31);
        String str2 = this.packageVersionName;
        int iHashCode = (iH + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.productName;
        int iHashCode2 = (iHashCode + (str3 != null ? str3.hashCode() : 0)) * 31;
        String str4 = this.deviceName;
        int iHashCode3 = (iHashCode2 + (str4 != null ? str4.hashCode() : 0)) * 31;
        String str5 = this.cscCountryCode;
        int iHashCode4 = (iHashCode3 + (str5 != null ? str5.hashCode() : 0)) * 31;
        String str6 = this.cscSalesCode;
        int iHashCode5 = (iHashCode4 + (str6 != null ? str6.hashCode() : 0)) * 31;
        String str7 = this.buildCharacteristics;
        int iE = i4.e.e(this.sepVersion, i4.e.e(this.osVersion, (iHashCode5 + (str7 != null ? str7.hashCode() : 0)) * 31, 31), 31);
        Map<String, String> map = this.extra;
        return iE + (map != null ? map.hashCode() : 0);
    }

    public String toString() {
        return "GtsConfiguration(packageName=" + this.packageName + ", packageVersionCode=" + this.packageVersionCode + ", packageVersionName=" + this.packageVersionName + ", productName=" + this.productName + ", deviceName=" + this.deviceName + ", cscCountryCode=" + this.cscCountryCode + ", cscSalesCode=" + this.cscSalesCode + ", buildCharacteristics=" + this.buildCharacteristics + ", osVersion=" + this.osVersion + ", sepVersion=" + this.sepVersion + ", extra=" + this.extra + ")";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.n(parcel, "parcel");
        parcel.writeString(this.packageName);
        parcel.writeLong(this.packageVersionCode);
        parcel.writeString(this.packageVersionName);
        parcel.writeString(this.productName);
        parcel.writeString(this.deviceName);
        parcel.writeString(this.cscCountryCode);
        parcel.writeString(this.cscSalesCode);
        parcel.writeString(this.buildCharacteristics);
        parcel.writeInt(this.osVersion);
        parcel.writeInt(this.sepVersion);
        Map<String, String> map = this.extra;
        parcel.writeInt(map.size());
        for (Map.Entry<String, String> entry : map.entrySet()) {
            parcel.writeString(entry.getKey());
            parcel.writeString(entry.getValue());
        }
    }

    public /* synthetic */ GtsConfiguration(String str, long j10, String str2, String str3, String str4, String str5, String str6, String str7, int i6, int i10, Map map, int i11, f fVar) {
        this(str, j10, str2, str3, str4, str5, str6, str7, i6, i10, (i11 & 1024) != 0 ? new LinkedHashMap() : map);
    }
}
