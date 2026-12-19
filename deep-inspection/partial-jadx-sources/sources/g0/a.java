package g0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends i {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public int f11325r0 = 0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public boolean f11326s0 = true;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f11327t0 = 0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public boolean f11328u0 = false;

    public final boolean O() {
        int i6;
        int i10;
        int i11;
        boolean z2 = true;
        int i12 = 0;
        while (true) {
            i6 = this.f11420q0;
            if (i12 >= i6) {
                break;
            }
            e eVar = this.f11419p0[i12];
            if ((this.f11326s0 || eVar.c()) && ((((i10 = this.f11325r0) == 0 || i10 == 1) && !eVar.y()) || (((i11 = this.f11325r0) == 2 || i11 == 3) && !eVar.z()))) {
                z2 = false;
            }
            i12++;
        }
        if (!z2 || i6 <= 0) {
            return false;
        }
        int iMax = 0;
        boolean z3 = false;
        for (int i13 = 0; i13 < this.f11420q0; i13++) {
            e eVar2 = this.f11419p0[i13];
            if (this.f11326s0 || eVar2.c()) {
                c cVar = c.BOTTOM;
                c cVar2 = c.TOP;
                c cVar3 = c.RIGHT;
                c cVar4 = c.LEFT;
                if (!z3) {
                    int i14 = this.f11325r0;
                    if (i14 == 0) {
                        iMax = eVar2.g(cVar4).c();
                    } else if (i14 == 1) {
                        iMax = eVar2.g(cVar3).c();
                    } else if (i14 == 2) {
                        iMax = eVar2.g(cVar2).c();
                    } else if (i14 == 3) {
                        iMax = eVar2.g(cVar).c();
                    }
                    z3 = true;
                }
                int i15 = this.f11325r0;
                if (i15 == 0) {
                    iMax = Math.min(iMax, eVar2.g(cVar4).c());
                } else if (i15 == 1) {
                    iMax = Math.max(iMax, eVar2.g(cVar3).c());
                } else if (i15 == 2) {
                    iMax = Math.min(iMax, eVar2.g(cVar2).c());
                } else if (i15 == 3) {
                    iMax = Math.max(iMax, eVar2.g(cVar).c());
                }
            }
        }
        int i16 = iMax + this.f11327t0;
        int i17 = this.f11325r0;
        if (i17 == 0 || i17 == 1) {
            F(i16, i16);
        } else {
            G(i16, i16);
        }
        this.f11328u0 = true;
        return true;
    }

    public final int P() {
        int i6 = this.f11325r0;
        if (i6 == 0 || i6 == 1) {
            return 0;
        }
        return (i6 == 2 || i6 == 3) ? 1 : -1;
    }

    @Override // g0.e
    public final void b(e0.d dVar, boolean z2) {
        boolean z3;
        int i6;
        int i10;
        d[] dVarArr = this.P;
        d dVar2 = this.H;
        dVarArr[0] = dVar2;
        int i11 = 2;
        d dVar3 = this.I;
        dVarArr[2] = dVar3;
        d dVar4 = this.J;
        dVarArr[1] = dVar4;
        d dVar5 = this.K;
        dVarArr[3] = dVar5;
        for (d dVar6 : dVarArr) {
            dVar6.f11363i = dVar.k(dVar6);
        }
        int i12 = this.f11325r0;
        if (i12 < 0 || i12 >= 4) {
            return;
        }
        d dVar7 = dVarArr[i12];
        if (!this.f11328u0) {
            O();
        }
        if (this.f11328u0) {
            this.f11328u0 = false;
            int i13 = this.f11325r0;
            if (i13 == 0 || i13 == 1) {
                dVar.d(dVar2.f11363i, this.X);
                dVar.d(dVar4.f11363i, this.X);
                return;
            } else {
                if (i13 == 2 || i13 == 3) {
                    dVar.d(dVar3.f11363i, this.Y);
                    dVar.d(dVar5.f11363i, this.Y);
                    return;
                }
                return;
            }
        }
        int i14 = 0;
        while (true) {
            if (i14 >= this.f11420q0) {
                z3 = false;
                break;
            }
            e eVar = this.f11419p0[i14];
            if ((this.f11326s0 || eVar.c()) && ((((i10 = this.f11325r0) == 0 || i10 == 1) && eVar.f11392o0[0] == 3 && eVar.H.f11360f != null && eVar.J.f11360f != null) || ((i10 == 2 || i10 == 3) && eVar.f11392o0[1] == 3 && eVar.I.f11360f != null && eVar.K.f11360f != null))) {
                z3 = true;
                break;
            }
            i14++;
        }
        boolean z9 = dVar2.e() || dVar4.e();
        boolean z10 = dVar3.e() || dVar5.e();
        int i15 = !(!z3 && (((i6 = this.f11325r0) == 0 && z9) || ((i6 == 2 && z10) || ((i6 == 1 && z9) || (i6 == 3 && z10))))) ? 4 : 5;
        int i16 = 0;
        while (i16 < this.f11420q0) {
            e eVar2 = this.f11419p0[i16];
            if (this.f11326s0 || eVar2.c()) {
                e0.i iVarK = dVar.k(eVar2.P[this.f11325r0]);
                int i17 = this.f11325r0;
                d dVar8 = eVar2.P[i17];
                dVar8.f11363i = iVarK;
                d dVar9 = dVar8.f11360f;
                int i18 = (dVar9 == null || dVar9.f11358d != this) ? 0 : dVar8.f11361g + 0;
                if (i17 == 0 || i17 == i11) {
                    e0.i iVar = dVar7.f11363i;
                    int i19 = this.f11327t0 - i18;
                    e0.c cVarL = dVar.l();
                    e0.i iVarM = dVar.m();
                    iVarM.f9172j = 0;
                    cVarL.c(iVar, iVarK, iVarM, i19);
                    dVar.c(cVarL);
                } else {
                    e0.i iVar2 = dVar7.f11363i;
                    int i20 = this.f11327t0 + i18;
                    e0.c cVarL2 = dVar.l();
                    e0.i iVarM2 = dVar.m();
                    iVarM2.f9172j = 0;
                    cVarL2.b(iVar2, iVarK, iVarM2, i20);
                    dVar.c(cVarL2);
                }
                dVar.e(dVar7.f11363i, iVarK, this.f11327t0 + i18, i15);
            }
            i16++;
            i11 = 2;
        }
        int i21 = this.f11325r0;
        if (i21 == 0) {
            dVar.e(dVar4.f11363i, dVar2.f11363i, 0, 8);
            dVar.e(dVar2.f11363i, this.S.J.f11363i, 0, 4);
            dVar.e(dVar2.f11363i, this.S.H.f11363i, 0, 0);
            return;
        }
        if (i21 == 1) {
            dVar.e(dVar2.f11363i, dVar4.f11363i, 0, 8);
            dVar.e(dVar2.f11363i, this.S.H.f11363i, 0, 4);
            dVar.e(dVar2.f11363i, this.S.J.f11363i, 0, 0);
        } else if (i21 == 2) {
            dVar.e(dVar5.f11363i, dVar3.f11363i, 0, 8);
            dVar.e(dVar3.f11363i, this.S.K.f11363i, 0, 4);
            dVar.e(dVar3.f11363i, this.S.I.f11363i, 0, 0);
        } else if (i21 == 3) {
            dVar.e(dVar3.f11363i, dVar5.f11363i, 0, 8);
            dVar.e(dVar3.f11363i, this.S.I.f11363i, 0, 4);
            dVar.e(dVar3.f11363i, this.S.K.f11363i, 0, 0);
        }
    }

    @Override // g0.e
    public final boolean c() {
        return true;
    }

    @Override // g0.e
    public final String toString() {
        String strM = com.honeyspace.ui.common.parser.a.m(new StringBuilder("[Barrier] "), this.f11376g0, " {");
        for (int i6 = 0; i6 < this.f11420q0; i6++) {
            e eVar = this.f11419p0[i6];
            if (i6 > 0) {
                strM = com.honeyspace.ui.common.parser.a.j(strM, ", ");
            }
            StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(strM);
            sbO.append(eVar.f11376g0);
            strM = sbO.toString();
        }
        return com.honeyspace.ui.common.parser.a.j(strM, "}");
    }

    @Override // g0.e
    public final boolean y() {
        return this.f11328u0;
    }

    @Override // g0.e
    public final boolean z() {
        return this.f11328u0;
    }
}
