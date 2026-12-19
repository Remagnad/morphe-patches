package p3;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.versionedparcelable.ParcelImpl;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Parcelable.Creator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19630a;

    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        switch (this.f19630a) {
            case 0:
                return new m(parcel);
            case 1:
                return new ParcelImpl(parcel);
            case 2:
                return new a4.h(parcel);
            case 3:
                return new r5.g(parcel);
            case 4:
                return new r5.i(parcel);
            case 5:
                return new g6.b(parcel);
            case 6:
                return new l6.b(parcel);
            case 7:
                return new com.google.android.material.datepicker.c((com.google.android.material.datepicker.l) parcel.readParcelable(com.google.android.material.datepicker.l.class.getClassLoader()), (com.google.android.material.datepicker.l) parcel.readParcelable(com.google.android.material.datepicker.l.class.getClassLoader()), (com.google.android.material.datepicker.b) parcel.readParcelable(com.google.android.material.datepicker.b.class.getClassLoader()), (com.google.android.material.datepicker.l) parcel.readParcelable(com.google.android.material.datepicker.l.class.getClassLoader()), parcel.readInt());
            case 8:
                return new com.google.android.material.datepicker.e(parcel.readLong());
            case 9:
                return com.google.android.material.datepicker.l.a(parcel.readInt(), parcel.readInt());
            case 10:
                return new com.google.android.material.timepicker.l(parcel.readInt(), parcel.readInt(), parcel.readInt(), parcel.readInt());
            case 11:
                return new g7.a(parcel.readLong(), (g7.b) parcel.readParcelable(g7.b.class.getClassLoader()), parcel.readPersistableBundle(g7.b.class.getClassLoader()), parcel.readPersistableBundle(g7.b.class.getClassLoader()));
            case 12:
                return new g7.b(parcel.readString(), parcel.readString());
            case 13:
                return new wj.d(parcel);
            case 14:
                return new yj.b(parcel);
            case 15:
                return new xk.b(parcel);
            case 16:
                return new fm.a(parcel);
            default:
                return new fm.j(parcel);
        }
    }

    @Override // android.os.Parcelable.Creator
    public final Object[] newArray(int i6) {
        switch (this.f19630a) {
            case 0:
                return new m[i6];
            case 1:
                return new ParcelImpl[i6];
            case 2:
                return new a4.h[i6];
            case 3:
                return new r5.g[i6];
            case 4:
                return new r5.i[i6];
            case 5:
                return new g6.b[i6];
            case 6:
                return new l6.b[i6];
            case 7:
                return new com.google.android.material.datepicker.c[i6];
            case 8:
                return new com.google.android.material.datepicker.e[i6];
            case 9:
                return new com.google.android.material.datepicker.l[i6];
            case 10:
                return new com.google.android.material.timepicker.l[i6];
            case 11:
                return new g7.a[i6];
            case 12:
                return new g7.b[i6];
            case 13:
                return new wj.d[i6];
            case 14:
                return new yj.b[i6];
            case 15:
                return new xk.b[i6];
            case 16:
                return new fm.a[i6];
            default:
                return new fm.j[i6];
        }
    }
}
