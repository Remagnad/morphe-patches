package q7;

import java.io.Serializable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class g extends c0 implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p7.d f20724e = u.f20777e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c0 f20725h;

    public g(c0 c0Var) {
        this.f20725h = c0Var;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        p7.d dVar = this.f20724e;
        return this.f20725h.compare(dVar.apply(obj), dVar.apply(obj2));
    }

    @Override // java.util.Comparator
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return this.f20724e.equals(gVar.f20724e) && this.f20725h.equals(gVar.f20725h);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f20724e, this.f20725h});
    }

    public final String toString() {
        return this.f20725h + ".onResultOf(" + this.f20724e + ")";
    }
}
