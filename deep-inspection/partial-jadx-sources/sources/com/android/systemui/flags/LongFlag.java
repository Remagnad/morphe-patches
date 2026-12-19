package com.android.systemui.flags;

import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class LongFlag implements ParcelableFlag<Long> {

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final long f6default;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4851id;
    private final String name;
    private final String namespace;
    private final boolean overridden;
    private final boolean teamfood;
    public static final Companion Companion = new Companion(null);
    public static final Parcelable.Creator<LongFlag> CREATOR = new Parcelable.Creator<LongFlag>() { // from class: com.android.systemui.flags.LongFlag$Companion$CREATOR$1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LongFlag createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new LongFlag(parcel, null);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public LongFlag[] newArray(int i6) {
            return new LongFlag[i6];
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ LongFlag(Parcel parcel, f fVar) {
        this(parcel);
    }

    public static /* synthetic */ LongFlag copy$default(LongFlag longFlag, int i6, long j10, boolean z2, String str, String str2, boolean z3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = longFlag.getId();
        }
        if ((i10 & 2) != 0) {
            j10 = longFlag.getDefault().longValue();
        }
        long j11 = j10;
        if ((i10 & 4) != 0) {
            z2 = longFlag.getTeamfood();
        }
        boolean z9 = z2;
        if ((i10 & 8) != 0) {
            str = longFlag.getName();
        }
        String str3 = str;
        if ((i10 & 16) != 0) {
            str2 = longFlag.getNamespace();
        }
        String str4 = str2;
        if ((i10 & 32) != 0) {
            z3 = longFlag.getOverridden();
        }
        return longFlag.copy(i6, j11, z9, str3, str4, z3);
    }

    public final int component1() {
        return getId();
    }

    public final long component2() {
        return getDefault().longValue();
    }

    public final boolean component3() {
        return getTeamfood();
    }

    public final String component4() {
        return getName();
    }

    public final String component5() {
        return getNamespace();
    }

    public final boolean component6() {
        return getOverridden();
    }

    public final LongFlag copy(int i6, long j10, boolean z2, String str, String str2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        return new LongFlag(i6, j10, z2, str, str2, z3);
    }

    @Override // com.android.systemui.flags.ParcelableFlag, android.os.Parcelable
    public int describeContents() {
        return ParcelableFlag.DefaultImpls.describeContents(this);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof LongFlag)) {
            return false;
        }
        LongFlag longFlag = (LongFlag) obj;
        return getId() == longFlag.getId() && getDefault().longValue() == longFlag.getDefault().longValue() && getTeamfood() == longFlag.getTeamfood() && k.d(getName(), longFlag.getName()) && k.d(getNamespace(), longFlag.getNamespace()) && getOverridden() == longFlag.getOverridden();
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4851id;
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
    /* JADX WARN: Type inference failed for: r1v10, types: [int] */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = (getDefault().hashCode() + (Integer.hashCode(getId()) * 31)) * 31;
        boolean teamfood = getTeamfood();
        int i6 = teamfood;
        if (teamfood) {
            i6 = 1;
        }
        int iHashCode2 = (getNamespace().hashCode() + ((getName().hashCode() + ((iHashCode + i6) * 31)) * 31)) * 31;
        boolean overridden = getOverridden();
        return iHashCode2 + (overridden ? 1 : overridden);
    }

    public String toString() {
        return "LongFlag(id=" + getId() + ", default=" + getDefault() + ", teamfood=" + getTeamfood() + ", name=" + getName() + ", namespace=" + getNamespace() + ", overridden=" + getOverridden() + ")";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "parcel");
        parcel.writeInt(getId());
        parcel.writeString(getName());
        parcel.writeString(getNamespace());
        parcel.writeLong(getDefault().longValue());
    }

    public LongFlag(int i6, long j10, boolean z2, String str, String str2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4851id = i6;
        this.f6default = j10;
        this.teamfood = z2;
        this.name = str;
        this.namespace = str2;
        this.overridden = z3;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.android.systemui.flags.ParcelableFlag
    public Long getDefault() {
        return Long.valueOf(this.f6default);
    }

    public /* synthetic */ LongFlag(int i6, long j10, boolean z2, String str, String str2, boolean z3, int i10, f fVar) {
        this(i6, (i10 & 2) != 0 ? 0L : j10, (i10 & 4) != 0 ? false : z2, str, str2, (i10 & 32) != 0 ? false : z3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    private LongFlag(Parcel parcel) {
        int i6 = parcel.readInt();
        String string = parcel.readString();
        String str = string == null ? "" : string;
        String string2 = parcel.readString();
        this(i6, parcel.readLong(), false, str, string2 == null ? "" : string2, false, 36, null);
    }
}
