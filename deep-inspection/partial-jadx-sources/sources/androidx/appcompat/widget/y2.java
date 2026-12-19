package androidx.appcompat.widget;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class y2 implements Parcelable.ClassLoaderCreator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1380a;

    public /* synthetic */ y2(int i6) {
        this.f1380a = i6;
    }

    public static q.g a(Parcel parcel, ClassLoader classLoader) {
        q.k kVar;
        gi.k.m(parcel, "parcel");
        if (classLoader == null) {
            classLoader = y2.class.getClassLoader();
        }
        Object value = parcel.readValue(classLoader);
        int i6 = parcel.readInt();
        if (i6 == 0) {
            int i10 = q.l.f20449a;
            kVar = q.f.f20444a;
        } else if (i6 == 1) {
            int i11 = q.l.f20449a;
            kVar = q.m.f20450a;
        } else {
            if (i6 != 2) {
                throw new IllegalStateException(b3.d("Unsupported MutableState policy ", i6, " was restored"));
            }
            int i12 = q.l.f20449a;
            kVar = q.h.f20445a;
        }
        return new q.g(value, kVar);
    }

    @Override // android.os.Parcelable.ClassLoaderCreator
    public final Object createFromParcel(Parcel parcel, ClassLoader classLoader) {
        switch (this.f1380a) {
            case 0:
                return new z2(parcel, classLoader);
            case 1:
                return new r4(parcel, classLoader);
            case 2:
                return a(parcel, classLoader);
            case 3:
                return new k0.h(parcel, classLoader);
            case 4:
                if (parcel.readParcelable(classLoader) == null) {
                    return f1.b.f10139h;
                }
                throw new IllegalStateException("superState must be null");
            case 5:
                return new androidx.fragment.app.a0(parcel, classLoader);
            case 6:
                return new androidx.recyclerview.widget.i2(parcel, classLoader);
            case 7:
                return new j3.f(parcel);
            case 8:
                return new u3.f(parcel, classLoader);
            case 9:
                return new w3.p(parcel, classLoader);
            case 10:
                return new j6.c(parcel, classLoader);
            case 11:
                return new k6.b(parcel, classLoader);
            case 12:
                return new r6.b(parcel, classLoader);
            case 13:
                return new y6.a(parcel, classLoader);
            default:
                return new a7.w(parcel, classLoader);
        }
    }

    @Override // android.os.Parcelable.Creator
    public final Object[] newArray(int i6) {
        switch (this.f1380a) {
            case 0:
                return new z2[i6];
            case 1:
                return new r4[i6];
            case 2:
                return new q.g[i6];
            case 3:
                return new k0.h[i6];
            case 4:
                return new f1.b[i6];
            case 5:
                return new androidx.fragment.app.a0[i6];
            case 6:
                return new androidx.recyclerview.widget.i2[i6];
            case 7:
                return new j3.f[i6];
            case 8:
                return new u3.f[i6];
            case 9:
                return new w3.p[i6];
            case 10:
                return new j6.c[i6];
            case 11:
                return new k6.b[i6];
            case 12:
                return new r6.b[i6];
            case 13:
                return new y6.a[i6];
            default:
                return new a7.w[i6];
        }
    }

    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        switch (this.f1380a) {
            case 0:
                return new z2(parcel, null);
            case 1:
                return new r4(parcel, null);
            case 2:
                gi.k.m(parcel, "parcel");
                return a(parcel, null);
            case 3:
                return new k0.h(parcel, null);
            case 4:
                if (parcel.readParcelable(null) == null) {
                    return f1.b.f10139h;
                }
                throw new IllegalStateException("superState must be null");
            case 5:
                return new androidx.fragment.app.a0(parcel, null);
            case 6:
                return new androidx.recyclerview.widget.i2(parcel, null);
            case 7:
                return new j3.f(parcel);
            case 8:
                return new u3.f(parcel, null);
            case 9:
                return new w3.p(parcel, null);
            case 10:
                return new j6.c(parcel, (ClassLoader) null);
            case 11:
                return new k6.b(parcel, null);
            case 12:
                return new r6.b(parcel, null);
            case 13:
                return new y6.a(parcel, null);
            default:
                return new a7.w(parcel, null);
        }
    }
}
