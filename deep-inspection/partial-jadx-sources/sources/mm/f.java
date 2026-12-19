package mm;

import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f17966e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f17967h;

    public f(Object obj, Object obj2) {
        this.f17966e = obj;
        this.f17967h = obj2;
    }

    public final Object a() {
        return this.f17966e;
    }

    public final Object b() {
        return this.f17967h;
    }

    public final Object c() {
        return this.f17966e;
    }

    public final Object d() {
        return this.f17967h;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return gi.k.d(this.f17966e, fVar.f17966e) && gi.k.d(this.f17967h, fVar.f17967h);
    }

    public final int hashCode() {
        Object obj = this.f17966e;
        int iHashCode = (obj == null ? 0 : obj.hashCode()) * 31;
        Object obj2 = this.f17967h;
        return iHashCode + (obj2 != null ? obj2.hashCode() : 0);
    }

    public final String toString() {
        return "(" + this.f17966e + ", " + this.f17967h + ')';
    }
}
