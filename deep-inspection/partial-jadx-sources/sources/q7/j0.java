package q7;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends q {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final j0 f20739o = new j0(0, 0, 0, new Object[0], null);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient Object[] f20740j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final transient Object[] f20741k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final transient int f20742l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final transient int f20743m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final transient int f20744n;

    public j0(int i6, int i10, int i11, Object[] objArr, Object[] objArr2) {
        this.f20740j = objArr;
        this.f20741k = objArr2;
        this.f20742l = i10;
        this.f20743m = i6;
        this.f20744n = i11;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        Object[] objArr;
        if (obj == null || (objArr = this.f20741k) == null) {
            return false;
        }
        int iR0 = k9.c.R0(obj.hashCode());
        while (true) {
            int i6 = iR0 & this.f20742l;
            Object obj2 = objArr[i6];
            if (obj2 == null) {
                return false;
            }
            if (obj2.equals(obj)) {
                return true;
            }
            iR0 = i6 + 1;
        }
    }

    @Override // q7.q, java.util.Collection, java.util.Set
    public final int hashCode() {
        return this.f20743m;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        o oVarZ = this.f20767h;
        if (oVarZ == null) {
            oVarZ = z();
            this.f20767h = oVarZ;
        }
        return oVarZ.listIterator(0);
    }

    @Override // q7.l
    public final int s(Object[] objArr) {
        Object[] objArr2 = this.f20740j;
        int i6 = this.f20744n;
        System.arraycopy(objArr2, 0, objArr, 0, i6);
        return 0 + i6;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.f20744n;
    }

    @Override // q7.l
    public final Object[] t() {
        return this.f20740j;
    }

    @Override // q7.l
    public final int u() {
        return this.f20744n;
    }

    @Override // q7.l
    public final int v() {
        return 0;
    }

    public final o z() {
        m mVar = o.f20761h;
        int i6 = this.f20744n;
        return i6 == 0 ? d0.f20711k : new d0(i6, this.f20740j);
    }
}
