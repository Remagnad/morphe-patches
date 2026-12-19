package com.samsung.android.gtscell.data;

import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import z7.b;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsStoreContents implements Parcelable {
    public static final Parcelable.Creator CREATOR = new Creator();

    @b(FieldName.ITEM_STORE_PACKAGES)
    private final List<GtsStorePackage> packages;

    @b(FieldName.ITEM_STORE_TYPE)
    private final String typeName;

    public static class Creator implements Parcelable.Creator {
        @Override // android.os.Parcelable.Creator
        public final Object createFromParcel(Parcel parcel) {
            k.n(parcel, "in");
            String string = parcel.readString();
            int i6 = parcel.readInt();
            ArrayList arrayList = new ArrayList(i6);
            while (i6 != 0) {
                arrayList.add((GtsStorePackage) GtsStorePackage.CREATOR.createFromParcel(parcel));
                i6--;
            }
            return new GtsStoreContents(string, arrayList);
        }

        @Override // android.os.Parcelable.Creator
        public final Object[] newArray(int i6) {
            return new GtsStoreContents[i6];
        }
    }

    public GtsStoreContents(String str, List<GtsStorePackage> list) {
        k.n(str, "typeName");
        k.n(list, "packages");
        this.typeName = str;
        this.packages = list;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GtsStoreContents copy$default(GtsStoreContents gtsStoreContents, String str, List list, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = gtsStoreContents.typeName;
        }
        if ((i6 & 2) != 0) {
            list = gtsStoreContents.packages;
        }
        return gtsStoreContents.copy(str, list);
    }

    public final String component1() {
        return this.typeName;
    }

    public final List<GtsStorePackage> component2() {
        return this.packages;
    }

    public final GtsStoreContents copy(String str, List<GtsStorePackage> list) {
        k.n(str, "typeName");
        k.n(list, "packages");
        return new GtsStoreContents(str, list);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsStoreContents)) {
            return false;
        }
        GtsStoreContents gtsStoreContents = (GtsStoreContents) obj;
        return k.d(this.typeName, gtsStoreContents.typeName) && k.d(this.packages, gtsStoreContents.packages);
    }

    public final List<GtsStorePackage> getPackages() {
        return this.packages;
    }

    public final GtsStoreType getType() {
        try {
            return GtsStoreType.valueOf(this.typeName);
        } catch (Exception unused) {
            return GtsStoreType.NONE;
        }
    }

    public final String getTypeName() {
        return this.typeName;
    }

    public int hashCode() {
        String str = this.typeName;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        List<GtsStorePackage> list = this.packages;
        return iHashCode + (list != null ? list.hashCode() : 0);
    }

    public String toString() {
        return "GtsStoreContents(typeName=" + this.typeName + ", packages=" + this.packages + ")";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.n(parcel, "parcel");
        parcel.writeString(this.typeName);
        List<GtsStorePackage> list = this.packages;
        parcel.writeInt(list.size());
        Iterator<GtsStorePackage> it = list.iterator();
        while (it.hasNext()) {
            it.next().writeToParcel(parcel, 0);
        }
    }
}
