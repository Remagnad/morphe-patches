package com.samsung.android.gtscell.data.cell;

import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.ui.common.parser.a;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.gtscell.data.GtsCellProviderInfo;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsExpressionGroup;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import z7.b;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsExpressionCell implements Parcelable {
    private static final int VERSION = 1;

    @b("category")
    private final String category;

    @b(FieldName.CONFIG)
    private final GtsConfiguration configuration;

    @b(FieldName.ITEMS)
    private final List<GtsExpressionGroup> groups;

    @b(FieldName.PRIVATE_CATEGORY)
    private final String privateCategory;

    @b(FieldName.PROVIDER_INFO)
    private final GtsCellProviderInfo providerInfo;

    @b("version")
    private final int version;
    public static final Companion Companion = new Companion(null);
    public static final Parcelable.Creator CREATOR = new Creator();

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static class Creator implements Parcelable.Creator {
        @Override // android.os.Parcelable.Creator
        public final Object createFromParcel(Parcel parcel) {
            k.n(parcel, "in");
            String string = parcel.readString();
            GtsConfiguration gtsConfiguration = (GtsConfiguration) GtsConfiguration.CREATOR.createFromParcel(parcel);
            GtsCellProviderInfo gtsCellProviderInfo = (GtsCellProviderInfo) GtsCellProviderInfo.CREATOR.createFromParcel(parcel);
            int i6 = parcel.readInt();
            ArrayList arrayList = new ArrayList(i6);
            while (i6 != 0) {
                arrayList.add((GtsExpressionGroup) GtsExpressionGroup.CREATOR.createFromParcel(parcel));
                i6--;
            }
            return new GtsExpressionCell(string, gtsConfiguration, gtsCellProviderInfo, arrayList, parcel.readString(), parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        public final Object[] newArray(int i6) {
            return new GtsExpressionCell[i6];
        }
    }

    public GtsExpressionCell(String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List<GtsExpressionGroup> list, String str2, int i6) {
        k.n(str, "category");
        k.n(gtsConfiguration, "configuration");
        k.n(gtsCellProviderInfo, "providerInfo");
        k.n(list, "groups");
        this.category = str;
        this.configuration = gtsConfiguration;
        this.providerInfo = gtsCellProviderInfo;
        this.groups = list;
        this.privateCategory = str2;
        this.version = i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GtsExpressionCell copy$default(GtsExpressionCell gtsExpressionCell, String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List list, String str2, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = gtsExpressionCell.category;
        }
        if ((i10 & 2) != 0) {
            gtsConfiguration = gtsExpressionCell.configuration;
        }
        GtsConfiguration gtsConfiguration2 = gtsConfiguration;
        if ((i10 & 4) != 0) {
            gtsCellProviderInfo = gtsExpressionCell.providerInfo;
        }
        GtsCellProviderInfo gtsCellProviderInfo2 = gtsCellProviderInfo;
        if ((i10 & 8) != 0) {
            list = gtsExpressionCell.groups;
        }
        List list2 = list;
        if ((i10 & 16) != 0) {
            str2 = gtsExpressionCell.privateCategory;
        }
        String str3 = str2;
        if ((i10 & 32) != 0) {
            i6 = gtsExpressionCell.version;
        }
        return gtsExpressionCell.copy(str, gtsConfiguration2, gtsCellProviderInfo2, list2, str3, i6);
    }

    public final String component1() {
        return this.category;
    }

    public final GtsConfiguration component2() {
        return this.configuration;
    }

    public final GtsCellProviderInfo component3() {
        return this.providerInfo;
    }

    public final List<GtsExpressionGroup> component4() {
        return this.groups;
    }

    public final String component5() {
        return this.privateCategory;
    }

    public final int component6() {
        return this.version;
    }

    public final GtsExpressionCell copy(String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List<GtsExpressionGroup> list, String str2, int i6) {
        k.n(str, "category");
        k.n(gtsConfiguration, "configuration");
        k.n(gtsCellProviderInfo, "providerInfo");
        k.n(list, "groups");
        return new GtsExpressionCell(str, gtsConfiguration, gtsCellProviderInfo, list, str2, i6);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsExpressionCell)) {
            return false;
        }
        GtsExpressionCell gtsExpressionCell = (GtsExpressionCell) obj;
        return k.d(this.category, gtsExpressionCell.category) && k.d(this.configuration, gtsExpressionCell.configuration) && k.d(this.providerInfo, gtsExpressionCell.providerInfo) && k.d(this.groups, gtsExpressionCell.groups) && k.d(this.privateCategory, gtsExpressionCell.privateCategory) && this.version == gtsExpressionCell.version;
    }

    public final String getCategory() {
        return this.category;
    }

    public final GtsConfiguration getConfiguration() {
        return this.configuration;
    }

    public final int getExpressionCount() {
        Iterator<T> it = this.groups.iterator();
        int size = 0;
        while (it.hasNext()) {
            size += ((GtsExpressionGroup) it.next()).getExpressions().size();
        }
        return size;
    }

    public final List<GtsExpressionGroup> getGroups() {
        return this.groups;
    }

    public final String getPrivateCategory() {
        return this.privateCategory;
    }

    public final GtsCellProviderInfo getProviderInfo() {
        return this.providerInfo;
    }

    public final int getVersion() {
        return this.version;
    }

    public int hashCode() {
        String str = this.category;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        GtsConfiguration gtsConfiguration = this.configuration;
        int iHashCode2 = (iHashCode + (gtsConfiguration != null ? gtsConfiguration.hashCode() : 0)) * 31;
        GtsCellProviderInfo gtsCellProviderInfo = this.providerInfo;
        int iHashCode3 = (iHashCode2 + (gtsCellProviderInfo != null ? gtsCellProviderInfo.hashCode() : 0)) * 31;
        List<GtsExpressionGroup> list = this.groups;
        int iHashCode4 = (iHashCode3 + (list != null ? list.hashCode() : 0)) * 31;
        String str2 = this.privateCategory;
        return Integer.hashCode(this.version) + ((iHashCode4 + (str2 != null ? str2.hashCode() : 0)) * 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GtsExpressionCell(category=");
        sb2.append(this.category);
        sb2.append(", configuration=");
        sb2.append(this.configuration);
        sb2.append(", providerInfo=");
        sb2.append(this.providerInfo);
        sb2.append(", groups=");
        sb2.append(this.groups);
        sb2.append(", privateCategory=");
        sb2.append(this.privateCategory);
        sb2.append(", version=");
        return a.l(sb2, this.version, ")");
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.n(parcel, "parcel");
        parcel.writeString(this.category);
        this.configuration.writeToParcel(parcel, 0);
        this.providerInfo.writeToParcel(parcel, 0);
        List<GtsExpressionGroup> list = this.groups;
        parcel.writeInt(list.size());
        Iterator<GtsExpressionGroup> it = list.iterator();
        while (it.hasNext()) {
            it.next().writeToParcel(parcel, 0);
        }
        parcel.writeString(this.privateCategory);
        parcel.writeInt(this.version);
    }

    public /* synthetic */ GtsExpressionCell(String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List list, String str2, int i6, int i10, f fVar) {
        this(str, gtsConfiguration, gtsCellProviderInfo, list, str2, (i10 & 32) != 0 ? 1 : i6);
    }
}
