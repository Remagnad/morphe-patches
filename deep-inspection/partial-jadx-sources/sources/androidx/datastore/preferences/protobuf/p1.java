package androidx.datastore.preferences.protobuf;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes.dex */
public final class p1 extends AbstractList implements g0, RandomAccess {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g0 f1839e;

    public p1(g0 g0Var) {
        this.f1839e = g0Var;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i6) {
        return (String) this.f1839e.get(i6);
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final void h(h hVar) {
        throw new UnsupportedOperationException();
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final List i() {
        return this.f1839e.i();
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
    public final Iterator iterator() {
        return new o1(this);
    }

    @Override // java.util.AbstractList, java.util.List
    public final ListIterator listIterator(int i6) {
        return new n1(this, i6);
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final g0 p() {
        return this;
    }

    @Override // androidx.datastore.preferences.protobuf.g0
    public final Object r(int i6) {
        return this.f1839e.r(i6);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f1839e.size();
    }
}
