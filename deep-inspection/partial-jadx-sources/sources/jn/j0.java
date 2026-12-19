package jn;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 implements Map.Entry, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f15793e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f15794h;

    public j0(Object obj, Object obj2) {
        this.f15793e = obj;
        this.f15794h = obj2;
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof j0)) {
            return false;
        }
        j0 j0Var = (j0) obj;
        return gi.k.d(this.f15793e, j0Var.f15793e) && gi.k.d(this.f15794h, j0Var.f15794h);
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        return this.f15793e;
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        return this.f15794h;
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        Object obj = this.f15793e;
        int iHashCode = (obj != null ? obj.hashCode() : 0) * 31;
        Object obj2 = this.f15794h;
        return iHashCode + (obj2 != null ? obj2.hashCode() : 0);
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    public final String toString() {
        return "MapEntry(key=" + this.f15793e + ", value=" + this.f15794h + ")";
    }
}
