package androidx.datastore.preferences.protobuf;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class i1 implements Map.Entry, Comparable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Comparable f1790e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f1791h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f1 f1792i;

    public i1(f1 f1Var, Comparable comparable, Object obj) {
        this.f1792i = f1Var;
        this.f1790e = comparable;
        this.f1791h = obj;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f1790e.compareTo(((i1) obj).f1790e);
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        boolean zEquals;
        boolean zEquals2;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        Object key = entry.getKey();
        Comparable comparable = this.f1790e;
        if (comparable == null) {
            zEquals = key == null;
        } else {
            zEquals = comparable.equals(key);
        }
        if (zEquals) {
            Object obj2 = this.f1791h;
            Object value = entry.getValue();
            if (obj2 == null) {
                zEquals2 = value == null;
            } else {
                zEquals2 = obj2.equals(value);
            }
            if (zEquals2) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        return this.f1790e;
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        return this.f1791h;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        Comparable comparable = this.f1790e;
        int iHashCode = comparable == null ? 0 : comparable.hashCode();
        Object obj = this.f1791h;
        return iHashCode ^ (obj != null ? obj.hashCode() : 0);
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        int i6 = f1.f1777m;
        this.f1792i.b();
        Object obj2 = this.f1791h;
        this.f1791h = obj;
        return obj2;
    }

    public final String toString() {
        return this.f1790e + "=" + this.f1791h;
    }
}
