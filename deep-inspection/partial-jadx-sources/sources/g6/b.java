package g6;

import android.os.Parcel;
import android.os.Parcelable;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.Locale;
import p3.l;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new l(5);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11609e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Integer f11610h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Integer f11611i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11612j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11613k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11614l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Locale f11615m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public CharSequence f11616n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11617o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f11618p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Integer f11619q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Boolean f11620r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Integer f11621s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Integer f11622t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Integer f11623u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Integer f11624v;
    public Integer w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Integer f11625x;

    public b() {
        this.f11612j = ScoverState.TYPE_NFC_SMART_COVER;
        this.f11613k = -2;
        this.f11614l = -2;
        this.f11620r = Boolean.TRUE;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f11609e);
        parcel.writeSerializable(this.f11610h);
        parcel.writeSerializable(this.f11611i);
        parcel.writeInt(this.f11612j);
        parcel.writeInt(this.f11613k);
        parcel.writeInt(this.f11614l);
        CharSequence charSequence = this.f11616n;
        parcel.writeString(charSequence == null ? null : charSequence.toString());
        parcel.writeInt(this.f11617o);
        parcel.writeSerializable(this.f11619q);
        parcel.writeSerializable(this.f11621s);
        parcel.writeSerializable(this.f11622t);
        parcel.writeSerializable(this.f11623u);
        parcel.writeSerializable(this.f11624v);
        parcel.writeSerializable(this.w);
        parcel.writeSerializable(this.f11625x);
        parcel.writeSerializable(this.f11620r);
        parcel.writeSerializable(this.f11615m);
    }

    public b(Parcel parcel) {
        this.f11612j = ScoverState.TYPE_NFC_SMART_COVER;
        this.f11613k = -2;
        this.f11614l = -2;
        this.f11620r = Boolean.TRUE;
        this.f11609e = parcel.readInt();
        this.f11610h = (Integer) parcel.readSerializable();
        this.f11611i = (Integer) parcel.readSerializable();
        this.f11612j = parcel.readInt();
        this.f11613k = parcel.readInt();
        this.f11614l = parcel.readInt();
        this.f11616n = parcel.readString();
        this.f11617o = parcel.readInt();
        this.f11619q = (Integer) parcel.readSerializable();
        this.f11621s = (Integer) parcel.readSerializable();
        this.f11622t = (Integer) parcel.readSerializable();
        this.f11623u = (Integer) parcel.readSerializable();
        this.f11624v = (Integer) parcel.readSerializable();
        this.w = (Integer) parcel.readSerializable();
        this.f11625x = (Integer) parcel.readSerializable();
        this.f11620r = (Boolean) parcel.readSerializable();
        this.f11615m = (Locale) parcel.readSerializable();
    }
}
