package g7;

import android.os.Parcel;
import android.os.Parcelable;
import android.os.PersistableBundle;
import f7.d;
import java.util.Arrays;
import p3.l;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Parcelable {
    public static final Parcelable.Creator<a> CREATOR = new l(11);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f11631e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f11632h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PersistableBundle f11633i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final PersistableBundle f11634j;

    public a(long j10, b bVar, PersistableBundle persistableBundle, PersistableBundle persistableBundle2) {
        s.e("Timestamp cannot be negative.", j10 >= 0);
        if (bVar == null) {
            throw new NullPointerException("MetricKey cannot be null.");
        }
        if (persistableBundle == null) {
            throw new NullPointerException("Bundle cannot be null.");
        }
        s.e("Bundle cannot be empty.", !persistableBundle.isEmpty());
        if (persistableBundle2 == null) {
            throw new NullPointerException("piiValues cannot be null.");
        }
        for (String str : persistableBundle.keySet()) {
            k9.a.f(str, 3, 50, "bundle key");
            Object obj = persistableBundle.get(str);
            if (obj instanceof String) {
                s.e(String.format("Maximum length of string value for key='%s' cannot exceed %s.", str, 50), ((String) obj).length() <= 50);
            }
        }
        this.f11631e = j10;
        this.f11632h = bVar;
        this.f11633i = new PersistableBundle(persistableBundle);
        this.f11634j = new PersistableBundle(persistableBundle2);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0044  */
    /* JADX WARN: Code duplicated, block: B:34:0x005b  */
    /* JADX WARN: Code duplicated, block: B:39:? A[RETURN, SYNTHETIC] */
    public final boolean equals(Object obj) {
        boolean z2;
        PersistableBundle persistableBundle;
        PersistableBundle persistableBundle2;
        boolean z3;
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        if (this.f11631e == aVar.f11631e) {
            b bVar = this.f11632h;
            b bVar2 = aVar.f11632h;
            if (bVar == bVar2 || (bVar != null && bVar.equals(bVar2))) {
                PersistableBundle persistableBundle3 = this.f11633i;
                PersistableBundle persistableBundle4 = aVar.f11633i;
                if (persistableBundle3 != persistableBundle4) {
                    if (!d.c(persistableBundle3).equals(d.c(persistableBundle4))) {
                        z2 = false;
                    }
                    if (z2) {
                        persistableBundle = this.f11634j;
                        persistableBundle2 = aVar.f11634j;
                        if (persistableBundle != persistableBundle2 || d.c(persistableBundle).equals(d.c(persistableBundle2))) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                        if (z3) {
                            return true;
                        }
                    }
                } else {
                    j7.a aVar2 = d.f10389a;
                }
                z2 = true;
                if (z2) {
                    persistableBundle = this.f11634j;
                    persistableBundle2 = aVar.f11634j;
                    if (persistableBundle != persistableBundle2) {
                        z3 = true;
                    } else {
                        z3 = true;
                    }
                    if (z3) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Long.valueOf(this.f11631e), this.f11632h, this.f11633i, this.f11634j});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeLong(this.f11631e);
        parcel.writeParcelable(this.f11632h, i6);
        parcel.writePersistableBundle(this.f11633i);
        parcel.writePersistableBundle(this.f11634j);
    }
}
