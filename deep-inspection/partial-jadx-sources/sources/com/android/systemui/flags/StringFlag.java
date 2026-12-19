package com.android.systemui.flags;

import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class StringFlag implements ParcelableFlag<String> {

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final String f7default;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4857id;
    private final String name;
    private final String namespace;
    private final boolean overridden;
    private final boolean teamfood;
    public static final Companion Companion = new Companion(null);
    public static final Parcelable.Creator<StringFlag> CREATOR = new Parcelable.Creator<StringFlag>() { // from class: com.android.systemui.flags.StringFlag$Companion$CREATOR$1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public StringFlag createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new StringFlag(parcel, null);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public StringFlag[] newArray(int i6) {
            return new StringFlag[i6];
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ StringFlag(Parcel parcel, f fVar) {
        this(parcel);
    }

    public static /* synthetic */ StringFlag copy$default(StringFlag stringFlag, int i6, String str, String str2, String str3, boolean z2, boolean z3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = stringFlag.getId();
        }
        if ((i10 & 2) != 0) {
            str = stringFlag.getName();
        }
        String str4 = str;
        if ((i10 & 4) != 0) {
            str2 = stringFlag.getNamespace();
        }
        String str5 = str2;
        if ((i10 & 8) != 0) {
            str3 = stringFlag.getDefault();
        }
        String str6 = str3;
        if ((i10 & 16) != 0) {
            z2 = stringFlag.getTeamfood();
        }
        boolean z9 = z2;
        if ((i10 & 32) != 0) {
            z3 = stringFlag.getOverridden();
        }
        return stringFlag.copy(i6, str4, str5, str6, z9, z3);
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

    public final String component4() {
        return getDefault();
    }

    public final boolean component5() {
        return getTeamfood();
    }

    public final boolean component6() {
        return getOverridden();
    }

    public final StringFlag copy(int i6, String str, String str2, String str3, boolean z2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        k.m(str3, ParserConstants.ATTR_GRID_DEFAULT);
        return new StringFlag(i6, str, str2, str3, z2, z3);
    }

    @Override // com.android.systemui.flags.ParcelableFlag, android.os.Parcelable
    public int describeContents() {
        return ParcelableFlag.DefaultImpls.describeContents(this);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof StringFlag)) {
            return false;
        }
        StringFlag stringFlag = (StringFlag) obj;
        return getId() == stringFlag.getId() && k.d(getName(), stringFlag.getName()) && k.d(getNamespace(), stringFlag.getNamespace()) && k.d(getDefault(), stringFlag.getDefault()) && getTeamfood() == stringFlag.getTeamfood() && getOverridden() == stringFlag.getOverridden();
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4857id;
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
        String str = getDefault();
        boolean teamfood = getTeamfood();
        boolean overridden = getOverridden();
        StringBuilder sbL = e.l("StringFlag(id=", id2, ", name=", name, ", namespace=");
        android.support.v4.media.e.A(sbL, namespace, ", default=", str, ", teamfood=");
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
        parcel.writeString(getDefault());
    }

    public StringFlag(int i6, String str, String str2, String str3, boolean z2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        k.m(str3, ParserConstants.ATTR_GRID_DEFAULT);
        this.f4857id = i6;
        this.name = str;
        this.namespace = str2;
        this.f7default = str3;
        this.teamfood = z2;
        this.overridden = z3;
    }

    @Override // com.android.systemui.flags.ParcelableFlag
    public String getDefault() {
        return this.f7default;
    }

    public /* synthetic */ StringFlag(int i6, String str, String str2, String str3, boolean z2, boolean z3, int i10, f fVar) {
        this(i6, str, str2, (i10 & 8) != 0 ? "" : str3, (i10 & 16) != 0 ? false : z2, (i10 & 32) != 0 ? false : z3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    private StringFlag(Parcel parcel) {
        int i6 = parcel.readInt();
        String string = parcel.readString();
        String str = string == null ? "" : string;
        String string2 = parcel.readString();
        String str2 = string2 == null ? "" : string2;
        String string3 = parcel.readString();
        this(i6, str, str2, string3 == null ? "" : string3, false, false, 48, null);
    }
}
