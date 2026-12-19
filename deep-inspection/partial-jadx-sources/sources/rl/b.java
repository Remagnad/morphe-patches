package rl;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Intent;
import android.content.IntentSender;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.common.log.LogTag;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements Parcelable, LogTag {
    public static final a CREATOR = new a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f21814e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final PendingIntent f21815h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f21816i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Intent f21817j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public IntentSender f21818k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Intent f21819l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f21820m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f21821n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f21822o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Bundle f21823p;

    public b(Activity activity, int i6) {
        k.m(activity, "activity");
        this.f21814e = "StartActivityParams";
        this.f21815h = activity.createPendingResult(i6, new Intent(), 1241513984);
        this.f21816i = i6;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f21814e;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "parcel");
        parcel.writeTypedObject(this.f21815h, i6);
        parcel.writeInt(this.f21816i);
        parcel.writeTypedObject(this.f21817j, i6);
        parcel.writeTypedObject(this.f21818k, i6);
        parcel.writeTypedObject(this.f21819l, i6);
        parcel.writeInt(this.f21820m);
        parcel.writeInt(this.f21821n);
        parcel.writeInt(this.f21822o);
        parcel.writeBundle(this.f21823p);
    }

    public b(Parcel parcel) {
        this.f21814e = "StartActivityParams";
        this.f21815h = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
        this.f21816i = parcel.readInt();
        this.f21817j = (Intent) parcel.readTypedObject(Intent.CREATOR);
        this.f21818k = (IntentSender) parcel.readTypedObject(IntentSender.CREATOR);
        this.f21819l = (Intent) parcel.readTypedObject(Intent.CREATOR);
        this.f21820m = parcel.readInt();
        this.f21821n = parcel.readInt();
        this.f21822o = parcel.readInt();
        this.f21823p = parcel.readBundle();
    }
}
