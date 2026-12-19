package androidx.collection;

import java.util.Collection;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class b extends k implements Map {
    j mCollections;

    public b() {
    }

    public boolean containsAll(Collection<?> collection) {
        Iterator<?> it = collection.iterator();
        while (it.hasNext()) {
            if (!containsKey(it.next())) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.Map
    public Set<Map.Entry<Object, Object>> entrySet() {
        int i6 = 0;
        if (this.mCollections == null) {
            this.mCollections = new a(i6, this);
        }
        j jVar = this.mCollections;
        if (jVar.f1432a == null) {
            jVar.f1432a = new g(jVar, i6);
        }
        return jVar.f1432a;
    }

    @Override // java.util.Map
    public Set<Object> keySet() {
        if (this.mCollections == null) {
            this.mCollections = new a(0, this);
        }
        j jVar = this.mCollections;
        if (jVar.f1433b == null) {
            jVar.f1433b = new g(jVar, 1);
        }
        return jVar.f1433b;
    }

    @Override // java.util.Map
    public void putAll(Map<Object, Object> map) {
        ensureCapacity(map.size() + this.mSize);
        for (Map.Entry<Object, Object> entry : map.entrySet()) {
            put(entry.getKey(), entry.getValue());
        }
    }

    @Override // java.util.Map
    public Collection<Object> values() {
        if (this.mCollections == null) {
            this.mCollections = new a(0, this);
        }
        j jVar = this.mCollections;
        if (jVar.f1434c == null) {
            jVar.f1434c = new i(jVar);
        }
        return jVar.f1434c;
    }

    public b(int i6) {
        super(i6);
    }

    public b(b bVar) {
        if (bVar != null) {
            putAll((k) bVar);
        }
    }
}
