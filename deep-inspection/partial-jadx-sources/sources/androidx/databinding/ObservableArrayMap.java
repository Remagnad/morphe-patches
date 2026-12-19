package androidx.databinding;

import androidx.collection.b;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class ObservableArrayMap<K, V> extends b implements ObservableMap<K, V> {
    private transient MapChangeRegistry mListeners;

    private void notifyChange(Object obj) {
        MapChangeRegistry mapChangeRegistry = this.mListeners;
        if (mapChangeRegistry != null) {
            mapChangeRegistry.notifyCallbacks(this, 0, obj);
        }
    }

    @Override // androidx.databinding.ObservableMap
    public void addOnMapChangedCallback(ObservableMap.OnMapChangedCallback<? extends ObservableMap<K, V>, K, V> onMapChangedCallback) {
        if (this.mListeners == null) {
            this.mListeners = new MapChangeRegistry();
        }
        this.mListeners.add(onMapChangedCallback);
    }

    @Override // androidx.collection.k, java.util.Map
    public void clear() {
        if (isEmpty()) {
            return;
        }
        super.clear();
        notifyChange(null);
    }

    @Override // androidx.collection.k, java.util.Map
    public V put(K k10, V v2) {
        super.put(k10, v2);
        notifyChange(k10);
        return v2;
    }

    public boolean removeAll(Collection<?> collection) {
        Iterator<?> it = collection.iterator();
        boolean z2 = false;
        while (it.hasNext()) {
            int iIndexOfKey = indexOfKey(it.next());
            if (iIndexOfKey >= 0) {
                removeAt(iIndexOfKey);
                z2 = true;
            }
        }
        return z2;
    }

    @Override // androidx.collection.k
    public V removeAt(int i6) {
        Object objKeyAt = keyAt(i6);
        V v2 = (V) super.removeAt(i6);
        if (v2 != null) {
            notifyChange(objKeyAt);
        }
        return v2;
    }

    @Override // androidx.databinding.ObservableMap
    public void removeOnMapChangedCallback(ObservableMap.OnMapChangedCallback<? extends ObservableMap<K, V>, K, V> onMapChangedCallback) {
        MapChangeRegistry mapChangeRegistry = this.mListeners;
        if (mapChangeRegistry != null) {
            mapChangeRegistry.remove(onMapChangedCallback);
        }
    }

    public boolean retainAll(Collection<?> collection) {
        boolean z2 = false;
        for (int size = size() - 1; size >= 0; size--) {
            if (!collection.contains(keyAt(size))) {
                removeAt(size);
                z2 = true;
            }
        }
        return z2;
    }

    @Override // androidx.collection.k
    public V setValueAt(int i6, V v2) {
        Object objKeyAt = keyAt(i6);
        V v10 = (V) super.setValueAt(i6, v2);
        notifyChange(objKeyAt);
        return v10;
    }
}
