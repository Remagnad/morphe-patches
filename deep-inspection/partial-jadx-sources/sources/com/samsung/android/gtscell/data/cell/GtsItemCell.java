package com.samsung.android.gtscell.data.cell;

import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.ui.common.parser.a;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.gtscell.data.GtsCellProviderInfo;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsExpressionRaw;
import com.samsung.android.gtscell.data.GtsItem;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import z7.b;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsItemCell implements Parcelable {
    private static final int VERSION = 1;

    @b("category")
    private final String category;

    @b(FieldName.CONFIG)
    private final GtsConfiguration configuration;

    @b(FieldName.ITEMS)
    private final List<GtsItem> items;

    @b(FieldName.OVERRIDE_EXPRESSIONS)
    private final List<GtsExpressionRaw> overrideExpressions;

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
            ArrayList arrayList;
            k.n(parcel, "in");
            String string = parcel.readString();
            GtsConfiguration gtsConfiguration = (GtsConfiguration) GtsConfiguration.CREATOR.createFromParcel(parcel);
            GtsCellProviderInfo gtsCellProviderInfo = (GtsCellProviderInfo) GtsCellProviderInfo.CREATOR.createFromParcel(parcel);
            int i6 = parcel.readInt();
            ArrayList arrayList2 = new ArrayList(i6);
            while (i6 != 0) {
                arrayList2.add((GtsItem) GtsItem.CREATOR.createFromParcel(parcel));
                i6--;
            }
            if (parcel.readInt() != 0) {
                int i10 = parcel.readInt();
                arrayList = new ArrayList(i10);
                while (i10 != 0) {
                    arrayList.add((GtsExpressionRaw) GtsExpressionRaw.CREATOR.createFromParcel(parcel));
                    i10--;
                }
            } else {
                arrayList = null;
            }
            return new GtsItemCell(string, gtsConfiguration, gtsCellProviderInfo, arrayList2, arrayList, parcel.readString(), parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        public final Object[] newArray(int i6) {
            return new GtsItemCell[i6];
        }
    }

    public GtsItemCell(String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List<GtsItem> list, List<GtsExpressionRaw> list2, String str2, int i6) {
        k.n(str, "category");
        k.n(gtsConfiguration, "configuration");
        k.n(gtsCellProviderInfo, "providerInfo");
        k.n(list, FieldName.ITEMS);
        this.category = str;
        this.configuration = gtsConfiguration;
        this.providerInfo = gtsCellProviderInfo;
        this.items = list;
        this.overrideExpressions = list2;
        this.privateCategory = str2;
        this.version = i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GtsItemCell copy$default(GtsItemCell gtsItemCell, String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List list, List list2, String str2, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = gtsItemCell.category;
        }
        if ((i10 & 2) != 0) {
            gtsConfiguration = gtsItemCell.configuration;
        }
        GtsConfiguration gtsConfiguration2 = gtsConfiguration;
        if ((i10 & 4) != 0) {
            gtsCellProviderInfo = gtsItemCell.providerInfo;
        }
        GtsCellProviderInfo gtsCellProviderInfo2 = gtsCellProviderInfo;
        if ((i10 & 8) != 0) {
            list = gtsItemCell.items;
        }
        List list3 = list;
        if ((i10 & 16) != 0) {
            list2 = gtsItemCell.overrideExpressions;
        }
        List list4 = list2;
        if ((i10 & 32) != 0) {
            str2 = gtsItemCell.privateCategory;
        }
        String str3 = str2;
        if ((i10 & 64) != 0) {
            i6 = gtsItemCell.version;
        }
        return gtsItemCell.copy(str, gtsConfiguration2, gtsCellProviderInfo2, list3, list4, str3, i6);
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

    public final List<GtsItem> component4() {
        return this.items;
    }

    public final List<GtsExpressionRaw> component5() {
        return this.overrideExpressions;
    }

    public final String component6() {
        return this.privateCategory;
    }

    public final int component7() {
        return this.version;
    }

    public final GtsItemCell copy(String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List<GtsItem> list, List<GtsExpressionRaw> list2, String str2, int i6) {
        k.n(str, "category");
        k.n(gtsConfiguration, "configuration");
        k.n(gtsCellProviderInfo, "providerInfo");
        k.n(list, FieldName.ITEMS);
        return new GtsItemCell(str, gtsConfiguration, gtsCellProviderInfo, list, list2, str2, i6);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsItemCell)) {
            return false;
        }
        GtsItemCell gtsItemCell = (GtsItemCell) obj;
        return k.d(this.category, gtsItemCell.category) && k.d(this.configuration, gtsItemCell.configuration) && k.d(this.providerInfo, gtsItemCell.providerInfo) && k.d(this.items, gtsItemCell.items) && k.d(this.overrideExpressions, gtsItemCell.overrideExpressions) && k.d(this.privateCategory, gtsItemCell.privateCategory) && this.version == gtsItemCell.version;
    }

    public final String getCategory() {
        return this.category;
    }

    public final GtsConfiguration getConfiguration() {
        return this.configuration;
    }

    public final int getItemCount() {
        return this.items.size();
    }

    public final List<GtsItem> getItems() {
        return this.items;
    }

    public final List<GtsExpressionRaw> getOverrideExpressions() {
        return this.overrideExpressions;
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
        List<GtsItem> list = this.items;
        int iHashCode4 = (iHashCode3 + (list != null ? list.hashCode() : 0)) * 31;
        List<GtsExpressionRaw> list2 = this.overrideExpressions;
        int iHashCode5 = (iHashCode4 + (list2 != null ? list2.hashCode() : 0)) * 31;
        String str2 = this.privateCategory;
        return Integer.hashCode(this.version) + ((iHashCode5 + (str2 != null ? str2.hashCode() : 0)) * 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GtsItemCell(category=");
        sb2.append(this.category);
        sb2.append(", configuration=");
        sb2.append(this.configuration);
        sb2.append(", providerInfo=");
        sb2.append(this.providerInfo);
        sb2.append(", items=");
        sb2.append(this.items);
        sb2.append(", overrideExpressions=");
        sb2.append(this.overrideExpressions);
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
        List<GtsItem> list = this.items;
        parcel.writeInt(list.size());
        Iterator<GtsItem> it = list.iterator();
        while (it.hasNext()) {
            it.next().writeToParcel(parcel, 0);
        }
        List<GtsExpressionRaw> list2 = this.overrideExpressions;
        if (list2 != null) {
            parcel.writeInt(1);
            parcel.writeInt(list2.size());
            Iterator<GtsExpressionRaw> it2 = list2.iterator();
            while (it2.hasNext()) {
                it2.next().writeToParcel(parcel, 0);
            }
        } else {
            parcel.writeInt(0);
        }
        parcel.writeString(this.privateCategory);
        parcel.writeInt(this.version);
    }

    public /* synthetic */ GtsItemCell(String str, GtsConfiguration gtsConfiguration, GtsCellProviderInfo gtsCellProviderInfo, List list, List list2, String str2, int i6, int i10, f fVar) {
        this(str, gtsConfiguration, gtsCellProviderInfo, list, list2, str2, (i10 & 64) != 0 ? 1 : i6);
    }
}
