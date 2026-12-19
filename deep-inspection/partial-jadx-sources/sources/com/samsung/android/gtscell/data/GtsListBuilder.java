package com.samsung.android.gtscell.data;

import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import vm.a;

/* JADX INFO: loaded from: classes2.dex */
public abstract class GtsListBuilder<B, T> implements Iterable<B>, a {
    private final List<B> _list = new ArrayList();

    public class IteratorImpl implements Iterator<B>, a {
        private int index;

        public IteratorImpl() {
        }

        public final int getIndex() {
            return this.index;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.index < GtsListBuilder.this.size();
        }

        @Override // java.util.Iterator
        public B next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            GtsListBuilder gtsListBuilder = GtsListBuilder.this;
            int i6 = this.index;
            this.index = i6 + 1;
            B b3 = (B) gtsListBuilder.getAt(i6);
            if (b3 != null) {
                return b3;
            }
            k.X();
            throw null;
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        public final void setIndex(int i6) {
            this.index = i6;
        }
    }

    public final GtsListBuilder<B, T> add(B b3) {
        this._list.add(b3);
        return this;
    }

    public final GtsListBuilder<B, T> addAll(Collection<? extends B> collection) {
        k.n(collection, "elements");
        this._list.addAll(collection);
        return this;
    }

    public abstract T build();

    public final void clear() {
        this._list.clear();
    }

    public final B getAt(int i6) {
        if (i6 >= this._list.size() || i6 < 0) {
            return null;
        }
        return this._list.get(i6);
    }

    public final int indexOf(B b3) {
        return this._list.indexOf(b3);
    }

    @Override // java.lang.Iterable
    public Iterator<B> iterator() {
        return new IteratorImpl();
    }

    public final boolean remove(B b3) {
        int iIndexOf = indexOf(b3);
        if (iIndexOf < 0) {
            return false;
        }
        removeAt(iIndexOf);
        return true;
    }

    public final B removeAt(int i6) {
        if (i6 >= this._list.size() || i6 < 0) {
            return null;
        }
        return this._list.remove(i6);
    }

    public final B set(int i6, B b3) {
        if (i6 >= this._list.size() || i6 < 0) {
            return null;
        }
        B b10 = this._list.get(i6);
        this._list.set(i6, b3);
        return b10;
    }

    public final int size() {
        return this._list.size();
    }

    public final boolean add(int i6, B b3) {
        if (i6 > this._list.size() || i6 < 0) {
            return false;
        }
        this._list.add(i6, b3);
        return true;
    }
}
