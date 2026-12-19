package g0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class g extends e {

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public float f11413p0 = -1.0f;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f11414q0 = -1;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public int f11415r0 = -1;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public d f11416s0 = this.I;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f11417t0 = 0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public boolean f11418u0;

    public g() {
        this.Q.clear();
        this.Q.add(this.f11416s0);
        int length = this.P.length;
        for (int i6 = 0; i6 < length; i6++) {
            this.P[i6] = this.f11416s0;
        }
    }

    @Override // g0.e
    public final void M(e0.d dVar, boolean z2) {
        if (this.S == null) {
            return;
        }
        d dVar2 = this.f11416s0;
        dVar.getClass();
        int iN = e0.d.n(dVar2);
        if (this.f11417t0 == 1) {
            this.X = iN;
            this.Y = 0;
            H(this.S.i());
            K(0);
            return;
        }
        this.X = 0;
        this.Y = iN;
        K(this.S.o());
        H(0);
    }

    public final void N(int i6) {
        this.f11416s0.i(i6);
        this.f11418u0 = true;
    }

    public final void O(int i6) {
        if (this.f11417t0 == i6) {
            return;
        }
        this.f11417t0 = i6;
        ArrayList arrayList = this.Q;
        arrayList.clear();
        if (this.f11417t0 == 1) {
            this.f11416s0 = this.H;
        } else {
            this.f11416s0 = this.I;
        }
        arrayList.add(this.f11416s0);
        d[] dVarArr = this.P;
        int length = dVarArr.length;
        for (int i10 = 0; i10 < length; i10++) {
            dVarArr[i10] = this.f11416s0;
        }
    }

    @Override // g0.e
    public final void b(e0.d dVar, boolean z2) {
        f fVar = (f) this.S;
        if (fVar == null) {
            return;
        }
        Object objG = fVar.g(c.LEFT);
        Object objG2 = fVar.g(c.RIGHT);
        e eVar = this.S;
        boolean z3 = eVar != null && eVar.f11392o0[0] == 2;
        if (this.f11417t0 == 0) {
            objG = fVar.g(c.TOP);
            objG2 = fVar.g(c.BOTTOM);
            e eVar2 = this.S;
            z3 = eVar2 != null && eVar2.f11392o0[1] == 2;
        }
        if (this.f11418u0) {
            d dVar2 = this.f11416s0;
            if (dVar2.f11357c) {
                e0.i iVarK = dVar.k(dVar2);
                dVar.d(iVarK, this.f11416s0.c());
                if (this.f11414q0 != -1) {
                    if (z3) {
                        dVar.f(dVar.k(objG2), iVarK, 0, 5);
                    }
                } else if (this.f11415r0 != -1 && z3) {
                    e0.i iVarK2 = dVar.k(objG2);
                    dVar.f(iVarK, dVar.k(objG), 0, 5);
                    dVar.f(iVarK2, iVarK, 0, 5);
                }
                this.f11418u0 = false;
                return;
            }
        }
        if (this.f11414q0 != -1) {
            e0.i iVarK3 = dVar.k(this.f11416s0);
            dVar.e(iVarK3, dVar.k(objG), this.f11414q0, 8);
            if (z3) {
                dVar.f(dVar.k(objG2), iVarK3, 0, 5);
                return;
            }
            return;
        }
        if (this.f11415r0 != -1) {
            e0.i iVarK4 = dVar.k(this.f11416s0);
            e0.i iVarK5 = dVar.k(objG2);
            dVar.e(iVarK4, iVarK5, -this.f11415r0, 8);
            if (z3) {
                dVar.f(iVarK4, dVar.k(objG), 0, 5);
                dVar.f(iVarK5, iVarK4, 0, 5);
                return;
            }
            return;
        }
        if (this.f11413p0 != -1.0f) {
            e0.i iVarK6 = dVar.k(this.f11416s0);
            e0.i iVarK7 = dVar.k(objG2);
            float f10 = this.f11413p0;
            e0.c cVarL = dVar.l();
            cVarL.f9141d.c(iVarK6, -1.0f);
            cVarL.f9141d.c(iVarK7, f10);
            dVar.c(cVarL);
        }
    }

    @Override // g0.e
    public final boolean c() {
        return true;
    }

    @Override // g0.e
    public final d g(c cVar) {
        int iOrdinal = cVar.ordinal();
        if (iOrdinal != 1) {
            if (iOrdinal != 2) {
                if (iOrdinal != 3) {
                    if (iOrdinal != 4) {
                        return null;
                    }
                }
            }
            if (this.f11417t0 == 0) {
                return this.f11416s0;
            }
            return null;
        }
        if (this.f11417t0 == 1) {
            return this.f11416s0;
        }
        return null;
    }

    @Override // g0.e
    public final boolean y() {
        return this.f11418u0;
    }

    @Override // g0.e
    public final boolean z() {
        return this.f11418u0;
    }
}
