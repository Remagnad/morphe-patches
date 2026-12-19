package om;

import gi.k;
import java.util.ListIterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements ListIterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f19511e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f19512h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f19513i;

    public a(b bVar, int i6) {
        k.m(bVar, "list");
        this.f19511e = bVar;
        this.f19512h = i6;
        this.f19513i = -1;
    }

    @Override // java.util.ListIterator
    public final void add(Object obj) {
        int i6 = this.f19512h;
        this.f19512h = i6 + 1;
        this.f19511e.add(i6, obj);
        this.f19513i = -1;
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final boolean hasNext() {
        return this.f19512h < this.f19511e.f19516i;
    }

    @Override // java.util.ListIterator
    public final boolean hasPrevious() {
        return this.f19512h > 0;
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final Object next() {
        int i6 = this.f19512h;
        b bVar = this.f19511e;
        if (i6 >= bVar.f19516i) {
            throw new NoSuchElementException();
        }
        this.f19512h = i6 + 1;
        this.f19513i = i6;
        return bVar.f19514e[bVar.f19515h + i6];
    }

    @Override // java.util.ListIterator
    public final int nextIndex() {
        return this.f19512h;
    }

    @Override // java.util.ListIterator
    public final Object previous() {
        int i6 = this.f19512h;
        if (i6 <= 0) {
            throw new NoSuchElementException();
        }
        int i10 = i6 - 1;
        this.f19512h = i10;
        this.f19513i = i10;
        b bVar = this.f19511e;
        return bVar.f19514e[bVar.f19515h + i10];
    }

    @Override // java.util.ListIterator
    public final int previousIndex() {
        return this.f19512h - 1;
    }

    @Override // java.util.ListIterator, java.util.Iterator
    public final void remove() {
        int i6 = this.f19513i;
        if (!(i6 != -1)) {
            throw new IllegalStateException("Call next() or previous() before removing element from the iterator.".toString());
        }
        this.f19511e.remove(i6);
        this.f19512h = this.f19513i;
        this.f19513i = -1;
    }

    @Override // java.util.ListIterator
    public final void set(Object obj) {
        int i6 = this.f19513i;
        if (!(i6 != -1)) {
            throw new IllegalStateException("Call next() or previous() before replacing element from the iterator.".toString());
        }
        this.f19511e.set(i6, obj);
    }
}
