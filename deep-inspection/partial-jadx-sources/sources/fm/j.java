package fm;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import org.json.JSONException;
import org.json.JSONObject;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements Parcelable {
    public static final Parcelable.Creator<j> CREATOR = new p3.l(17);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f11280e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f11281h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f11282i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f11283j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f11284k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f11285l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f11286m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public JSONObject f11287n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public String f11288o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f11289p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public String f11290q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public String f11291r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f11292s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f11293t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public String f11294u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public String f11295v;
    public String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f11296x;

    public j() {
    }

    public final boolean a(Context context, boolean z2, boolean z3, boolean z9) {
        try {
            String str = this.f11292s;
            if (str == null) {
                str = "https://play.google.com/store/apps/details?id=" + this.f11293t;
            }
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            Uri uri = Uri.parse(str);
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setData(uri);
            ((b) h0.f24859e.f24861b).getClass();
            intent.setFlags(268435456);
            if (z9) {
                boolean zEquals = "play.google.com".equals(uri.getHost());
                if (zEquals && z3) {
                    intent.setPackage("com.android.vending");
                } else if (!zEquals && z2) {
                    intent.setPackage(this.f11293t);
                }
            }
            context.startActivity(intent);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeString(this.f11280e);
        parcel.writeString(this.f11288o);
        parcel.writeFloat(this.f11289p);
        parcel.writeString(this.f11281h);
        parcel.writeString(this.f11282i);
        parcel.writeString(this.f11283j);
        parcel.writeString(this.f11284k);
        parcel.writeString(this.f11285l);
        parcel.writeString(this.f11286m);
        parcel.writeString(this.f11287n.toString());
        parcel.writeString(this.f11290q);
        parcel.writeString(this.f11291r);
        parcel.writeString(this.f11292s);
        parcel.writeString(this.f11293t);
        parcel.writeString(this.f11294u);
        parcel.writeString(this.f11295v);
        parcel.writeString(this.w);
        parcel.writeString(this.f11296x);
    }

    public j(Parcel parcel) {
        this.f11280e = parcel.readString();
        this.f11288o = parcel.readString();
        this.f11289p = parcel.readFloat();
        this.f11281h = parcel.readString();
        this.f11282i = parcel.readString();
        this.f11283j = parcel.readString();
        this.f11284k = parcel.readString();
        this.f11285l = parcel.readString();
        this.f11286m = parcel.readString();
        try {
            this.f11287n = new JSONObject(parcel.readString());
        } catch (JSONException unused) {
            this.f11287n = new JSONObject();
        }
        this.f11290q = parcel.readString();
        this.f11291r = parcel.readString();
        this.f11292s = parcel.readString();
        this.f11293t = parcel.readString();
        this.f11294u = parcel.readString();
        this.f11295v = parcel.readString();
        this.w = parcel.readString();
        this.f11296x = parcel.readString();
    }
}
