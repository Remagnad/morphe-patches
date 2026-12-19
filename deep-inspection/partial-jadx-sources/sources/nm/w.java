package nm;

import java.util.Collection;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Map f18321e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final um.c f18322h;

    public w(Map map, um.c cVar) {
        gi.k.m(map, "map");
        this.f18321e = map;
        this.f18322h = cVar;
    }

    @Override // java.util.Map
    public final void clear() {
        this.f18321e.clear();
    }

    @Override // java.util.Map
    public final boolean containsKey(Object obj) {
        return this.f18321e.containsKey(obj);
    }

    @Override // java.util.Map
    public final boolean containsValue(Object obj) {
        return this.f18321e.containsValue(obj);
    }

    @Override // java.util.Map
    public final Set entrySet() {
        return this.f18321e.entrySet();
    }

    @Override // java.util.Map
    public final boolean equals(Object obj) {
        return this.f18321e.equals(obj);
    }

    @Override // java.util.Map
    public final Object get(Object obj) {
        return this.f18321e.get(obj);
    }

    @Override // java.util.Map
    public final int hashCode() {
        return this.f18321e.hashCode();
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return this.f18321e.isEmpty();
    }

    @Override // java.util.Map
    public final Set keySet() {
        return this.f18321e.keySet();
    }

    @Override // java.util.Map
    public final Object put(Object obj, Object obj2) {
        return this.f18321e.put(obj, obj2);
    }

    @Override // java.util.Map
    public final void putAll(Map map) {
        gi.k.m(map, "from");
        this.f18321e.putAll(map);
    }

    @Override // java.util.Map
    public final Object remove(Object obj) {
        return this.f18321e.remove(obj);
    }

    @Override // java.util.Map
    public final int size() {
        return this.f18321e.size();
    }

    public final String toString() {
        return this.f18321e.toString();
    }

    @Override // java.util.Map
    public final Collection values() {
        return this.f18321e.values();
    }
}
