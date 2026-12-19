package en;

import gi.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f9917a;

    public f(long j10) {
        this.f9917a = j10;
    }

    public final long a() {
        return this.f9917a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        fVar.getClass();
        n nVar = n.f17980a;
        if (!k.d(nVar, nVar)) {
            return false;
        }
        int i6 = a.f9906i;
        return (this.f9917a > fVar.f9917a ? 1 : (this.f9917a == fVar.f9917a ? 0 : -1)) == 0;
    }

    public final int hashCode() {
        int iHashCode = n.f17980a.hashCode() * 31;
        int i6 = a.f9906i;
        return Long.hashCode(this.f9917a) + iHashCode;
    }

    public final String toString() {
        return "TimedValue(value=" + n.f17980a + ", duration=" + ((Object) a.f(this.f9917a)) + ')';
    }
}
