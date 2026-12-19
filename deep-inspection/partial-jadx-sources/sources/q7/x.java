package q7;

/* JADX INFO: loaded from: classes.dex */
public abstract class x {
    public abstract int a();

    public abstract Object b();

    public final boolean equals(Object obj) {
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return a() == xVar.a() && k9.a.x(b(), xVar.b());
    }

    public final int hashCode() {
        Object objB = b();
        return a() ^ (objB == null ? 0 : objB.hashCode());
    }

    public final String toString() {
        String strValueOf = String.valueOf(b());
        int iA = a();
        if (iA == 1) {
            return strValueOf;
        }
        return strValueOf + " x " + iA;
    }
}
