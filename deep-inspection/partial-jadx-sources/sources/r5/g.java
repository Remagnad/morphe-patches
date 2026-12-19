package r5;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.ViewGroup;
import androidx.recyclerview.widget.y1;
import p3.l;

/* JADX INFO: loaded from: classes.dex */
public final class g extends y1 implements b {
    public static final Parcelable.Creator<g> CREATOR = new l(3);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f21216k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f21217l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f21218m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final float f21219n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f21220o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f21221p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f21222q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f21223r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f21224s;

    public g(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f21216k = 0.0f;
        this.f21217l = 1.0f;
        this.f21218m = -1;
        this.f21219n = -1.0f;
        this.f21222q = 16777215;
        this.f21223r = 16777215;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeFloat(this.f21216k);
        parcel.writeFloat(this.f21217l);
        parcel.writeInt(this.f21218m);
        parcel.writeFloat(this.f21219n);
        parcel.writeInt(this.f21220o);
        parcel.writeInt(this.f21221p);
        parcel.writeInt(this.f21222q);
        parcel.writeInt(this.f21223r);
        parcel.writeByte(this.f21224s ? (byte) 1 : (byte) 0);
        parcel.writeInt(((ViewGroup.MarginLayoutParams) this).bottomMargin);
        parcel.writeInt(((ViewGroup.MarginLayoutParams) this).leftMargin);
        parcel.writeInt(((ViewGroup.MarginLayoutParams) this).rightMargin);
        parcel.writeInt(((ViewGroup.MarginLayoutParams) this).topMargin);
        parcel.writeInt(((ViewGroup.MarginLayoutParams) this).height);
        parcel.writeInt(((ViewGroup.MarginLayoutParams) this).width);
    }

    public g() {
        super(-2, -2);
        this.f21216k = 0.0f;
        this.f21217l = 1.0f;
        this.f21218m = -1;
        this.f21219n = -1.0f;
        this.f21222q = 16777215;
        this.f21223r = 16777215;
    }

    public g(Parcel parcel) {
        super(-2, -2);
        this.f21216k = 0.0f;
        this.f21217l = 1.0f;
        this.f21218m = -1;
        this.f21219n = -1.0f;
        this.f21222q = 16777215;
        this.f21223r = 16777215;
        this.f21216k = parcel.readFloat();
        this.f21217l = parcel.readFloat();
        this.f21218m = parcel.readInt();
        this.f21219n = parcel.readFloat();
        this.f21220o = parcel.readInt();
        this.f21221p = parcel.readInt();
        this.f21222q = parcel.readInt();
        this.f21223r = parcel.readInt();
        this.f21224s = parcel.readByte() != 0;
        ((ViewGroup.MarginLayoutParams) this).bottomMargin = parcel.readInt();
        ((ViewGroup.MarginLayoutParams) this).leftMargin = parcel.readInt();
        ((ViewGroup.MarginLayoutParams) this).rightMargin = parcel.readInt();
        ((ViewGroup.MarginLayoutParams) this).topMargin = parcel.readInt();
        ((ViewGroup.MarginLayoutParams) this).height = parcel.readInt();
        ((ViewGroup.MarginLayoutParams) this).width = parcel.readInt();
    }
}
