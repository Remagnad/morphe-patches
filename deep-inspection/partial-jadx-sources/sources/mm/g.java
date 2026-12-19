package mm;

import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Throwable f17968e;

    public g(Throwable th2) {
        gi.k.m(th2, "exception");
        this.f17968e = th2;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof g) {
            if (gi.k.d(this.f17968e, ((g) obj).f17968e)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f17968e.hashCode();
    }

    public final String toString() {
        return "Failure(" + this.f17968e + ')';
    }
}
