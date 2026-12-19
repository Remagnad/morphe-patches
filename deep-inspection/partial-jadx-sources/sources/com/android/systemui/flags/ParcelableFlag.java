package com.android.systemui.flags;

import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public interface ParcelableFlag<T> extends Flag<T>, Parcelable {

    public static final class DefaultImpls {
        public static <T> int describeContents(ParcelableFlag<T> parcelableFlag) {
            return 0;
        }
    }

    int describeContents();

    T getDefault();

    boolean getOverridden();
}
