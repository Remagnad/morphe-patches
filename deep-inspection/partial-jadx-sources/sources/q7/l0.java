package q7;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends c0 implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c0 f20754e;

    public l0(c0 c0Var) {
        c0Var.getClass();
        this.f20754e = c0Var;
    }

    @Override // q7.c0
    public final c0 a() {
        return this.f20754e;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        return this.f20754e.compare(obj2, obj);
    }

    @Override // java.util.Comparator
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof l0) {
            return this.f20754e.equals(((l0) obj).f20754e);
        }
        return false;
    }

    public final int hashCode() {
        return -this.f20754e.hashCode();
    }

    public final String toString() {
        return this.f20754e + ".reverse()";
    }
}
