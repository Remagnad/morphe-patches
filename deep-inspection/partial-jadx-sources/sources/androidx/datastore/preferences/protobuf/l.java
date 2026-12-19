package androidx.datastore.preferences.protobuf;

import java.nio.charset.Charset;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class l implements c1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f1811a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1812b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1813c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f1814d = 0;

    public l(k kVar) {
        Charset charset = b0.f1730a;
        this.f1811a = kVar;
        kVar.f1810d = this;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void A(List list) throws c0 {
        R(list, true);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final h B() throws c0 {
        T(2);
        return this.f1811a.g();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void C(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 2) {
            int iV = kVar.v();
            if ((iV & 3) != 0) {
                throw d0.e();
            }
            int iB = kVar.b() + iV;
            do {
                list.add(Float.valueOf(kVar.l()));
            } while (kVar.b() < iB);
            return;
        }
        if (i6 != 5) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        do {
            list.add(Float.valueOf(kVar.l()));
            if (kVar.c()) {
                return;
            } else {
                iU = kVar.u();
            }
        } while (iU == this.f1812b);
        this.f1814d = iU;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int D() throws c0 {
        T(0);
        return this.f1811a.m();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void E(List list, d1 d1Var, q qVar) throws c0 {
        int iU;
        int i6 = this.f1812b;
        if ((i6 & 7) != 3) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        do {
            list.add(P(d1Var, qVar));
            k kVar = this.f1811a;
            if (kVar.c() || this.f1814d != 0) {
                return;
            } else {
                iU = kVar.u();
            }
        } while (iU == i6);
        this.f1814d = iU;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final float F() throws c0 {
        T(5);
        return this.f1811a.l();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int G() throws c0 {
        T(5);
        return this.f1811a.o();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void H(List list) throws c0 {
        int iU;
        if ((this.f1812b & 7) != 2) {
            throw d0.b();
        }
        do {
            list.add(B());
            k kVar = this.f1811a;
            if (kVar.c()) {
                return;
            } else {
                iU = kVar.u();
            }
        } while (iU == this.f1812b);
        this.f1814d = iU;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void I(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 1) {
            do {
                list.add(Double.valueOf(kVar.h()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        int iV = kVar.v();
        if ((iV & 7) != 0) {
            throw d0.e();
        }
        int iB = kVar.b() + iV;
        do {
            list.add(Double.valueOf(kVar.h()));
        } while (kVar.b() < iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void J(List list, d1 d1Var, q qVar) throws c0 {
        int iU;
        int i6 = this.f1812b;
        if ((i6 & 7) != 2) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        do {
            list.add(Q(d1Var, qVar));
            k kVar = this.f1811a;
            if (kVar.c() || this.f1814d != 0) {
                return;
            } else {
                iU = kVar.u();
            }
        } while (iU == i6);
        this.f1814d = iU;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final long K() throws c0 {
        T(0);
        return this.f1811a.n();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final String L() throws c0 {
        T(2);
        return this.f1811a.t();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void M(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 1) {
            do {
                list.add(Long.valueOf(kVar.k()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        int iV = kVar.v();
        if ((iV & 7) != 0) {
            throw d0.e();
        }
        int iB = kVar.b() + iV;
        do {
            list.add(Long.valueOf(kVar.k()));
        } while (kVar.b() < iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final Object N(d1 d1Var, q qVar) throws c0 {
        T(3);
        return P(d1Var, qVar);
    }

    public final Object O(c2 c2Var, Class cls, q qVar) throws c0 {
        switch (c2Var.ordinal()) {
            case 0:
                return Double.valueOf(m());
            case 1:
                return Float.valueOf(F());
            case 2:
                return Long.valueOf(K());
            case 3:
                return Long.valueOf(c());
            case 4:
                return Integer.valueOf(D());
            case 5:
                return Long.valueOf(d());
            case 6:
                return Integer.valueOf(h());
            case 7:
                return Boolean.valueOf(i());
            case 8:
                return L();
            case 9:
            default:
                throw new RuntimeException("unsupported field type.");
            case 10:
                T(2);
                return Q(z0.f1901c.a(cls), qVar);
            case 11:
                return B();
            case 12:
                return Integer.valueOf(l());
            case 13:
                return Integer.valueOf(s());
            case 14:
                return Integer.valueOf(G());
            case 15:
                return Long.valueOf(j());
            case 16:
                return Integer.valueOf(u());
            case 17:
                return Long.valueOf(v());
        }
    }

    public final Object P(d1 d1Var, q qVar) {
        int i6 = this.f1813c;
        this.f1813c = ((this.f1812b >>> 3) << 3) | 4;
        try {
            Object objH = d1Var.h();
            d1Var.a(objH, this, qVar);
            d1Var.d(objH);
            if (this.f1812b != this.f1813c) {
                throw d0.e();
            }
            this.f1813c = i6;
            return objH;
        } catch (Throwable th2) {
            this.f1813c = i6;
            throw th2;
        }
    }

    public final Object Q(d1 d1Var, q qVar) throws d0 {
        k kVar = this.f1811a;
        int iV = kVar.v();
        if (kVar.f1807a >= kVar.f1808b) {
            throw new d0("Protocol message had too many levels of nesting.  May be malicious.  Use CodedInputStream.setRecursionLimit() to increase the depth limit.");
        }
        int iE = kVar.e(iV);
        Object objH = d1Var.h();
        kVar.f1807a++;
        d1Var.a(objH, this, qVar);
        d1Var.d(objH);
        kVar.a(0);
        kVar.f1807a--;
        kVar.d(iE);
        return objH;
    }

    public final void R(List list, boolean z2) throws c0 {
        int iU;
        int iU2;
        if ((this.f1812b & 7) != 2) {
            throw d0.b();
        }
        boolean z3 = list instanceof g0;
        k kVar = this.f1811a;
        if (!z3 || z2) {
            do {
                list.add(z2 ? L() : x());
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        g0 g0Var = (g0) list;
        do {
            g0Var.h(B());
            if (kVar.c()) {
                return;
            } else {
                iU2 = kVar.u();
            }
        } while (iU2 == this.f1812b);
        this.f1814d = iU2;
    }

    public final void S(int i6) throws d0 {
        if (this.f1811a.b() != i6) {
            throw d0.f();
        }
    }

    public final void T(int i6) throws c0 {
        if ((this.f1812b & 7) != i6) {
            throw d0.b();
        }
    }

    public final boolean U() {
        int i6;
        k kVar = this.f1811a;
        if (kVar.c() || (i6 = this.f1812b) == this.f1813c) {
            return false;
        }
        return kVar.x(i6);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final Object a(d1 d1Var, q qVar) throws c0 {
        T(2);
        return Q(d1Var, qVar);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void b(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Integer.valueOf(kVar.q()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Integer.valueOf(kVar.q()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final long c() throws c0 {
        T(0);
        return this.f1811a.w();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final long d() throws c0 {
        T(1);
        return this.f1811a.k();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void e(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 2) {
            int iV = kVar.v();
            if ((iV & 3) != 0) {
                throw d0.e();
            }
            int iB = kVar.b() + iV;
            do {
                list.add(Integer.valueOf(kVar.o()));
            } while (kVar.b() < iB);
            return;
        }
        if (i6 != 5) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        do {
            list.add(Integer.valueOf(kVar.o()));
            if (kVar.c()) {
                return;
            } else {
                iU = kVar.u();
            }
        } while (iU == this.f1812b);
        this.f1814d = iU;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void f(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Long.valueOf(kVar.r()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Long.valueOf(kVar.r()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void g(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Integer.valueOf(kVar.v()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Integer.valueOf(kVar.v()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int getTag() {
        return this.f1812b;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int h() throws c0 {
        T(5);
        return this.f1811a.j();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final boolean i() throws c0 {
        T(0);
        return this.f1811a.f();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final long j() throws c0 {
        T(1);
        return this.f1811a.p();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void k(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Long.valueOf(kVar.w()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Long.valueOf(kVar.w()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int l() throws c0 {
        T(0);
        return this.f1811a.v();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final double m() throws c0 {
        T(1);
        return this.f1811a.h();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void n(o0 o0Var, w8.h0 h0Var, q qVar) throws c0 {
        T(2);
        k kVar = this.f1811a;
        int iE = kVar.e(kVar.v());
        Object objO = h0Var.f24861b;
        Object objO2 = h0Var.f24863d;
        while (true) {
            try {
                int iY = y();
                if (iY == Integer.MAX_VALUE || kVar.c()) {
                    break;
                }
                if (iY == 1) {
                    objO = O((c2) h0Var.f24860a, null, null);
                } else if (iY != 2) {
                    try {
                        if (!U()) {
                            throw new d0("Unable to parse map entry.");
                        }
                    } catch (c0 unused) {
                        if (!U()) {
                            throw new d0("Unable to parse map entry.");
                        }
                    }
                } else {
                    objO2 = O((c2) h0Var.f24862c, h0Var.f24863d.getClass(), qVar);
                }
            } catch (Throwable th2) {
                kVar.d(iE);
                throw th2;
            }
        }
        o0Var.put(objO, objO2);
        kVar.d(iE);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void o(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Long.valueOf(kVar.n()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Long.valueOf(kVar.n()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void p(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 1) {
            do {
                list.add(Long.valueOf(kVar.p()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        int iV = kVar.v();
        if ((iV & 7) != 0) {
            throw d0.e();
        }
        int iB = kVar.b() + iV;
        do {
            list.add(Long.valueOf(kVar.p()));
        } while (kVar.b() < iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void q(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Integer.valueOf(kVar.m()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Integer.valueOf(kVar.m()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void r(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Integer.valueOf(kVar.i()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Integer.valueOf(kVar.i()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int s() throws c0 {
        T(0);
        return this.f1811a.i();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void t(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 2) {
            int iV = kVar.v();
            if ((iV & 3) != 0) {
                throw d0.e();
            }
            int iB = kVar.b() + iV;
            do {
                list.add(Integer.valueOf(kVar.j()));
            } while (kVar.b() < iB);
            return;
        }
        if (i6 != 5) {
            int i10 = d0.f1745e;
            throw new c0();
        }
        do {
            list.add(Integer.valueOf(kVar.j()));
            if (kVar.c()) {
                return;
            } else {
                iU = kVar.u();
            }
        } while (iU == this.f1812b);
        this.f1814d = iU;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int u() throws c0 {
        T(0);
        return this.f1811a.q();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final long v() throws c0 {
        T(0);
        return this.f1811a.r();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void w(List list) throws d0 {
        int iU;
        int i6 = this.f1812b & 7;
        k kVar = this.f1811a;
        if (i6 == 0) {
            do {
                list.add(Boolean.valueOf(kVar.f()));
                if (kVar.c()) {
                    return;
                } else {
                    iU = kVar.u();
                }
            } while (iU == this.f1812b);
            this.f1814d = iU;
            return;
        }
        if (i6 != 2) {
            throw d0.b();
        }
        int iB = kVar.b() + kVar.v();
        do {
            list.add(Boolean.valueOf(kVar.f()));
        } while (kVar.b() < iB);
        S(iB);
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final String x() throws c0 {
        T(2);
        return this.f1811a.s();
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final int y() {
        int i6 = this.f1814d;
        if (i6 != 0) {
            this.f1812b = i6;
            this.f1814d = 0;
        } else {
            this.f1812b = this.f1811a.u();
        }
        int i10 = this.f1812b;
        if (i10 == 0 || i10 == this.f1813c) {
            return Integer.MAX_VALUE;
        }
        return i10 >>> 3;
    }

    @Override // androidx.datastore.preferences.protobuf.c1
    public final void z(List list) throws c0 {
        R(list, false);
    }
}
