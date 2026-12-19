package q7;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends q {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient p f20726j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final transient o f20727k;

    public g0(p pVar, h0 h0Var) {
        this.f20726j = pVar;
        this.f20727k = h0Var;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        return this.f20726j.get(obj) != null;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        return this.f20727k.listIterator(0);
    }

    @Override // q7.l
    public final int s(Object[] objArr) {
        return this.f20727k.s(objArr);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return ((i0) this.f20726j).f20738l;
    }
}
