package x0;

import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f25127a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f25128b;

    public d(Parcelable parcelable, Object obj) {
        this.f25127a = parcelable;
        this.f25128b = obj;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return c.a(dVar.f25127a, this.f25127a) && c.a(dVar.f25128b, this.f25128b);
    }

    public final int hashCode() {
        Object obj = this.f25127a;
        int iHashCode = obj == null ? 0 : obj.hashCode();
        Object obj2 = this.f25128b;
        return iHashCode ^ (obj2 != null ? obj2.hashCode() : 0);
    }

    public final String toString() {
        return "Pair{" + this.f25127a + " " + this.f25128b + "}";
    }
}
