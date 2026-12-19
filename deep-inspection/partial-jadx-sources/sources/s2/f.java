package s2;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.AbsSavedState;
import java.util.Collections;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class f extends h {
    public static final Parcelable.Creator<f> CREATOR = new android.support.v4.media.m(22);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HashSet f21888e;

    public f(Parcel parcel) {
        super(parcel);
        int i6 = parcel.readInt();
        this.f21888e = new HashSet();
        String[] strArr = new String[i6];
        parcel.readStringArray(strArr);
        Collections.addAll(this.f21888e, strArr);
    }

    @Override // android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f21888e.size());
        HashSet hashSet = this.f21888e;
        parcel.writeStringArray((String[]) hashSet.toArray(new String[hashSet.size()]));
    }

    public f(AbsSavedState absSavedState) {
        super(absSavedState);
    }
}
