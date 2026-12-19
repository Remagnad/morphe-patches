package q7;

import java.util.Iterator;
import java.util.ListIterator;

/* JADX INFO: loaded from: classes.dex */
public final class n extends o {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final transient int f20756i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient int f20757j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ o f20758k;

    public n(o oVar, int i6, int i10) {
        this.f20758k = oVar;
        this.f20756i = i6;
        this.f20757j = i10;
    }

    @Override // java.util.List
    public final Object get(int i6) {
        xn.s.g(i6, this.f20757j);
        return this.f20758k.get(i6 + this.f20756i);
    }

    @Override // q7.o, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
    public final Iterator iterator() {
        return listIterator(0);
    }

    @Override // q7.o, java.util.List
    public final ListIterator listIterator() {
        return listIterator(0);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f20757j;
    }

    @Override // q7.l
    public final Object[] t() {
        return this.f20758k.t();
    }

    @Override // q7.l
    public final int u() {
        return this.f20758k.v() + this.f20756i + this.f20757j;
    }

    @Override // q7.l
    public final int v() {
        return this.f20758k.v() + this.f20756i;
    }

    @Override // q7.o, java.util.List
    /* JADX INFO: renamed from: x */
    public final o subList(int i6, int i10) {
        xn.s.j(i6, i10, this.f20757j);
        int i11 = this.f20756i;
        return this.f20758k.subList(i6 + i11, i10 + i11);
    }

    @Override // q7.o, java.util.List
    public final /* bridge */ /* synthetic */ ListIterator listIterator(int i6) {
        return listIterator(i6);
    }
}
