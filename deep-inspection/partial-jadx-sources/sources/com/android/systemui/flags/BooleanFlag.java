package com.android.systemui.flags;

import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class BooleanFlag implements ParcelableFlag<Boolean> {

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final boolean f2default;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4847id;
    private final String name;
    private final String namespace;
    private final boolean overridden;
    private final boolean teamfood;
    public static final Companion Companion = new Companion(null);
    public static final Parcelable.Creator<BooleanFlag> CREATOR = new Parcelable.Creator<BooleanFlag>() { // from class: com.android.systemui.flags.BooleanFlag$Companion$CREATOR$1
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: createFromParcel, reason: merged with bridge method [inline-methods] */
        public BooleanFlag createFromParcel2(final Parcel parcel) {
            k.m(parcel, "parcel");
            return new BooleanFlag(parcel) { // from class: com.android.systemui.flags.BooleanFlag$Companion$CREATOR$1$createFromParcel$1
                {
                    f fVar = null;
                }
            };
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public BooleanFlag[] newArray(int i6) {
            return new BooleanFlag[i6];
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ BooleanFlag(Parcel parcel, f fVar) {
        this(parcel);
    }

    @Override // com.android.systemui.flags.ParcelableFlag, android.os.Parcelable
    public int describeContents() {
        return ParcelableFlag.DefaultImpls.describeContents(this);
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4847id;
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

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "parcel");
        parcel.writeInt(getId());
        parcel.writeString(getName());
        parcel.writeString(getNamespace());
        parcel.writeBoolean(getDefault().booleanValue());
        parcel.writeBoolean(getTeamfood());
        parcel.writeBoolean(getOverridden());
    }

    public BooleanFlag(int i6, String str, String str2, boolean z2, boolean z3, boolean z9) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4847id = i6;
        this.name = str;
        this.namespace = str2;
        this.f2default = z2;
        this.teamfood = z3;
        this.overridden = z9;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.android.systemui.flags.ParcelableFlag
    public Boolean getDefault() {
        return Boolean.valueOf(this.f2default);
    }

    public /* synthetic */ BooleanFlag(int i6, String str, String str2, boolean z2, boolean z3, boolean z9, int i10, f fVar) {
        this(i6, str, str2, (i10 & 8) != 0 ? false : z2, (i10 & 16) != 0 ? false : z3, (i10 & 32) != 0 ? false : z9);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    private BooleanFlag(Parcel parcel) {
        int i6 = parcel.readInt();
        String string = parcel.readString();
        String str = string == null ? "" : string;
        String string2 = parcel.readString();
        this(i6, str, string2 == null ? "" : string2, parcel.readBoolean(), parcel.readBoolean(), parcel.readBoolean());
    }
}
