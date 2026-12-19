package q7;

import java.util.ListIterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends z0 implements ListIterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f20697e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f20698h;

    public a(int i6, int i10) {
        xn.s.i(i10, i6);
        this.f20697e = i6;
        this.f20698h = i10;
    }

    public final void a(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.ListIterator
    public final /* bridge */ /* synthetic */ void add(Object obj) {
        a(obj);
        throw null;
    }

    public final void b(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Iterator, java.util.ListIterator
    public final boolean hasNext() {
        return this.f20698h < this.f20697e;
    }

    @Override // java.util.ListIterator
    public final boolean hasPrevious() {
        return this.f20698h > 0;
    }

    @Override // java.util.Iterator, java.util.ListIterator
    public final Object next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        int i6 = this.f20698h;
        this.f20698h = i6 + 1;
        return ((m) this).f20755i.get(i6);
    }

    @Override // java.util.ListIterator
    public final int nextIndex() {
        return this.f20698h;
    }

    @Override // java.util.ListIterator
    public final Object previous() {
        if (!hasPrevious()) {
            throw new NoSuchElementException();
        }
        int i6 = this.f20698h - 1;
        this.f20698h = i6;
        return ((m) this).f20755i.get(i6);
    }

    @Override // java.util.ListIterator
    public final int previousIndex() {
        return this.f20698h - 1;
    }

    @Override // java.util.ListIterator
    public final /* bridge */ /* synthetic */ void set(Object obj) {
        b(obj);
        throw null;
    }
}
