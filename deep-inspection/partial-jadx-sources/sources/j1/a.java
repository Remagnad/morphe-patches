package j1;

import gi.k;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class a extends f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map f14706a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicBoolean f14707b;

    public /* synthetic */ a(boolean z2) {
        this(new LinkedHashMap(), z2);
    }

    @Override // j1.f
    public final Object a(d dVar) {
        k.m(dVar, "key");
        return this.f14706a.get(dVar);
    }

    public final void b() {
        if (!(!this.f14707b.get())) {
            throw new IllegalStateException("Do mutate preferences once returned to DataStore.".toString());
        }
    }

    public final void c(d dVar) {
        k.m(dVar, "key");
        b();
        this.f14706a.remove(dVar);
    }

    public final void d(d dVar, Object obj) {
        k.m(dVar, "key");
        e(dVar, obj);
    }

    public final void e(d dVar, Object obj) {
        k.m(dVar, "key");
        b();
        if (obj == null) {
            c(dVar);
            return;
        }
        boolean z2 = obj instanceof Set;
        Map map = this.f14706a;
        if (!z2) {
            map.put(dVar, obj);
            return;
        }
        Set setUnmodifiableSet = Collections.unmodifiableSet(m.a1((Iterable) obj));
        k.l(setUnmodifiableSet, "unmodifiableSet(value.toSet())");
        map.put(dVar, setUnmodifiableSet);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof a)) {
            return false;
        }
        return k.d(this.f14706a, ((a) obj).f14706a);
    }

    public final int hashCode() {
        return this.f14706a.hashCode();
    }

    public final String toString() {
        return m.M0(this.f14706a.entrySet(), ",\n", "{\n", "\n}", t.f.f22677k, 24);
    }

    public a(Map map, boolean z2) {
        k.m(map, "preferencesMap");
        this.f14706a = map;
        this.f14707b = new AtomicBoolean(z2);
    }
}
