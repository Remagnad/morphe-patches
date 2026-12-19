package om;

import gi.k;
import java.io.Serializable;
import java.util.Arrays;
import java.util.Collection;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements Map, Serializable, vm.d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object[] f19526e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object[] f19527h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int[] f19528i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int[] f19529j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f19530k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f19531l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f19532m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f19533n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public g f19534o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public h f19535p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public g f19536q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f19537r;

    static {
        new oc.a();
    }

    public f() {
        Object[] objArrC = k9.c.c(8);
        int iHighestOneBit = Integer.highestOneBit(24);
        this.f19526e = objArrC;
        this.f19527h = null;
        this.f19528i = new int[8];
        this.f19529j = new int[iHighestOneBit];
        this.f19530k = 2;
        this.f19531l = 0;
        this.f19532m = Integer.numberOfLeadingZeros(iHighestOneBit) + 1;
    }

    public final int a(Object obj) {
        b();
        while (true) {
            int iG = g(obj);
            int i6 = this.f19530k * 2;
            int length = this.f19529j.length / 2;
            if (i6 > length) {
                i6 = length;
            }
            int i10 = 0;
            while (true) {
                int[] iArr = this.f19529j;
                int i11 = iArr[iG];
                if (i11 <= 0) {
                    int i12 = this.f19531l;
                    Object[] objArr = this.f19526e;
                    if (i12 >= objArr.length) {
                        e(1);
                        break;
                    }
                    int i13 = i12 + 1;
                    this.f19531l = i13;
                    objArr[i12] = obj;
                    this.f19528i[i12] = iG;
                    iArr[iG] = i13;
                    this.f19533n++;
                    if (i10 > this.f19530k) {
                        this.f19530k = i10;
                    }
                    return i12;
                }
                if (k.d(this.f19526e[i11 - 1], obj)) {
                    return -i11;
                }
                i10++;
                if (i10 > i6) {
                    h(this.f19529j.length * 2);
                    break;
                }
                iG = iG == 0 ? this.f19529j.length - 1 : iG - 1;
            }
        }
    }

    public final void b() {
        if (this.f19537r) {
            throw new UnsupportedOperationException();
        }
    }

    public final boolean c(Collection collection) {
        k.m(collection, "m");
        for (Object obj : collection) {
            if (obj != null) {
                try {
                    if (!d((Map.Entry) obj)) {
                    }
                } catch (ClassCastException unused) {
                }
            }
            return false;
        }
        return true;
    }

    @Override // java.util.Map
    public final void clear() {
        b();
        an.b it = new an.c(0, this.f19531l - 1).iterator();
        while (it.f538i) {
            int iA = it.a();
            int[] iArr = this.f19528i;
            int i6 = iArr[iA];
            if (i6 >= 0) {
                this.f19529j[i6] = 0;
                iArr[iA] = -1;
            }
        }
        k9.c.A0(this.f19526e, 0, this.f19531l);
        Object[] objArr = this.f19527h;
        if (objArr != null) {
            k9.c.A0(objArr, 0, this.f19531l);
        }
        this.f19533n = 0;
        this.f19531l = 0;
    }

    @Override // java.util.Map
    public final boolean containsKey(Object obj) {
        return f(obj) >= 0;
    }

    @Override // java.util.Map
    public final boolean containsValue(Object obj) {
        int i6;
        int i10 = this.f19531l;
        while (true) {
            i6 = -1;
            i10--;
            if (i10 < 0) {
                break;
            }
            if (this.f19528i[i10] >= 0) {
                Object[] objArr = this.f19527h;
                k.j(objArr);
                if (k.d(objArr[i10], obj)) {
                    i6 = i10;
                    break;
                }
            }
        }
        return i6 >= 0;
    }

    public final boolean d(Map.Entry entry) {
        k.m(entry, "entry");
        int iF = f(entry.getKey());
        if (iF < 0) {
            return false;
        }
        Object[] objArr = this.f19527h;
        k.j(objArr);
        return k.d(objArr[iF], entry.getValue());
    }

    public final void e(int i6) {
        Object[] objArrCopyOf;
        Object[] objArr = this.f19526e;
        int length = objArr.length;
        int i10 = this.f19531l;
        int i11 = length - i10;
        int i12 = i10 - this.f19533n;
        if (i11 < i6 && i11 + i12 >= i6 && i12 >= objArr.length / 4) {
            h(this.f19529j.length);
            return;
        }
        int i13 = i10 + i6;
        if (i13 < 0) {
            throw new OutOfMemoryError();
        }
        if (i13 > objArr.length) {
            int length2 = (objArr.length * 3) / 2;
            if (i13 <= length2) {
                i13 = length2;
            }
            Object[] objArrCopyOf2 = Arrays.copyOf(objArr, i13);
            k.l(objArrCopyOf2, "copyOf(this, newSize)");
            this.f19526e = objArrCopyOf2;
            Object[] objArr2 = this.f19527h;
            if (objArr2 != null) {
                objArrCopyOf = Arrays.copyOf(objArr2, i13);
                k.l(objArrCopyOf, "copyOf(this, newSize)");
            } else {
                objArrCopyOf = null;
            }
            this.f19527h = objArrCopyOf;
            int[] iArrCopyOf = Arrays.copyOf(this.f19528i, i13);
            k.l(iArrCopyOf, "copyOf(this, newSize)");
            this.f19528i = iArrCopyOf;
            int iHighestOneBit = Integer.highestOneBit((i13 >= 1 ? i13 : 1) * 3);
            if (iHighestOneBit > this.f19529j.length) {
                h(iHighestOneBit);
            }
        }
    }

    @Override // java.util.Map
    public final Set entrySet() {
        g gVar = this.f19536q;
        if (gVar != null) {
            return gVar;
        }
        g gVar2 = new g(this, 0);
        this.f19536q = gVar2;
        return gVar2;
    }

    @Override // java.util.Map
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof Map) {
            Map map = (Map) obj;
            if (this.f19533n == map.size() && c(map.entrySet())) {
                return true;
            }
        }
        return false;
    }

    public final int f(Object obj) {
        int iG = g(obj);
        int i6 = this.f19530k;
        while (true) {
            int i10 = this.f19529j[iG];
            if (i10 == 0) {
                return -1;
            }
            if (i10 > 0) {
                int i11 = i10 - 1;
                if (k.d(this.f19526e[i11], obj)) {
                    return i11;
                }
            }
            i6--;
            if (i6 < 0) {
                return -1;
            }
            iG = iG == 0 ? this.f19529j.length - 1 : iG - 1;
        }
    }

    public final int g(Object obj) {
        return ((obj != null ? obj.hashCode() : 0) * (-1640531527)) >>> this.f19532m;
    }

    @Override // java.util.Map
    public final Object get(Object obj) {
        int iF = f(obj);
        if (iF < 0) {
            return null;
        }
        Object[] objArr = this.f19527h;
        k.j(objArr);
        return objArr[iF];
    }

    public final void h(int i6) {
        boolean z2;
        int i10;
        if (this.f19531l > this.f19533n) {
            Object[] objArr = this.f19527h;
            int i11 = 0;
            int i12 = 0;
            while (true) {
                i10 = this.f19531l;
                if (i11 >= i10) {
                    break;
                }
                if (this.f19528i[i11] >= 0) {
                    Object[] objArr2 = this.f19526e;
                    objArr2[i12] = objArr2[i11];
                    if (objArr != null) {
                        objArr[i12] = objArr[i11];
                    }
                    i12++;
                }
                i11++;
            }
            k9.c.A0(this.f19526e, i12, i10);
            if (objArr != null) {
                k9.c.A0(objArr, i12, this.f19531l);
            }
            this.f19531l = i12;
        }
        int[] iArr = this.f19529j;
        if (i6 != iArr.length) {
            this.f19529j = new int[i6];
            this.f19532m = Integer.numberOfLeadingZeros(i6) + 1;
        } else {
            int length = iArr.length;
            k.m(iArr, "<this>");
            Arrays.fill(iArr, 0, length, 0);
        }
        int i13 = 0;
        while (i13 < this.f19531l) {
            int i14 = i13 + 1;
            int iG = g(this.f19526e[i13]);
            int i15 = this.f19530k;
            while (true) {
                int[] iArr2 = this.f19529j;
                if (iArr2[iG] == 0) {
                    iArr2[iG] = i14;
                    this.f19528i[i13] = iG;
                    z2 = true;
                    break;
                } else {
                    i15--;
                    if (i15 < 0) {
                        z2 = false;
                        break;
                    }
                    iG = iG == 0 ? iArr2.length - 1 : iG - 1;
                }
            }
            if (!z2) {
                throw new IllegalStateException("This cannot happen with fixed magic multiplier and grow-only hash array. Have object hashCodes changed?");
            }
            i13 = i14;
        }
    }

    @Override // java.util.Map
    public final int hashCode() {
        c cVar = new c(this, 0);
        int i6 = 0;
        while (cVar.hasNext()) {
            int i10 = cVar.f19524h;
            f fVar = cVar.f19523e;
            if (i10 >= fVar.f19531l) {
                throw new NoSuchElementException();
            }
            cVar.f19524h = i10 + 1;
            cVar.f19525i = i10;
            Object obj = fVar.f19526e[i10];
            int iHashCode = obj != null ? obj.hashCode() : 0;
            Object[] objArr = fVar.f19527h;
            k.j(objArr);
            Object obj2 = objArr[cVar.f19525i];
            int iHashCode2 = obj2 != null ? obj2.hashCode() : 0;
            cVar.a();
            i6 += iHashCode ^ iHashCode2;
        }
        return i6;
    }

    public final void i(int i6) {
        Object[] objArr = this.f19526e;
        k.m(objArr, "<this>");
        objArr[i6] = null;
        int length = this.f19528i[i6];
        int i10 = this.f19530k * 2;
        int length2 = this.f19529j.length / 2;
        if (i10 > length2) {
            i10 = length2;
        }
        int i11 = i10;
        int i12 = 0;
        int i13 = length;
        do {
            length = length == 0 ? this.f19529j.length - 1 : length - 1;
            i12++;
            if (i12 > this.f19530k) {
                this.f19529j[i13] = 0;
            } else {
                int[] iArr = this.f19529j;
                int i14 = iArr[length];
                if (i14 == 0) {
                    iArr[i13] = 0;
                } else {
                    if (i14 < 0) {
                        iArr[i13] = -1;
                    } else {
                        int i15 = i14 - 1;
                        int iG = g(this.f19526e[i15]) - length;
                        int[] iArr2 = this.f19529j;
                        if ((iG & (iArr2.length - 1)) >= i12) {
                            iArr2[i13] = i14;
                            this.f19528i[i15] = i13;
                        }
                        i11--;
                    }
                    i13 = length;
                    i12 = 0;
                    i11--;
                }
            }
            this.f19528i[i6] = -1;
            this.f19533n--;
        } while (i11 >= 0);
        this.f19529j[i13] = -1;
        this.f19528i[i6] = -1;
        this.f19533n--;
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return this.f19533n == 0;
    }

    @Override // java.util.Map
    public final Set keySet() {
        g gVar = this.f19534o;
        if (gVar != null) {
            return gVar;
        }
        g gVar2 = new g(this, 1);
        this.f19534o = gVar2;
        return gVar2;
    }

    @Override // java.util.Map
    public final Object put(Object obj, Object obj2) {
        b();
        int iA = a(obj);
        Object[] objArrC = this.f19527h;
        if (objArrC == null) {
            objArrC = k9.c.c(this.f19526e.length);
            this.f19527h = objArrC;
        }
        if (iA >= 0) {
            objArrC[iA] = obj2;
            return null;
        }
        int i6 = (-iA) - 1;
        Object obj3 = objArrC[i6];
        objArrC[i6] = obj2;
        return obj3;
    }

    @Override // java.util.Map
    public final void putAll(Map map) {
        k.m(map, "from");
        b();
        Set<Map.Entry> setEntrySet = map.entrySet();
        if (setEntrySet.isEmpty()) {
            return;
        }
        e(setEntrySet.size());
        for (Map.Entry entry : setEntrySet) {
            int iA = a(entry.getKey());
            Object[] objArrC = this.f19527h;
            if (objArrC == null) {
                objArrC = k9.c.c(this.f19526e.length);
                this.f19527h = objArrC;
            }
            if (iA >= 0) {
                objArrC[iA] = entry.getValue();
            } else {
                int i6 = (-iA) - 1;
                if (!k.d(entry.getValue(), objArrC[i6])) {
                    objArrC[i6] = entry.getValue();
                }
            }
        }
    }

    @Override // java.util.Map
    public final Object remove(Object obj) {
        b();
        int iF = f(obj);
        if (iF < 0) {
            iF = -1;
        } else {
            i(iF);
        }
        if (iF < 0) {
            return null;
        }
        Object[] objArr = this.f19527h;
        k.j(objArr);
        Object obj2 = objArr[iF];
        objArr[iF] = null;
        return obj2;
    }

    @Override // java.util.Map
    public final int size() {
        return this.f19533n;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder((this.f19533n * 3) + 2);
        sb2.append("{");
        int i6 = 0;
        c cVar = new c(this, 0);
        while (cVar.hasNext()) {
            if (i6 > 0) {
                sb2.append(", ");
            }
            int i10 = cVar.f19524h;
            f fVar = cVar.f19523e;
            if (i10 >= fVar.f19531l) {
                throw new NoSuchElementException();
            }
            cVar.f19524h = i10 + 1;
            cVar.f19525i = i10;
            Object obj = fVar.f19526e[i10];
            if (k.d(obj, fVar)) {
                sb2.append("(this Map)");
            } else {
                sb2.append(obj);
            }
            sb2.append('=');
            Object[] objArr = fVar.f19527h;
            k.j(objArr);
            Object obj2 = objArr[cVar.f19525i];
            if (k.d(obj2, fVar)) {
                sb2.append("(this Map)");
            } else {
                sb2.append(obj2);
            }
            cVar.a();
            i6++;
        }
        sb2.append("}");
        String string = sb2.toString();
        k.l(string, "sb.toString()");
        return string;
    }

    @Override // java.util.Map
    public final Collection values() {
        h hVar = this.f19535p;
        if (hVar != null) {
            return hVar;
        }
        h hVar2 = new h(this);
        this.f19535p = hVar2;
        return hVar2;
    }
}
