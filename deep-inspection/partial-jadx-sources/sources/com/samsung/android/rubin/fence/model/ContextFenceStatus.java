package com.samsung.android.rubin.fence.model;

import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ContextFenceStatus implements Parcelable {
    public static final CREATOR CREATOR = new CREATOR(null);
    private final long expirationTime;
    private final String key;
    private final int status;

    public static final class CREATOR implements Parcelable.Creator<ContextFenceStatus> {
        private CREATOR() {
        }

        public /* synthetic */ CREATOR(f fVar) {
            this();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ContextFenceStatus createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new ContextFenceStatus(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ContextFenceStatus[] newArray(int i6) {
            return new ContextFenceStatus[i6];
        }
    }

    public ContextFenceStatus(String str, int i6, long j10) {
        k.m(str, "key");
        this.key = str;
        this.status = i6;
        this.expirationTime = j10;
    }

    public static /* synthetic */ ContextFenceStatus copy$default(ContextFenceStatus contextFenceStatus, String str, int i6, long j10, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = contextFenceStatus.key;
        }
        if ((i10 & 2) != 0) {
            i6 = contextFenceStatus.status;
        }
        if ((i10 & 4) != 0) {
            j10 = contextFenceStatus.expirationTime;
        }
        return contextFenceStatus.copy(str, i6, j10);
    }

    public final String component1() {
        return this.key;
    }

    public final int component2() {
        return this.status;
    }

    public final long component3() {
        return this.expirationTime;
    }

    public final ContextFenceStatus copy(String str, int i6, long j10) {
        k.m(str, "key");
        return new ContextFenceStatus(str, i6, j10);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ContextFenceStatus)) {
            return false;
        }
        ContextFenceStatus contextFenceStatus = (ContextFenceStatus) obj;
        return k.d(this.key, contextFenceStatus.key) && this.status == contextFenceStatus.status && this.expirationTime == contextFenceStatus.expirationTime;
    }

    public final long getExpirationTime() {
        return this.expirationTime;
    }

    public final String getKey() {
        return this.key;
    }

    public final int getStatus() {
        return this.status;
    }

    public int hashCode() {
        return Long.hashCode(this.expirationTime) + e.e(this.status, this.key.hashCode() * 31, 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("ContextFenceStatus(key=");
        sb2.append(this.key);
        sb2.append(", status=");
        sb2.append(this.status);
        sb2.append(", expirationTime=");
        return e.j(sb2, this.expirationTime, ')');
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "dest");
        parcel.writeString(this.key);
        parcel.writeInt(this.status);
        parcel.writeLong(this.expirationTime);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public ContextFenceStatus(Parcel parcel) {
        k.m(parcel, "parcel");
        String string = parcel.readString();
        this(string == null ? "" : string, parcel.readInt(), parcel.readLong());
    }
}
