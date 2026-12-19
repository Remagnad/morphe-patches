package androidx.activity.result;

import android.content.Intent;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.media.m;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Parcelable {
    public static final Parcelable.Creator<a> CREATOR = new m(5);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f672e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Intent f673h;

    public a(Intent intent, int i6) {
        this.f672e = i6;
        this.f673h = intent;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        String strValueOf;
        StringBuilder sb2 = new StringBuilder("ActivityResult{resultCode=");
        int i6 = this.f672e;
        if (i6 != -1) {
            strValueOf = i6 != 0 ? String.valueOf(i6) : "RESULT_CANCELED";
        } else {
            strValueOf = "RESULT_OK";
        }
        sb2.append(strValueOf);
        sb2.append(", data=");
        sb2.append(this.f673h);
        sb2.append('}');
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f672e);
        Intent intent = this.f673h;
        parcel.writeInt(intent == null ? 0 : 1);
        if (intent != null) {
            intent.writeToParcel(parcel, i6);
        }
    }

    public a(Parcel parcel) {
        this.f672e = parcel.readInt();
        this.f673h = parcel.readInt() == 0 ? null : (Intent) Intent.CREATOR.createFromParcel(parcel);
    }
}
