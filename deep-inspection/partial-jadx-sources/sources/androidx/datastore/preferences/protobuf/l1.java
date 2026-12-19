package androidx.datastore.preferences.protobuf;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class l1 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final l1 f1816f = new l1(0, new int[0], new Object[0], false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1817a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int[] f1818b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object[] f1819c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f1820d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1821e;

    public l1(int i6, int[] iArr, Object[] objArr, boolean z2) {
        this.f1817a = i6;
        this.f1818b = iArr;
        this.f1819c = objArr;
        this.f1821e = z2;
    }

    public static l1 b() {
        return new l1(0, new int[8], new Object[8], true);
    }

    public final int a() {
        int iC;
        int i6 = this.f1820d;
        if (i6 != -1) {
            return i6;
        }
        int iA = 0;
        for (int i10 = 0; i10 < this.f1817a; i10++) {
            int i11 = this.f1818b[i10];
            int i12 = i11 >>> 3;
            int i13 = i11 & 7;
            if (i13 == 0) {
                iC = o.C(i12, ((Long) this.f1819c[i10]).longValue());
            } else if (i13 == 1) {
                ((Long) this.f1819c[i10]).longValue();
                iC = o.n(i12);
            } else if (i13 != 2) {
                if (i13 == 3) {
                    iA = ((l1) this.f1819c[i10]).a() + (o.z(i12) * 2) + iA;
                } else {
                    if (i13 != 5) {
                        int i14 = d0.f1745e;
                        throw new IllegalStateException(new c0());
                    }
                    ((Integer) this.f1819c[i10]).intValue();
                    iC = o.m(i12);
                }
            } else {
                iC = o.j(i12, (h) this.f1819c[i10]);
            }
            iA = iC + iA;
        }
        this.f1820d = iA;
        return iA;
    }

    public final void c(int i6, Object obj) {
        if (!this.f1821e) {
            throw new UnsupportedOperationException();
        }
        int i10 = this.f1817a;
        int[] iArr = this.f1818b;
        if (i10 == iArr.length) {
            int i11 = i10 + (i10 < 4 ? 8 : i10 >> 1);
            this.f1818b = Arrays.copyOf(iArr, i11);
            this.f1819c = Arrays.copyOf(this.f1819c, i11);
        }
        int[] iArr2 = this.f1818b;
        int i12 = this.f1817a;
        iArr2[i12] = i6;
        this.f1819c[i12] = obj;
        this.f1817a = i12 + 1;
    }

    public final void d(j4.c cVar) {
        if (this.f1817a == 0) {
            return;
        }
        cVar.getClass();
        for (int i6 = 0; i6 < this.f1817a; i6++) {
            int i10 = this.f1818b[i6];
            Object obj = this.f1819c[i6];
            int i11 = i10 >>> 3;
            int i12 = i10 & 7;
            if (i12 == 0) {
                cVar.v(i11, ((Long) obj).longValue());
            } else if (i12 == 1) {
                cVar.r(i11, ((Long) obj).longValue());
            } else if (i12 == 2) {
                cVar.n(i11, (h) obj);
            } else if (i12 == 3) {
                ((o) cVar.f14778h).U(i11, 3);
                ((l1) obj).d(cVar);
                ((o) cVar.f14778h).U(i11, 4);
            } else {
                if (i12 != 5) {
                    int i13 = d0.f1745e;
                    throw new RuntimeException(new c0());
                }
                cVar.q(i11, ((Integer) obj).intValue());
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0046 A[RETURN] */
    public final boolean equals(Object obj) {
        boolean z2;
        boolean z3;
        if (this == obj) {
            return true;
        }
        if (obj == null || !(obj instanceof l1)) {
            return false;
        }
        l1 l1Var = (l1) obj;
        int i6 = this.f1817a;
        if (i6 == l1Var.f1817a) {
            int[] iArr = this.f1818b;
            int[] iArr2 = l1Var.f1818b;
            int i10 = 0;
            while (true) {
                if (i10 >= i6) {
                    z2 = true;
                    break;
                }
                if (iArr[i10] != iArr2[i10]) {
                    z2 = false;
                    break;
                }
                i10++;
            }
            if (z2) {
                Object[] objArr = this.f1819c;
                Object[] objArr2 = l1Var.f1819c;
                int i11 = this.f1817a;
                for (int i12 = 0; i12 < i11; i12++) {
                    if (!objArr[i12].equals(objArr2[i12])) {
                        z3 = false;
                        if (!z3) {
                            return true;
                        }
                    }
                }
                z3 = true;
                if (!z3) {
                    return true;
                }
            }
        }
        return false;
    }

    public final int hashCode() {
        int i6 = this.f1817a;
        int i10 = (527 + i6) * 31;
        int[] iArr = this.f1818b;
        int iHashCode = 17;
        int i11 = 17;
        for (int i12 = 0; i12 < i6; i12++) {
            i11 = (i11 * 31) + iArr[i12];
        }
        int i13 = (i10 + i11) * 31;
        Object[] objArr = this.f1819c;
        int i14 = this.f1817a;
        for (int i15 = 0; i15 < i14; i15++) {
            iHashCode = (iHashCode * 31) + objArr[i15].hashCode();
        }
        return i13 + iHashCode;
    }
}
