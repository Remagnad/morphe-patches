package androidx.collection;

import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import java.lang.reflect.Array;
import java.util.Collection;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Collection, Set {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f1400k = new int[0];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Object[] f1401l = new Object[0];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static Object[] f1402m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static int f1403n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static Object[] f1404o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static int f1405p;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int[] f1406e = f1400k;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object[] f1407h = f1401l;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1408i = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public a f1409j;

    public static void t(int[] iArr, Object[] objArr, int i6) {
        if (iArr.length == 8) {
            synchronized (c.class) {
                if (f1405p < 10) {
                    objArr[0] = f1404o;
                    objArr[1] = iArr;
                    for (int i10 = i6 - 1; i10 >= 2; i10--) {
                        objArr[i10] = null;
                    }
                    f1404o = objArr;
                    f1405p++;
                }
            }
            return;
        }
        if (iArr.length == 4) {
            synchronized (c.class) {
                if (f1403n < 10) {
                    objArr[0] = f1402m;
                    objArr[1] = iArr;
                    for (int i11 = i6 - 1; i11 >= 2; i11--) {
                        objArr[i11] = null;
                    }
                    f1402m = objArr;
                    f1403n++;
                }
            }
        }
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean add(Object obj) {
        int i6;
        int iU;
        if (obj == null) {
            iU = v();
            i6 = 0;
        } else {
            int iHashCode = obj.hashCode();
            i6 = iHashCode;
            iU = u(obj, iHashCode);
        }
        if (iU >= 0) {
            return false;
        }
        int i10 = ~iU;
        int i11 = this.f1408i;
        int[] iArr = this.f1406e;
        if (i11 >= iArr.length) {
            int i12 = 8;
            if (i11 >= 8) {
                i12 = (i11 >> 1) + i11;
            } else if (i11 < 4) {
                i12 = 4;
            }
            Object[] objArr = this.f1407h;
            s(i12);
            int[] iArr2 = this.f1406e;
            if (iArr2.length > 0) {
                System.arraycopy(iArr, 0, iArr2, 0, iArr.length);
                System.arraycopy(objArr, 0, this.f1407h, 0, objArr.length);
            }
            t(iArr, objArr, this.f1408i);
        }
        int i13 = this.f1408i;
        if (i10 < i13) {
            int[] iArr3 = this.f1406e;
            int i14 = i10 + 1;
            System.arraycopy(iArr3, i10, iArr3, i14, i13 - i10);
            Object[] objArr2 = this.f1407h;
            System.arraycopy(objArr2, i10, objArr2, i14, this.f1408i - i10);
        }
        this.f1406e[i10] = i6;
        this.f1407h[i10] = obj;
        this.f1408i++;
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean addAll(Collection collection) {
        int size = collection.size() + this.f1408i;
        int[] iArr = this.f1406e;
        boolean zAdd = false;
        if (iArr.length < size) {
            Object[] objArr = this.f1407h;
            s(size);
            int i6 = this.f1408i;
            if (i6 > 0) {
                System.arraycopy(iArr, 0, this.f1406e, 0, i6);
                System.arraycopy(objArr, 0, this.f1407h, 0, this.f1408i);
            }
            t(iArr, objArr, this.f1408i);
        }
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            zAdd |= add(it.next());
        }
        return zAdd;
    }

    @Override // java.util.Collection, java.util.Set
    public final void clear() {
        int i6 = this.f1408i;
        if (i6 != 0) {
            t(this.f1406e, this.f1407h, i6);
            this.f1406e = f1400k;
            this.f1407h = f1401l;
            this.f1408i = 0;
        }
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        return indexOf(obj) >= 0;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean containsAll(Collection collection) {
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            if (!contains(it.next())) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof Set) {
            Set set = (Set) obj;
            if (this.f1408i != set.size()) {
                return false;
            }
            for (int i6 = 0; i6 < this.f1408i; i6++) {
                try {
                    if (!set.contains(this.f1407h[i6])) {
                        return false;
                    }
                } catch (ClassCastException | NullPointerException unused) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // java.util.Collection, java.util.Set
    public final int hashCode() {
        int[] iArr = this.f1406e;
        int i6 = this.f1408i;
        int i10 = 0;
        for (int i11 = 0; i11 < i6; i11++) {
            i10 += iArr[i11];
        }
        return i10;
    }

    public final int indexOf(Object obj) {
        return obj == null ? v() : u(obj, obj.hashCode());
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean isEmpty() {
        return this.f1408i <= 0;
    }

    @Override // java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        int i6 = 1;
        if (this.f1409j == null) {
            this.f1409j = new a(1, this);
        }
        a aVar = this.f1409j;
        if (aVar.f1433b == null) {
            aVar.f1433b = new g(aVar, i6);
        }
        return aVar.f1433b.iterator();
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean remove(Object obj) {
        int iIndexOf = indexOf(obj);
        if (iIndexOf < 0) {
            return false;
        }
        w(iIndexOf);
        return true;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean removeAll(Collection collection) {
        Iterator it = collection.iterator();
        boolean zRemove = false;
        while (it.hasNext()) {
            zRemove |= remove(it.next());
        }
        return zRemove;
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean retainAll(Collection collection) {
        boolean z2 = false;
        for (int i6 = this.f1408i - 1; i6 >= 0; i6--) {
            if (!collection.contains(this.f1407h[i6])) {
                w(i6);
                z2 = true;
            }
        }
        return z2;
    }

    public final void s(int i6) {
        if (i6 == 8) {
            synchronized (c.class) {
                Object[] objArr = f1404o;
                if (objArr != null) {
                    this.f1407h = objArr;
                    f1404o = (Object[]) objArr[0];
                    this.f1406e = (int[]) objArr[1];
                    objArr[1] = null;
                    objArr[0] = null;
                    f1405p--;
                    return;
                }
            }
        } else if (i6 == 4) {
            synchronized (c.class) {
                Object[] objArr2 = f1402m;
                if (objArr2 != null) {
                    this.f1407h = objArr2;
                    f1402m = (Object[]) objArr2[0];
                    this.f1406e = (int[]) objArr2[1];
                    objArr2[1] = null;
                    objArr2[0] = null;
                    f1403n--;
                    return;
                }
            }
        }
        this.f1406e = new int[i6];
        this.f1407h = new Object[i6];
    }

    @Override // java.util.Collection, java.util.Set
    public final int size() {
        return this.f1408i;
    }

    @Override // java.util.Collection, java.util.Set
    public final Object[] toArray() {
        int i6 = this.f1408i;
        Object[] objArr = new Object[i6];
        System.arraycopy(this.f1407h, 0, objArr, 0, i6);
        return objArr;
    }

    public final String toString() {
        if (isEmpty()) {
            return CursorExtendFunctionsKt.UNKNOWN_JSON_STRING;
        }
        StringBuilder sb2 = new StringBuilder(this.f1408i * 14);
        sb2.append('{');
        for (int i6 = 0; i6 < this.f1408i; i6++) {
            if (i6 > 0) {
                sb2.append(", ");
            }
            Object obj = this.f1407h[i6];
            if (obj != this) {
                sb2.append(obj);
            } else {
                sb2.append("(this Set)");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }

    public final int u(Object obj, int i6) {
        int i10 = this.f1408i;
        if (i10 == 0) {
            return -1;
        }
        int iF = k9.c.f(i10, i6, this.f1406e);
        if (iF < 0 || obj.equals(this.f1407h[iF])) {
            return iF;
        }
        int i11 = iF + 1;
        while (i11 < i10 && this.f1406e[i11] == i6) {
            if (obj.equals(this.f1407h[i11])) {
                return i11;
            }
            i11++;
        }
        for (int i12 = iF - 1; i12 >= 0 && this.f1406e[i12] == i6; i12--) {
            if (obj.equals(this.f1407h[i12])) {
                return i12;
            }
        }
        return ~i11;
    }

    public final int v() {
        int i6 = this.f1408i;
        if (i6 == 0) {
            return -1;
        }
        int iF = k9.c.f(i6, 0, this.f1406e);
        if (iF < 0 || this.f1407h[iF] == null) {
            return iF;
        }
        int i10 = iF + 1;
        while (i10 < i6 && this.f1406e[i10] == 0) {
            if (this.f1407h[i10] == null) {
                return i10;
            }
            i10++;
        }
        for (int i11 = iF - 1; i11 >= 0 && this.f1406e[i11] == 0; i11--) {
            if (this.f1407h[i11] == null) {
                return i11;
            }
        }
        return ~i10;
    }

    public final void w(int i6) {
        Object[] objArr = this.f1407h;
        Object obj = objArr[i6];
        int i10 = this.f1408i;
        if (i10 <= 1) {
            t(this.f1406e, objArr, i10);
            this.f1406e = f1400k;
            this.f1407h = f1401l;
            this.f1408i = 0;
            return;
        }
        int[] iArr = this.f1406e;
        if (iArr.length <= 8 || i10 >= iArr.length / 3) {
            int i11 = i10 - 1;
            this.f1408i = i11;
            if (i6 < i11) {
                int i12 = i6 + 1;
                System.arraycopy(iArr, i12, iArr, i6, i11 - i6);
                Object[] objArr2 = this.f1407h;
                System.arraycopy(objArr2, i12, objArr2, i6, this.f1408i - i6);
            }
            this.f1407h[this.f1408i] = null;
            return;
        }
        s(i10 > 8 ? i10 + (i10 >> 1) : 8);
        this.f1408i--;
        if (i6 > 0) {
            System.arraycopy(iArr, 0, this.f1406e, 0, i6);
            System.arraycopy(objArr, 0, this.f1407h, 0, i6);
        }
        int i13 = this.f1408i;
        if (i6 < i13) {
            int i14 = i6 + 1;
            System.arraycopy(iArr, i14, this.f1406e, i6, i13 - i6);
            System.arraycopy(objArr, i14, this.f1407h, i6, this.f1408i - i6);
        }
    }

    @Override // java.util.Collection, java.util.Set
    public final Object[] toArray(Object[] objArr) {
        if (objArr.length < this.f1408i) {
            objArr = (Object[]) Array.newInstance(objArr.getClass().getComponentType(), this.f1408i);
        }
        System.arraycopy(this.f1407h, 0, objArr, 0, this.f1408i);
        int length = objArr.length;
        int i6 = this.f1408i;
        if (length > i6) {
            objArr[i6] = null;
        }
        return objArr;
    }
}
