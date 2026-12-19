package com.samsung.android.gtscell.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import z7.b;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsStorePackage implements Parcelable {
    public static final Parcelable.Creator CREATOR = new Creator();

    @b(FieldName.ITEM_STORE_CONTENT_TYPE)
    private final String contentType;

    @b(FieldName.ITEM_STORE_PACKAGE)
    private final String packageName;

    public static class Creator implements Parcelable.Creator {
        @Override // android.os.Parcelable.Creator
        public final Object createFromParcel(Parcel parcel) {
            k.n(parcel, "in");
            return new GtsStorePackage(parcel.readString(), parcel.readString());
        }

        @Override // android.os.Parcelable.Creator
        public final Object[] newArray(int i6) {
            return new GtsStorePackage[i6];
        }
    }

    public GtsStorePackage(String str, String str2) {
        k.n(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.packageName = str;
        this.contentType = str2;
    }

    public static /* synthetic */ GtsStorePackage copy$default(GtsStorePackage gtsStorePackage, String str, String str2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = gtsStorePackage.packageName;
        }
        if ((i6 & 2) != 0) {
            str2 = gtsStorePackage.contentType;
        }
        return gtsStorePackage.copy(str, str2);
    }

    public final String component1() {
        return this.packageName;
    }

    public final String component2() {
        return this.contentType;
    }

    public final GtsStorePackage copy(String str, String str2) {
        k.n(str, ParserConstants.ATTR_PACKAGE_NAME);
        return new GtsStorePackage(str, str2);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsStorePackage)) {
            return false;
        }
        GtsStorePackage gtsStorePackage = (GtsStorePackage) obj;
        return k.d(this.packageName, gtsStorePackage.packageName) && k.d(this.contentType, gtsStorePackage.contentType);
    }

    public final String getContentType() {
        return this.contentType;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public int hashCode() {
        String str = this.packageName;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        String str2 = this.contentType;
        return iHashCode + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GtsStorePackage(packageName=");
        sb2.append(this.packageName);
        sb2.append(", contentType=");
        return a.m(sb2, this.contentType, ")");
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.n(parcel, "parcel");
        parcel.writeString(this.packageName);
        parcel.writeString(this.contentType);
    }
}
