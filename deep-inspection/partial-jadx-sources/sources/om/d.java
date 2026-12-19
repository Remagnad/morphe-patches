package om;

import gi.k;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements Map.Entry, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f19521e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f19522h;

    public d(f fVar, int i6) {
        k.m(fVar, "map");
        this.f19521e = fVar;
        this.f19522h = i6;
    }

    @Override // java.util.Map.Entry
    public final boolean equals(Object obj) {
        if (obj instanceof Map.Entry) {
            Map.Entry entry = (Map.Entry) obj;
            if (k.d(entry.getKey(), getKey()) && k.d(entry.getValue(), getValue())) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.Map.Entry
    public final Object getKey() {
        return this.f19521e.f19526e[this.f19522h];
    }

    @Override // java.util.Map.Entry
    public final Object getValue() {
        Object[] objArr = this.f19521e.f19527h;
        k.j(objArr);
        return objArr[this.f19522h];
    }

    @Override // java.util.Map.Entry
    public final int hashCode() {
        Object key = getKey();
        int iHashCode = key != null ? key.hashCode() : 0;
        Object value = getValue();
        return iHashCode ^ (value != null ? value.hashCode() : 0);
    }

    @Override // java.util.Map.Entry
    public final Object setValue(Object obj) {
        f fVar = this.f19521e;
        fVar.b();
        Object[] objArrC = fVar.f19527h;
        if (objArrC == null) {
            objArrC = k9.c.c(fVar.f19526e.length);
            fVar.f19527h = objArrC;
        }
        int i6 = this.f19522h;
        Object obj2 = objArrC[i6];
        objArrC[i6] = obj;
        return obj2;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(getKey());
        sb2.append('=');
        sb2.append(getValue());
        return sb2.toString();
    }
}
