package q7;

import java.io.Serializable;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class h extends c0 implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Comparator f20728e;

    public h(Comparator comparator) {
        comparator.getClass();
        this.f20728e = comparator;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        return this.f20728e.compare(obj, obj2);
    }

    @Override // java.util.Comparator
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof h) {
            return this.f20728e.equals(((h) obj).f20728e);
        }
        return false;
    }

    public final int hashCode() {
        return this.f20728e.hashCode();
    }

    public final String toString() {
        return this.f20728e.toString();
    }
}
