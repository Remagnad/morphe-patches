package com.android.systemui.flags;

import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class FloatFlag implements ParcelableFlag<Float> {

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final float f4default;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4849id;
    private final String name;
    private final String namespace;
    private final boolean overridden;
    private final boolean teamfood;
    public static final Companion Companion = new Companion(null);
    public static final Parcelable.Creator<FloatFlag> CREATOR = new Parcelable.Creator<FloatFlag>() { // from class: com.android.systemui.flags.FloatFlag$Companion$CREATOR$1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public FloatFlag createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new FloatFlag(parcel, null);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public FloatFlag[] newArray(int i6) {
            return new FloatFlag[i6];
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ FloatFlag(Parcel parcel, f fVar) {
        this(parcel);
    }

    public static /* synthetic */ FloatFlag copy$default(FloatFlag floatFlag, int i6, String str, String str2, float f10, boolean z2, boolean z3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = floatFlag.getId();
        }
        if ((i10 & 2) != 0) {
            str = floatFlag.getName();
        }
        String str3 = str;
        if ((i10 & 4) != 0) {
            str2 = floatFlag.getNamespace();
        }
        String str4 = str2;
        if ((i10 & 8) != 0) {
            f10 = floatFlag.getDefault().floatValue();
        }
        float f11 = f10;
        if ((i10 & 16) != 0) {
            z2 = floatFlag.getTeamfood();
        }
        boolean z9 = z2;
        if ((i10 & 32) != 0) {
            z3 = floatFlag.getOverridden();
        }
        return floatFlag.copy(i6, str3, str4, f11, z9, z3);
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

    public final float component4() {
        return getDefault().floatValue();
    }

    public final boolean component5() {
        return getTeamfood();
    }

    public final boolean component6() {
        return getOverridden();
    }

    public final FloatFlag copy(int i6, String str, String str2, float f10, boolean z2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        return new FloatFlag(i6, str, str2, f10, z2, z3);
    }

    @Override // com.android.systemui.flags.ParcelableFlag, android.os.Parcelable
    public int describeContents() {
        return ParcelableFlag.DefaultImpls.describeContents(this);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof FloatFlag)) {
            return false;
        }
        FloatFlag floatFlag = (FloatFlag) obj;
        return getId() == floatFlag.getId() && k.d(getName(), floatFlag.getName()) && k.d(getNamespace(), floatFlag.getNamespace()) && Float.compare(getDefault().floatValue(), floatFlag.getDefault().floatValue()) == 0 && getTeamfood() == floatFlag.getTeamfood() && getOverridden() == floatFlag.getOverridden();
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4849id;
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
        Float f10 = getDefault();
        boolean teamfood = getTeamfood();
        boolean overridden = getOverridden();
        StringBuilder sbL = e.l("FloatFlag(id=", id2, ", name=", name, ", namespace=");
        sbL.append(namespace);
        sbL.append(", default=");
        sbL.append(f10);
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
        parcel.writeFloat(getDefault().floatValue());
    }

    public FloatFlag(int i6, String str, String str2, float f10, boolean z2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4849id = i6;
        this.name = str;
        this.namespace = str2;
        this.f4default = f10;
        this.teamfood = z2;
        this.overridden = z3;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.android.systemui.flags.ParcelableFlag
    public Float getDefault() {
        return Float.valueOf(this.f4default);
    }

    public /* synthetic */ FloatFlag(int i6, String str, String str2, float f10, boolean z2, boolean z3, int i10, f fVar) {
        this(i6, str, str2, (i10 & 8) != 0 ? 0.0f : f10, (i10 & 16) != 0 ? false : z2, (i10 & 32) != 0 ? false : z3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    private FloatFlag(Parcel parcel) {
        int i6 = parcel.readInt();
        String string = parcel.readString();
        String str = string == null ? "" : string;
        String string2 = parcel.readString();
        this(i6, str, string2 == null ? "" : string2, parcel.readFloat(), false, false, 48, null);
    }
}
