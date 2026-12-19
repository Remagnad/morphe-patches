package mm;

import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f17976e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f17977h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f17978i;

    public k(Object obj, Object obj2, Object obj3) {
        this.f17976e = obj;
        this.f17977h = obj2;
        this.f17978i = obj3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof k)) {
            return false;
        }
        k kVar = (k) obj;
        return gi.k.d(this.f17976e, kVar.f17976e) && gi.k.d(this.f17977h, kVar.f17977h) && gi.k.d(this.f17978i, kVar.f17978i);
    }

    public final int hashCode() {
        Object obj = this.f17976e;
        int iHashCode = (obj == null ? 0 : obj.hashCode()) * 31;
        Object obj2 = this.f17977h;
        int iHashCode2 = (iHashCode + (obj2 == null ? 0 : obj2.hashCode())) * 31;
        Object obj3 = this.f17978i;
        return iHashCode2 + (obj3 != null ? obj3.hashCode() : 0);
    }

    public final String toString() {
        return "(" + this.f17976e + ", " + this.f17977h + ", " + this.f17978i + ')';
    }
}
