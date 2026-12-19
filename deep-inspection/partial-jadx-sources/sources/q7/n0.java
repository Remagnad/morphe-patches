package q7;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends q {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient Object f20759j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public transient int f20760k;

    public n0(Object obj) {
        obj.getClass();
        this.f20759j = obj;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        return this.f20759j.equals(obj);
    }

    @Override // q7.q, java.util.Collection, java.util.Set
    public final int hashCode() {
        int i6 = this.f20760k;
        if (i6 != 0) {
            return i6;
        }
        int iHashCode = this.f20759j.hashCode();
        this.f20760k = iHashCode;
        return iHashCode;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        return new r(this.f20759j);
    }

    @Override // q7.l
    public final int s(Object[] objArr) {
        objArr[0] = this.f20759j;
        return 1;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return 1;
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        return "[" + this.f20759j.toString() + ']';
    }

    @Override // q7.q
    public final boolean y() {
        return this.f20760k != 0;
    }

    public n0(int i6, Object obj) {
        this.f20759j = obj;
        this.f20760k = i6;
    }
}
