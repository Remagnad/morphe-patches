package q7;

import java.util.Collection;

/* JADX INFO: loaded from: classes.dex */
public abstract class j implements Collection {
    @Override // java.util.Collection
    public final boolean add(Object obj) {
        ((d) ((i) this)).f20710j.add(obj);
        return true;
    }

    @Override // java.util.Collection
    public final boolean addAll(Collection collection) {
        return ((d) ((i) this)).f20710j.addAll(collection);
    }

    @Override // java.util.Collection
    public final void clear() {
        ((y0) ((d) ((i) this)).f20710j).clear();
    }

    @Override // java.util.Collection
    public final boolean contains(Object obj) {
        return ((d) ((i) this)).f20710j.contains(obj);
    }

    @Override // java.util.Collection
    public final boolean containsAll(Collection collection) {
        return ((d) ((i) this)).f20710j.containsAll(collection);
    }

    @Override // java.util.Collection
    public final boolean isEmpty() {
        return ((d) ((i) this)).f20710j.isEmpty();
    }

    @Override // java.util.Collection
    public final boolean remove(Object obj) {
        return ((d) ((i) this)).f20710j.remove(obj);
    }

    @Override // java.util.Collection
    public final boolean removeAll(Collection collection) {
        return ((d) ((i) this)).f20710j.removeAll(collection);
    }

    @Override // java.util.Collection
    public final boolean retainAll(Collection collection) {
        return ((d) ((i) this)).f20710j.retainAll(collection);
    }

    @Override // java.util.Collection
    public final int size() {
        return ((y0) ((d) ((i) this)).f20710j).size();
    }
}
