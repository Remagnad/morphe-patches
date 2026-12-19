package androidx.datastore.preferences.protobuf;

import java.util.AbstractMap;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.SortedMap;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class f1 extends AbstractMap {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f1777m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f1778e;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f1781j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public volatile com.google.gson.internal.i f1782k;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f1779h = Collections.emptyList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Map f1780i = Collections.emptyMap();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Map f1783l = Collections.emptyMap();

    public f1(int i6) {
        this.f1778e = i6;
    }

    public final int a(Comparable comparable) {
        int size = this.f1779h.size() - 1;
        if (size >= 0) {
            int iCompareTo = comparable.compareTo(((i1) this.f1779h.get(size)).f1790e);
            if (iCompareTo > 0) {
                return -(size + 2);
            }
            if (iCompareTo == 0) {
                return size;
            }
        }
        int i6 = 0;
        while (i6 <= size) {
            int i10 = (i6 + size) / 2;
            int iCompareTo2 = comparable.compareTo(((i1) this.f1779h.get(i10)).f1790e);
            if (iCompareTo2 < 0) {
                size = i10 - 1;
            } else {
                if (iCompareTo2 <= 0) {
                    return i10;
                }
                i6 = i10 + 1;
            }
        }
        return -(i6 + 1);
    }

    public final void b() {
        if (this.f1781j) {
            throw new UnsupportedOperationException();
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public final void clear() {
        b();
        if (!this.f1779h.isEmpty()) {
            this.f1779h.clear();
        }
        if (this.f1780i.isEmpty()) {
            return;
        }
        this.f1780i.clear();
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final boolean containsKey(Object obj) {
        Comparable comparable = (Comparable) obj;
        return a(comparable) >= 0 || this.f1780i.containsKey(comparable);
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public final Set entrySet() {
        if (this.f1782k == null) {
            this.f1782k = new com.google.gson.internal.i(this);
        }
        return this.f1782k;
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f1)) {
            return super.equals(obj);
        }
        f1 f1Var = (f1) obj;
        int size = size();
        if (size != f1Var.size()) {
            return false;
        }
        int i6 = i();
        if (i6 != f1Var.i()) {
            return entrySet().equals(f1Var.entrySet());
        }
        for (int i10 = 0; i10 < i6; i10++) {
            if (!h(i10).equals(f1Var.h(i10))) {
                return false;
            }
        }
        if (i6 != size) {
            return this.f1780i.equals(f1Var.f1780i);
        }
        return true;
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public final Object get(Object obj) {
        Comparable comparable = (Comparable) obj;
        int iA = a(comparable);
        return iA >= 0 ? ((i1) this.f1779h.get(iA)).f1791h : this.f1780i.get(comparable);
    }

    public final Map.Entry h(int i6) {
        return (Map.Entry) this.f1779h.get(i6);
    }

    public final int i() {
        return this.f1779h.size();
    }

    public final Iterable j() {
        return this.f1780i.isEmpty() ? t0.f1852b : this.f1780i.entrySet();
    }

    public final SortedMap k() {
        b();
        if (this.f1780i.isEmpty() && !(this.f1780i instanceof TreeMap)) {
            TreeMap treeMap = new TreeMap();
            this.f1780i = treeMap;
            this.f1783l = treeMap.descendingMap();
        }
        return (SortedMap) this.f1780i;
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: l, reason: merged with bridge method [inline-methods] */
    public final int hashCode() {
        int i6 = i();
        int iHashCode = 0;
        for (int i10 = 0; i10 < i6; i10++) {
            iHashCode += ((i1) this.f1779h.get(i10)).hashCode();
        }
        return this.f1780i.size() > 0 ? iHashCode + this.f1780i.hashCode() : iHashCode;
    }

    public final Object m(Comparable comparable, Object obj) {
        b();
        int iA = a(comparable);
        if (iA >= 0) {
            return ((i1) this.f1779h.get(iA)).setValue(obj);
        }
        b();
        boolean zIsEmpty = this.f1779h.isEmpty();
        int i6 = this.f1778e;
        if (zIsEmpty && !(this.f1779h instanceof ArrayList)) {
            this.f1779h = new ArrayList(i6);
        }
        int i10 = -(iA + 1);
        if (i10 >= i6) {
            return k().put(comparable, obj);
        }
        if (this.f1779h.size() == i6) {
            i1 i1Var = (i1) this.f1779h.remove(i6 - 1);
            k().put(i1Var.f1790e, i1Var.f1791h);
        }
        this.f1779h.add(i10, new i1(this, comparable, obj));
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: n, reason: merged with bridge method [inline-methods] */
    public final Object remove(Object obj) {
        b();
        Comparable comparable = (Comparable) obj;
        int iA = a(comparable);
        if (iA >= 0) {
            return o(iA);
        }
        if (this.f1780i.isEmpty()) {
            return null;
        }
        return this.f1780i.remove(comparable);
    }

    public final Object o(int i6) {
        b();
        Object obj = ((i1) this.f1779h.remove(i6)).f1791h;
        if (!this.f1780i.isEmpty()) {
            Iterator it = k().entrySet().iterator();
            List list = this.f1779h;
            Map.Entry entry = (Map.Entry) it.next();
            list.add(new i1(this, (Comparable) entry.getKey(), entry.getValue()));
            it.remove();
        }
        return obj;
    }

    @Override // java.util.AbstractMap, java.util.Map
    /* JADX INFO: renamed from: p, reason: merged with bridge method [inline-methods] */
    public final int size() {
        return this.f1780i.size() + this.f1779h.size();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final /* bridge */ /* synthetic */ Object put(Object obj, Object obj2) {
        android.support.v4.media.e.w(obj);
        return m(null, obj2);
    }
}
