package androidx.activity.result;

import android.content.Intent;
import android.content.IntentSender;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.media.m;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Parcelable {
    public static final Parcelable.Creator<k> CREATOR = new m(6);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IntentSender f694e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Intent f695h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f696i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f697j;

    public k(IntentSender intentSender, Intent intent, int i6, int i10) {
        this.f694e = intentSender;
        this.f695h = intent;
        this.f696i = i6;
        this.f697j = i10;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f694e, i6);
        parcel.writeParcelable(this.f695h, i6);
        parcel.writeInt(this.f696i);
        parcel.writeInt(this.f697j);
    }

    public k(Parcel parcel) {
        this.f694e = (IntentSender) parcel.readParcelable(IntentSender.class.getClassLoader());
        this.f695h = (Intent) parcel.readParcelable(Intent.class.getClassLoader());
        this.f696i = parcel.readInt();
        this.f697j = parcel.readInt();
    }
}
