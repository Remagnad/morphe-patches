package com.samsung.android.gtscell.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import z7.b;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsExpressionGroup implements Parcelable {
    private static final int VERSION = 1;

    @b(FieldName.GROUP_EXPRESSIONS)
    private final List<GtsExpressionRaw> expressions;

    @b(FieldName.GROUP_NAME)
    private final String name;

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
            int i6 = parcel.readInt();
            ArrayList arrayList = new ArrayList(i6);
            while (i6 != 0) {
                arrayList.add((GtsExpressionRaw) GtsExpressionRaw.CREATOR.createFromParcel(parcel));
                i6--;
            }
            return new GtsExpressionGroup(string, arrayList, parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        public final Object[] newArray(int i6) {
            return new GtsExpressionGroup[i6];
        }
    }

    public GtsExpressionGroup(String str, List<GtsExpressionRaw> list, int i6) {
        k.n(str, FlagManager.EXTRA_NAME);
        k.n(list, "expressions");
        this.name = str;
        this.expressions = list;
        this.version = i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GtsExpressionGroup copy$default(GtsExpressionGroup gtsExpressionGroup, String str, List list, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = gtsExpressionGroup.name;
        }
        if ((i10 & 2) != 0) {
            list = gtsExpressionGroup.expressions;
        }
        if ((i10 & 4) != 0) {
            i6 = gtsExpressionGroup.version;
        }
        return gtsExpressionGroup.copy(str, list, i6);
    }

    public final String component1() {
        return this.name;
    }

    public final List<GtsExpressionRaw> component2() {
        return this.expressions;
    }

    public final int component3() {
        return this.version;
    }

    public final GtsExpressionGroup copy(String str, List<GtsExpressionRaw> list, int i6) {
        k.n(str, FlagManager.EXTRA_NAME);
        k.n(list, "expressions");
        return new GtsExpressionGroup(str, list, i6);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsExpressionGroup)) {
            return false;
        }
        GtsExpressionGroup gtsExpressionGroup = (GtsExpressionGroup) obj;
        return k.d(this.name, gtsExpressionGroup.name) && k.d(this.expressions, gtsExpressionGroup.expressions) && this.version == gtsExpressionGroup.version;
    }

    public final List<GtsExpressionRaw> getExpressions() {
        return this.expressions;
    }

    public final String getName() {
        return this.name;
    }

    public final int getVersion() {
        return this.version;
    }

    public int hashCode() {
        String str = this.name;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        List<GtsExpressionRaw> list = this.expressions;
        return Integer.hashCode(this.version) + ((iHashCode + (list != null ? list.hashCode() : 0)) * 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GtsExpressionGroup(name=");
        sb2.append(this.name);
        sb2.append(", expressions=");
        sb2.append(this.expressions);
        sb2.append(", version=");
        return a.l(sb2, this.version, ")");
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.n(parcel, "parcel");
        parcel.writeString(this.name);
        List<GtsExpressionRaw> list = this.expressions;
        parcel.writeInt(list.size());
        Iterator<GtsExpressionRaw> it = list.iterator();
        while (it.hasNext()) {
            it.next().writeToParcel(parcel, 0);
        }
        parcel.writeInt(this.version);
    }

    public /* synthetic */ GtsExpressionGroup(String str, List list, int i6, int i10, f fVar) {
        this(str, list, (i10 & 4) != 0 ? 1 : i6);
    }
}
