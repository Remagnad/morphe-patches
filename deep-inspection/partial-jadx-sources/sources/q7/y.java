package q7;

/* JADX INFO: loaded from: classes.dex */
public abstract class y extends m0 {
    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final void clear() {
        s().clear();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return xVar.a() > 0 && s().j(xVar.b()) == xVar.a();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean remove(Object obj) {
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        Object objB = xVar.b();
        int iA = xVar.a();
        if (iA != 0) {
            return s().d(iA, objB);
        }
        return false;
    }

    public abstract v s();
}
