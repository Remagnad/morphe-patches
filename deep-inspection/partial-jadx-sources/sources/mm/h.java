package mm;

import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f17969e;

    public static final Throwable a(Object obj) {
        if (obj instanceof g) {
            return ((g) obj).f17968e;
        }
        return null;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof h) {
            return gi.k.d(this.f17969e, ((h) obj).f17969e);
        }
        return false;
    }

    public final int hashCode() {
        Object obj = this.f17969e;
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }

    public final String toString() {
        Object obj = this.f17969e;
        if (obj instanceof g) {
            return ((g) obj).toString();
        }
        return "Success(" + obj + ')';
    }
}
