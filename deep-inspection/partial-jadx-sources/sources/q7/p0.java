package q7;

import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.SortedSet;

/* JADX INFO: loaded from: classes.dex */
public abstract class p0 extends m0 implements SortedSet {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final o0 f20765e;

    public p0(o0 o0Var) {
        this.f20765e = o0Var;
    }

    @Override // java.util.SortedSet
    public final Comparator comparator() {
        return this.f20765e.comparator();
    }

    @Override // java.util.SortedSet
    public final Object first() {
        x xVarG = this.f20765e.g();
        if (xVarG != null) {
            return xVarG.b();
        }
        throw new NoSuchElementException();
    }

    @Override // java.util.SortedSet
    public final SortedSet headSet(Object obj) {
        return this.f20765e.n(obj, f.OPEN).k();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        return new w(this.f20765e.entrySet().iterator());
    }

    @Override // java.util.SortedSet
    public final Object last() {
        x xVarF = this.f20765e.f();
        if (xVarF != null) {
            return xVarF.b();
        }
        throw new NoSuchElementException();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    /* JADX INFO: renamed from: s, reason: merged with bridge method [inline-methods] */
    public final void clear() {
        this.f20765e.clear();
    }

    @Override // java.util.SortedSet
    public final SortedSet subSet(Object obj, Object obj2) {
        return this.f20765e.o(obj, f.CLOSED, obj2, f.OPEN).k();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    /* JADX INFO: renamed from: t, reason: merged with bridge method [inline-methods] */
    public final boolean contains(Object obj) {
        return this.f20765e.contains(obj);
    }

    @Override // java.util.SortedSet
    public final SortedSet tailSet(Object obj) {
        return this.f20765e.q(obj, f.CLOSED).k();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    /* JADX INFO: renamed from: u, reason: merged with bridge method [inline-methods] */
    public final boolean containsAll(Collection collection) {
        return this.f20765e.containsAll(collection);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    /* JADX INFO: renamed from: v, reason: merged with bridge method [inline-methods] */
    public final boolean isEmpty() {
        return this.f20765e.isEmpty();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    /* JADX INFO: renamed from: w, reason: merged with bridge method [inline-methods] */
    public final boolean remove(Object obj) {
        return this.f20765e.l(Integer.MAX_VALUE, obj) > 0;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    /* JADX INFO: renamed from: x, reason: merged with bridge method [inline-methods] */
    public final int size() {
        return this.f20765e.entrySet().size();
    }
}
