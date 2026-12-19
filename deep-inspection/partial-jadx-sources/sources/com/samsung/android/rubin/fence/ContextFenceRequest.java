package com.samsung.android.rubin.fence;

import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import i4.e;
import java.util.ArrayList;
import java.util.Collection;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ContextFenceRequest implements Parcelable {
    public static final CREATOR CREATOR = new CREATOR(null);
    private final ArrayList<String> contextConditions;
    private final String key;

    public static final class CREATOR implements Parcelable.Creator<ContextFenceRequest> {
        private CREATOR() {
        }

        public /* synthetic */ CREATOR(f fVar) {
            this();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ContextFenceRequest createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new ContextFenceRequest(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ContextFenceRequest[] newArray(int i6) {
            return new ContextFenceRequest[i6];
        }
    }

    public ContextFenceRequest(String str) {
        k.m(str, "key");
        this.key = str;
        this.contextConditions = new ArrayList<>();
    }

    public static /* synthetic */ ContextFenceRequest copy$default(ContextFenceRequest contextFenceRequest, String str, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = contextFenceRequest.key;
        }
        return contextFenceRequest.copy(str);
    }

    public final void addContextCondition(String str) {
        k.m(str, "tpoContext");
        this.contextConditions.add(str);
    }

    public final String component1() {
        return this.key;
    }

    public final ContextFenceRequest copy(String str) {
        k.m(str, "key");
        return new ContextFenceRequest(str);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof ContextFenceRequest) && k.d(this.key, ((ContextFenceRequest) obj).key);
    }

    public final ArrayList<String> getContextConditions() {
        return this.contextConditions;
    }

    public final String getKey() {
        return this.key;
    }

    public int hashCode() {
        return this.key.hashCode();
    }

    public final void setContextCondition(Collection<String> collection) {
        k.m(collection, "tpoContexts");
        this.contextConditions.clear();
        this.contextConditions.addAll(collection);
    }

    public String toString() {
        return e.k(new StringBuilder("ContextFenceRequest(key="), this.key, ')');
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "dest");
        parcel.writeString(this.key);
        parcel.writeStringList(this.contextConditions);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public ContextFenceRequest(Parcel parcel) {
        k.m(parcel, "parcel");
        String string = parcel.readString();
        this(string == null ? "" : string);
        parcel.readStringList(this.contextConditions);
    }
}
