package com.android.systemui.flags;

import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class DoubleFlag implements ParcelableFlag<Double> {

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final double f3default;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4848id;
    private final String name;
    private final String namespace;
    private final boolean overridden;
    private final boolean teamfood;
    public static final Companion Companion = new Companion(null);
    public static final Parcelable.Creator<DoubleFlag> CREATOR = new Parcelable.Creator<DoubleFlag>() { // from class: com.android.systemui.flags.DoubleFlag$Companion$CREATOR$1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public DoubleFlag createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new DoubleFlag(parcel, null);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public DoubleFlag[] newArray(int i6) {
            return new DoubleFlag[i6];
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ DoubleFlag(Parcel parcel, f fVar) {
        this(parcel);
    }

    public static /* synthetic */ DoubleFlag copy$default(DoubleFlag doubleFlag, int i6, String str, String str2, double d3, boolean z2, boolean z3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = doubleFlag.getId();
        }
        if ((i10 & 2) != 0) {
            str = doubleFlag.getName();
        }
        String str3 = str;
        if ((i10 & 4) != 0) {
            str2 = doubleFlag.getNamespace();
        }
        String str4 = str2;
        if ((i10 & 8) != 0) {
            d3 = doubleFlag.getDefault().doubleValue();
        }
        double d5 = d3;
        if ((i10 & 16) != 0) {
            z2 = doubleFlag.getTeamfood();
        }
        boolean z9 = z2;
        if ((i10 & 32) != 0) {
            z3 = doubleFlag.getOverridden();
        }
        return doubleFlag.copy(i6, str3, str4, d5, z9, z3);
    }

    public final int component1() {
        return getId();
    }

    public final String component2() {
        return getName();
    }

    public final String component3() {
        return getNamespace();
    }

    public final double component4() {
        return getDefault().doubleValue();
    }

    public final boolean component5() {
        return getTeamfood();
    }

    public final boolean component6() {
        return getOverridden();
    }

    public final DoubleFlag copy(int i6, String str, String str2, double d3, boolean z2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        return new DoubleFlag(i6, str, str2, d3, z2, z3);
    }

    @Override // com.android.systemui.flags.ParcelableFlag, android.os.Parcelable
    public int describeContents() {
        return ParcelableFlag.DefaultImpls.describeContents(this);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DoubleFlag)) {
            return false;
        }
        DoubleFlag doubleFlag = (DoubleFlag) obj;
        return getId() == doubleFlag.getId() && k.d(getName(), doubleFlag.getName()) && k.d(getNamespace(), doubleFlag.getNamespace()) && Double.compare(getDefault().doubleValue(), doubleFlag.getDefault().doubleValue()) == 0 && getTeamfood() == doubleFlag.getTeamfood() && getOverridden() == doubleFlag.getOverridden();
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4848id;
    }

    @Override // com.android.systemui.flags.Flag
    public String getName() {
        return this.name;
    }

    @Override // com.android.systemui.flags.Flag
    public String getNamespace() {
        return this.namespace;
    }

    @Override // com.android.systemui.flags.ParcelableFlag
    public boolean getOverridden() {
        return this.overridden;
    }

    @Override // com.android.systemui.flags.Flag
    public boolean getTeamfood() {
        return this.teamfood;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r1v10, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = (getDefault().hashCode() + ((getNamespace().hashCode() + ((getName().hashCode() + (Integer.hashCode(getId()) * 31)) * 31)) * 31)) * 31;
        boolean teamfood = getTeamfood();
        ?? r10 = teamfood;
        if (teamfood) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean overridden = getOverridden();
        return i6 + (overridden ? 1 : overridden);
    }

    public String toString() {
        int id2 = getId();
        String name = getName();
        String namespace = getNamespace();
        Double d3 = getDefault();
        boolean teamfood = getTeamfood();
        boolean overridden = getOverridden();
        StringBuilder sbL = e.l("DoubleFlag(id=", id2, ", name=", name, ", namespace=");
        sbL.append(namespace);
        sbL.append(", default=");
        sbL.append(d3);
        sbL.append(", teamfood=");
        sbL.append(teamfood);
        sbL.append(", overridden=");
        sbL.append(overridden);
        sbL.append(")");
        return sbL.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "parcel");
        parcel.writeInt(getId());
        parcel.writeString(getName());
        parcel.writeString(getNamespace());
        parcel.writeDouble(getDefault().doubleValue());
    }

    public DoubleFlag(int i6, String str, String str2, double d3, boolean z2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4848id = i6;
        this.name = str;
        this.namespace = str2;
        this.f3default = d3;
        this.teamfood = z2;
        this.overridden = z3;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.android.systemui.flags.ParcelableFlag
    public Double getDefault() {
        return Double.valueOf(this.f3default);
    }

    public /* synthetic */ DoubleFlag(int i6, String str, String str2, double d3, boolean z2, boolean z3, int i10, f fVar) {
        this(i6, str, str2, (i10 & 8) != 0 ? 0.0d : d3, (i10 & 16) != 0 ? false : z2, (i10 & 32) != 0 ? false : z3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    private DoubleFlag(Parcel parcel) {
        int i6 = parcel.readInt();
        String string = parcel.readString();
        String str = string == null ? "" : string;
        String string2 = parcel.readString();
        this(i6, str, string2 == null ? "" : string2, parcel.readDouble(), false, false, 48, null);
    }
}
