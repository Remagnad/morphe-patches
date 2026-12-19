package om;

import gi.k;
import java.io.Serializable;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.RandomAccess;
import nm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends nm.e implements RandomAccess, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object[] f19514e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f19515h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f19516i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f19517j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b f19518k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final b f19519l;

    public b(Object[] objArr, int i6, int i10, boolean z2, b bVar, b bVar2) {
        this.f19514e = objArr;
        this.f19515h = i6;
        this.f19516i = i10;
        this.f19517j = z2;
        this.f19518k = bVar;
        this.f19519l = bVar2;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean add(Object obj) {
        u();
        t(this.f19515h + this.f19516i, obj);
        return true;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean addAll(Collection collection) {
        k.m(collection, "elements");
        u();
        int size = collection.size();
        s(this.f19515h + this.f19516i, collection, size);
        return size > 0;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final void clear() {
        u();
        x(this.f19515h, this.f19516i);
    }

    @Override // java.util.AbstractList, java.util.Collection, java.util.List
    public final boolean equals(Object obj) {
        boolean z2;
        if (obj == this) {
            return true;
        }
        if (obj instanceof List) {
            List list = (List) obj;
            Object[] objArr = this.f19514e;
            int i6 = this.f19516i;
            if (i6 == list.size()) {
                int i10 = 0;
                while (true) {
                    if (i10 >= i6) {
                        z2 = true;
                        break;
                    }
                    if (!k.d(objArr[this.f19515h + i10], list.get(i10))) {
                        z2 = false;
                        break;
                    }
                    i10++;
                }
            } else {
                z2 = false;
                break;
            }
            if (z2) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i6) {
        int i10 = this.f19516i;
        if (i6 < 0 || i6 >= i10) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", i10));
        }
        return this.f19514e[this.f19515h + i6];
    }

    @Override // java.util.AbstractList, java.util.Collection, java.util.List
    public final int hashCode() {
        Object[] objArr = this.f19514e;
        int i6 = this.f19516i;
        int iHashCode = 1;
        for (int i10 = 0; i10 < i6; i10++) {
            Object obj = objArr[this.f19515h + i10];
            iHashCode = (iHashCode * 31) + (obj != null ? obj.hashCode() : 0);
        }
        return iHashCode;
    }

    @Override // java.util.AbstractList, java.util.List
    public final int indexOf(Object obj) {
        for (int i6 = 0; i6 < this.f19516i; i6++) {
            if (k.d(this.f19514e[this.f19515h + i6], obj)) {
                return i6;
            }
        }
        return -1;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean isEmpty() {
        return this.f19516i == 0;
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
    public final Iterator iterator() {
        return new a(this, 0);
    }

    @Override // java.util.AbstractList, java.util.List
    public final int lastIndexOf(Object obj) {
        for (int i6 = this.f19516i - 1; i6 >= 0; i6--) {
            if (k.d(this.f19514e[this.f19515h + i6], obj)) {
                return i6;
            }
        }
        return -1;
    }

    @Override // java.util.AbstractList, java.util.List
    public final ListIterator listIterator() {
        return new a(this, 0);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean remove(Object obj) {
        u();
        int iIndexOf = indexOf(obj);
        if (iIndexOf >= 0) {
            remove(iIndexOf);
        }
        return iIndexOf >= 0;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean removeAll(Collection collection) {
        k.m(collection, "elements");
        u();
        return y(this.f19515h, this.f19516i, collection, false) > 0;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final boolean retainAll(Collection collection) {
        k.m(collection, "elements");
        u();
        return y(this.f19515h, this.f19516i, collection, true) > 0;
    }

    public final void s(int i6, Collection collection, int i10) {
        b bVar = this.f19518k;
        if (bVar != null) {
            bVar.s(i6, collection, i10);
            this.f19514e = bVar.f19514e;
            this.f19516i += i10;
        } else {
            v(i6, i10);
            Iterator it = collection.iterator();
            for (int i11 = 0; i11 < i10; i11++) {
                this.f19514e[i6 + i11] = it.next();
            }
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object set(int i6, Object obj) {
        u();
        int i10 = this.f19516i;
        if (i6 < 0 || i6 >= i10) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", i10));
        }
        Object[] objArr = this.f19514e;
        int i11 = this.f19515h;
        Object obj2 = objArr[i11 + i6];
        objArr[i11 + i6] = obj;
        return obj2;
    }

    @Override // java.util.AbstractList, java.util.List
    public final List subList(int i6, int i10) {
        oc.a.n(i6, i10, this.f19516i);
        Object[] objArr = this.f19514e;
        int i11 = this.f19515h + i6;
        int i12 = i10 - i6;
        boolean z2 = this.f19517j;
        b bVar = this.f19519l;
        return new b(objArr, i11, i12, z2, this, bVar == null ? this : bVar);
    }

    public final void t(int i6, Object obj) {
        b bVar = this.f19518k;
        if (bVar == null) {
            v(i6, 1);
            this.f19514e[i6] = obj;
        } else {
            bVar.t(i6, obj);
            this.f19514e = bVar.f19514e;
            this.f19516i++;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final Object[] toArray(Object[] objArr) {
        k.m(objArr, "destination");
        int length = objArr.length;
        int i6 = this.f19516i;
        int i10 = this.f19515h;
        if (length < i6) {
            Object[] objArrCopyOfRange = Arrays.copyOfRange(this.f19514e, i10, i6 + i10, objArr.getClass());
            k.l(objArrCopyOfRange, "copyOfRange(array, offse…h, destination.javaClass)");
            return objArrCopyOfRange;
        }
        j.c1(0, i10, i6 + i10, this.f19514e, objArr);
        int length2 = objArr.length;
        int i11 = this.f19516i;
        if (length2 > i11) {
            objArr[i11] = null;
        }
        return objArr;
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        Object[] objArr = this.f19514e;
        int i6 = this.f19516i;
        StringBuilder sb2 = new StringBuilder((i6 * 3) + 2);
        sb2.append("[");
        for (int i10 = 0; i10 < i6; i10++) {
            if (i10 > 0) {
                sb2.append(", ");
            }
            sb2.append(objArr[this.f19515h + i10]);
        }
        sb2.append("]");
        String string = sb2.toString();
        k.l(string, "sb.toString()");
        return string;
    }

    public final void u() {
        b bVar;
        if (this.f19517j || ((bVar = this.f19519l) != null && bVar.f19517j)) {
            throw new UnsupportedOperationException();
        }
    }

    public final void v(int i6, int i10) {
        int i11 = this.f19516i + i10;
        if (this.f19518k != null) {
            throw new IllegalStateException();
        }
        if (i11 < 0) {
            throw new OutOfMemoryError();
        }
        Object[] objArr = this.f19514e;
        if (i11 > objArr.length) {
            int length = objArr.length;
            int i12 = length + (length >> 1);
            if (i12 - i11 < 0) {
                i12 = i11;
            }
            if (i12 - 2147483639 > 0) {
                i12 = i11 > 2147483639 ? Integer.MAX_VALUE : 2147483639;
            }
            Object[] objArrCopyOf = Arrays.copyOf(objArr, i12);
            k.l(objArrCopyOf, "copyOf(this, newSize)");
            this.f19514e = objArrCopyOf;
        }
        Object[] objArr2 = this.f19514e;
        j.c1(i6 + i10, i6, this.f19515h + this.f19516i, objArr2, objArr2);
        this.f19516i += i10;
    }

    public final Object w(int i6) {
        b bVar = this.f19518k;
        if (bVar != null) {
            Object objW = bVar.w(i6);
            this.f19516i--;
            return objW;
        }
        Object[] objArr = this.f19514e;
        Object obj = objArr[i6];
        int i10 = this.f19516i;
        int i11 = this.f19515h;
        j.c1(i6, i6 + 1, i10 + i11, objArr, objArr);
        Object[] objArr2 = this.f19514e;
        int i12 = (i11 + this.f19516i) - 1;
        k.m(objArr2, "<this>");
        objArr2[i12] = null;
        this.f19516i--;
        return obj;
    }

    public final void x(int i6, int i10) {
        b bVar = this.f19518k;
        if (bVar != null) {
            bVar.x(i6, i10);
        } else {
            Object[] objArr = this.f19514e;
            j.c1(i6, i6 + i10, this.f19516i, objArr, objArr);
            Object[] objArr2 = this.f19514e;
            int i11 = this.f19516i;
            k9.c.A0(objArr2, i11 - i10, i11);
        }
        this.f19516i -= i10;
    }

    public final int y(int i6, int i10, Collection collection, boolean z2) {
        b bVar = this.f19518k;
        if (bVar != null) {
            int iY = bVar.y(i6, i10, collection, z2);
            this.f19516i -= iY;
            return iY;
        }
        int i11 = 0;
        int i12 = 0;
        while (i11 < i10) {
            int i13 = i6 + i11;
            if (collection.contains(this.f19514e[i13]) == z2) {
                Object[] objArr = this.f19514e;
                i11++;
                objArr[i12 + i6] = objArr[i13];
                i12++;
            } else {
                i11++;
            }
        }
        int i14 = i10 - i12;
        Object[] objArr2 = this.f19514e;
        j.c1(i6 + i12, i10 + i6, this.f19516i, objArr2, objArr2);
        Object[] objArr3 = this.f19514e;
        int i15 = this.f19516i;
        k9.c.A0(objArr3, i15 - i14, i15);
        this.f19516i -= i14;
        return i14;
    }

    @Override // java.util.AbstractList, java.util.List
    public final ListIterator listIterator(int i6) {
        int i10 = this.f19516i;
        if (i6 < 0 || i6 > i10) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", i10));
        }
        return new a(this, i6);
    }

    @Override // java.util.AbstractList, java.util.List
    public final void add(int i6, Object obj) {
        u();
        int i10 = this.f19516i;
        if (i6 >= 0 && i6 <= i10) {
            t(this.f19515h + i6, obj);
            return;
        }
        throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", i10));
    }

    @Override // java.util.AbstractList, java.util.List
    public final boolean addAll(int i6, Collection collection) {
        k.m(collection, "elements");
        u();
        int i10 = this.f19516i;
        if (i6 >= 0 && i6 <= i10) {
            int size = collection.size();
            s(this.f19515h + i6, collection, size);
            return size > 0;
        }
        throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", i10));
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final Object[] toArray() {
        Object[] objArr = this.f19514e;
        int i6 = this.f19516i;
        int i10 = this.f19515h;
        return j.e1(objArr, i10, i6 + i10);
    }

    public b() {
        this(10);
    }

    public b(int i6) {
        this(k9.c.c(i6), 0, 0, false, null, null);
    }
}
