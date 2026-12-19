package androidx.datastore.preferences.protobuf;

import java.util.ListIterator;

/* JADX INFO: loaded from: classes.dex */
public final class n1 implements ListIterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ListIterator f1831e;

    public n1(p1 p1Var, int i6) {
        this.f1831e = p1Var.f1839e.listIterator(i6);
    }

    @Override // java.util.ListIterator
    public final void add(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final boolean hasNext() {
        return this.f1831e.hasNext();
    }

    @Override // java.util.ListIterator
    public final boolean hasPrevious() {
        return this.f1831e.hasPrevious();
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final Object next() {
        return (String) this.f1831e.next();
    }

    @Override // java.util.ListIterator
    public final int nextIndex() {
        return this.f1831e.nextIndex();
    }

    @Override // java.util.ListIterator
    public final Object previous() {
        return (String) this.f1831e.previous();
    }

    @Override // java.util.ListIterator
    public final int previousIndex() {
        return this.f1831e.previousIndex();
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.ListIterator
    public final void set(Object obj) {
        throw new UnsupportedOperationException();
    }
}
