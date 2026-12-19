package h0;

import androidx.appcompat.widget.b3;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class j extends n {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f12612k = new int[2];

    public j(g0.e eVar) {
        super(eVar);
        this.f12630h.f12603e = 4;
        this.f12631i.f12603e = 5;
        this.f12628f = 0;
    }

    public static void m(int[] iArr, int i6, int i10, int i11, int i12, float f10, int i13) {
        int i14 = i10 - i6;
        int i15 = i12 - i11;
        if (i13 != -1) {
            if (i13 == 0) {
                iArr[0] = (int) ((i15 * f10) + 0.5f);
                iArr[1] = i15;
                return;
            } else {
                if (i13 != 1) {
                    return;
                }
                iArr[0] = i14;
                iArr[1] = (int) ((i14 * f10) + 0.5f);
                return;
            }
        }
        int i16 = (int) ((i15 * f10) + 0.5f);
        int i17 = (int) ((i14 / f10) + 0.5f);
        if (i16 <= i14) {
            iArr[0] = i16;
            iArr[1] = i15;
        } else if (i17 <= i15) {
            iArr[0] = i14;
            iArr[1] = i17;
        }
    }

    /* JADX WARN: Code duplicated, block: B:118:0x0266  */
    /* JADX WARN: Code duplicated, block: B:120:0x0275  */
    @Override // h0.d
    public final void a(d dVar) {
        int iG;
        int i6;
        int iG2;
        float f10;
        float f11;
        float f12;
        int i10;
        if (b3.g(this.f12632j) == 3) {
            g0.e eVar = this.f12624b;
            l(eVar.H, eVar.J, 0);
            return;
        }
        g gVar = this.f12627e;
        boolean z2 = gVar.f12608j;
        f fVar = this.f12630h;
        f fVar2 = this.f12631i;
        if (!z2 && this.f12626d == 3) {
            g0.e eVar2 = this.f12624b;
            int i11 = eVar2.f11395r;
            if (i11 == 2) {
                g0.e eVar3 = eVar2.S;
                if (eVar3 != null) {
                    g gVar2 = eVar3.f11370d.f12627e;
                    if (gVar2.f12608j) {
                        gVar.d((int) ((gVar2.f12605g * eVar2.w) + 0.5f));
                    }
                }
            } else if (i11 == 3) {
                int i12 = eVar2.f11396s;
                if (i12 == 0 || i12 == 3) {
                    l lVar = eVar2.f11372e;
                    f fVar3 = lVar.f12630h;
                    f fVar4 = lVar.f12631i;
                    boolean z3 = eVar2.H.f11360f != null;
                    boolean z9 = eVar2.I.f11360f != null;
                    boolean z10 = eVar2.J.f11360f != null;
                    boolean z11 = eVar2.K.f11360f != null;
                    int i13 = eVar2.W;
                    if (z3 && z9 && z10 && z11) {
                        float f13 = eVar2.V;
                        boolean z12 = fVar3.f12608j;
                        int[] iArr = f12612k;
                        if (z12 && fVar4.f12608j) {
                            if (fVar.f12601c && fVar2.f12601c) {
                                m(iArr, ((f) fVar.f12610l.get(0)).f12605g + fVar.f12604f, ((f) fVar2.f12610l.get(0)).f12605g - fVar2.f12604f, fVar3.f12605g + fVar3.f12604f, fVar4.f12605g - fVar4.f12604f, f13, i13);
                                gVar.d(iArr[0]);
                                this.f12624b.f11372e.f12627e.d(iArr[1]);
                                return;
                            }
                            return;
                        }
                        boolean z13 = fVar.f12608j;
                        ArrayList arrayList = fVar3.f12610l;
                        if (z13 && fVar2.f12608j) {
                            if (!fVar3.f12601c || !fVar4.f12601c) {
                                return;
                            }
                            m(iArr, fVar.f12605g + fVar.f12604f, fVar2.f12605g - fVar2.f12604f, ((f) arrayList.get(0)).f12605g + fVar3.f12604f, ((f) fVar4.f12610l.get(0)).f12605g - fVar4.f12604f, f13, i13);
                            gVar.d(iArr[0]);
                            this.f12624b.f11372e.f12627e.d(iArr[1]);
                        }
                        if (!fVar.f12601c || !fVar2.f12601c || !fVar3.f12601c || !fVar4.f12601c) {
                            return;
                        }
                        m(iArr, ((f) fVar.f12610l.get(0)).f12605g + fVar.f12604f, ((f) fVar2.f12610l.get(0)).f12605g - fVar2.f12604f, ((f) arrayList.get(0)).f12605g + fVar3.f12604f, ((f) fVar4.f12610l.get(0)).f12605g - fVar4.f12604f, f13, i13);
                        gVar.d(iArr[0]);
                        this.f12624b.f11372e.f12627e.d(iArr[1]);
                    } else if (z3 && z10) {
                        if (!fVar.f12601c || !fVar2.f12601c) {
                            return;
                        }
                        float f14 = eVar2.V;
                        int i14 = ((f) fVar.f12610l.get(0)).f12605g + fVar.f12604f;
                        int i15 = ((f) fVar2.f12610l.get(0)).f12605g - fVar2.f12604f;
                        if (i13 == -1 || i13 == 0) {
                            int iG3 = g(i15 - i14, 0);
                            int i16 = (int) ((iG3 * f14) + 0.5f);
                            int iG4 = g(i16, 1);
                            if (i16 != iG4) {
                                iG3 = (int) ((iG4 / f14) + 0.5f);
                            }
                            gVar.d(iG3);
                            this.f12624b.f11372e.f12627e.d(iG4);
                        } else if (i13 == 1) {
                            int iG5 = g(i15 - i14, 0);
                            int i17 = (int) ((iG5 / f14) + 0.5f);
                            int iG6 = g(i17, 1);
                            if (i17 != iG6) {
                                iG5 = (int) ((iG6 * f14) + 0.5f);
                            }
                            gVar.d(iG5);
                            this.f12624b.f11372e.f12627e.d(iG6);
                        }
                    } else if (z9 && z11) {
                        if (!fVar3.f12601c || !fVar4.f12601c) {
                            return;
                        }
                        float f15 = eVar2.V;
                        int i18 = ((f) fVar3.f12610l.get(0)).f12605g + fVar3.f12604f;
                        int i19 = ((f) fVar4.f12610l.get(0)).f12605g - fVar4.f12604f;
                        if (i13 == -1) {
                            iG = g(i19 - i18, 1);
                            i6 = (int) ((iG / f15) + 0.5f);
                            iG2 = g(i6, 0);
                            if (i6 != iG2) {
                                iG = (int) ((iG2 * f15) + 0.5f);
                            }
                            gVar.d(iG2);
                            this.f12624b.f11372e.f12627e.d(iG);
                        } else if (i13 == 0) {
                            int iG7 = g(i19 - i18, 1);
                            int i20 = (int) ((iG7 * f15) + 0.5f);
                            int iG8 = g(i20, 0);
                            if (i20 != iG8) {
                                iG7 = (int) ((iG8 / f15) + 0.5f);
                            }
                            gVar.d(iG8);
                            this.f12624b.f11372e.f12627e.d(iG7);
                        } else if (i13 == 1) {
                            iG = g(i19 - i18, 1);
                            i6 = (int) ((iG / f15) + 0.5f);
                            iG2 = g(i6, 0);
                            if (i6 != iG2) {
                                iG = (int) ((iG2 * f15) + 0.5f);
                            }
                            gVar.d(iG2);
                            this.f12624b.f11372e.f12627e.d(iG);
                        }
                    }
                } else {
                    int i21 = eVar2.W;
                    if (i21 != -1) {
                        if (i21 == 0) {
                            f12 = eVar2.f11372e.f12627e.f12605g / eVar2.V;
                            i10 = (int) (f12 + 0.5f);
                        } else if (i21 != 1) {
                            i10 = 0;
                        } else {
                            f10 = eVar2.f11372e.f12627e.f12605g;
                            f11 = eVar2.V;
                        }
                        gVar.d(i10);
                    } else {
                        f10 = eVar2.f11372e.f12627e.f12605g;
                        f11 = eVar2.V;
                    }
                    f12 = f10 * f11;
                    i10 = (int) (f12 + 0.5f);
                    gVar.d(i10);
                }
            }
        }
        if (fVar.f12601c && fVar2.f12601c) {
            if (fVar.f12608j && fVar2.f12608j && gVar.f12608j) {
                return;
            }
            boolean z14 = gVar.f12608j;
            ArrayList arrayList2 = fVar.f12610l;
            ArrayList arrayList3 = fVar2.f12610l;
            if (!z14 && this.f12626d == 3) {
                g0.e eVar4 = this.f12624b;
                if (eVar4.f11395r == 0 && !eVar4.v()) {
                    f fVar5 = (f) arrayList2.get(0);
                    f fVar6 = (f) arrayList3.get(0);
                    int i22 = fVar5.f12605g + fVar.f12604f;
                    int i23 = fVar6.f12605g + fVar2.f12604f;
                    fVar.d(i22);
                    fVar2.d(i23);
                    gVar.d(i23 - i22);
                    return;
                }
            }
            if (!gVar.f12608j && this.f12626d == 3 && this.f12623a == 1 && arrayList2.size() > 0 && arrayList3.size() > 0) {
                int iMin = Math.min((((f) arrayList3.get(0)).f12605g + fVar2.f12604f) - (((f) arrayList2.get(0)).f12605g + fVar.f12604f), gVar.f12611m);
                g0.e eVar5 = this.f12624b;
                int i24 = eVar5.f11399v;
                int iMax = Math.max(eVar5.f11398u, iMin);
                if (i24 > 0) {
                    iMax = Math.min(i24, iMax);
                }
                gVar.d(iMax);
            }
            if (gVar.f12608j) {
                f fVar7 = (f) arrayList2.get(0);
                f fVar8 = (f) arrayList3.get(0);
                int i25 = fVar7.f12605g;
                int i26 = fVar.f12604f + i25;
                int i27 = fVar8.f12605g;
                int i28 = fVar2.f12604f + i27;
                float f16 = this.f12624b.f11369c0;
                if (fVar7 == fVar8) {
                    f16 = 0.5f;
                } else {
                    i25 = i26;
                    i27 = i28;
                }
                fVar.d((int) ((((i27 - i25) - gVar.f12605g) * f16) + i25 + 0.5f));
                fVar2.d(fVar.f12605g + gVar.f12605g);
            }
        }
    }

    @Override // h0.n
    public final void d() {
        g0.e eVar;
        g0.e eVar2;
        int i6;
        g0.e eVar3;
        g0.e eVar4;
        int i10;
        g0.e eVar5 = this.f12624b;
        boolean z2 = eVar5.f11364a;
        g gVar = this.f12627e;
        if (z2) {
            gVar.d(eVar5.o());
        }
        boolean z3 = gVar.f12608j;
        f fVar = this.f12631i;
        f fVar2 = this.f12630h;
        if (!z3) {
            g0.e eVar6 = this.f12624b;
            int i11 = eVar6.f11392o0[0];
            this.f12626d = i11;
            if (i11 != 3) {
                if (i11 == 4 && (eVar4 = eVar6.S) != null && ((i10 = eVar4.f11392o0[0]) == 1 || i10 == 4)) {
                    int iO = (eVar4.o() - this.f12624b.H.d()) - this.f12624b.J.d();
                    n.b(fVar2, eVar4.f11370d.f12630h, this.f12624b.H.d());
                    n.b(fVar, eVar4.f11370d.f12631i, -this.f12624b.J.d());
                    gVar.d(iO);
                    return;
                }
                if (i11 == 1) {
                    gVar.d(eVar6.o());
                }
            }
        } else if (this.f12626d == 4 && (eVar2 = (eVar = this.f12624b).S) != null && ((i6 = eVar2.f11392o0[0]) == 1 || i6 == 4)) {
            n.b(fVar2, eVar2.f11370d.f12630h, eVar.H.d());
            n.b(fVar, eVar2.f11370d.f12631i, -this.f12624b.J.d());
            return;
        }
        if (gVar.f12608j) {
            g0.e eVar7 = this.f12624b;
            if (eVar7.f11364a) {
                g0.d[] dVarArr = eVar7.P;
                g0.d dVar = dVarArr[0];
                g0.d dVar2 = dVar.f11360f;
                if (dVar2 != null && dVarArr[1].f11360f != null) {
                    if (eVar7.v()) {
                        fVar2.f12604f = this.f12624b.P[0].d();
                        fVar.f12604f = -this.f12624b.P[1].d();
                        return;
                    }
                    f fVarH = n.h(this.f12624b.P[0]);
                    if (fVarH != null) {
                        n.b(fVar2, fVarH, this.f12624b.P[0].d());
                    }
                    f fVarH2 = n.h(this.f12624b.P[1]);
                    if (fVarH2 != null) {
                        n.b(fVar, fVarH2, -this.f12624b.P[1].d());
                    }
                    fVar2.f12600b = true;
                    fVar.f12600b = true;
                    return;
                }
                if (dVar2 != null) {
                    f fVarH3 = n.h(dVar);
                    if (fVarH3 != null) {
                        n.b(fVar2, fVarH3, this.f12624b.P[0].d());
                        n.b(fVar, fVar2, gVar.f12605g);
                        return;
                    }
                    return;
                }
                g0.d dVar3 = dVarArr[1];
                if (dVar3.f11360f != null) {
                    f fVarH4 = n.h(dVar3);
                    if (fVarH4 != null) {
                        n.b(fVar, fVarH4, -this.f12624b.P[1].d());
                        n.b(fVar2, fVar, -gVar.f12605g);
                        return;
                    }
                    return;
                }
                if ((eVar7 instanceof g0.h) || eVar7.S == null || eVar7.g(g0.c.CENTER).f11360f != null) {
                    return;
                }
                g0.e eVar8 = this.f12624b;
                n.b(fVar2, eVar8.S.f11370d.f12630h, eVar8.p());
                n.b(fVar, fVar2, gVar.f12605g);
                return;
            }
        }
        if (this.f12626d == 3) {
            g0.e eVar9 = this.f12624b;
            int i12 = eVar9.f11395r;
            ArrayList arrayList = gVar.f12609k;
            ArrayList arrayList2 = gVar.f12610l;
            if (i12 == 2) {
                g0.e eVar10 = eVar9.S;
                if (eVar10 != null) {
                    g gVar2 = eVar10.f11372e.f12627e;
                    arrayList2.add(gVar2);
                    gVar2.f12609k.add(gVar);
                    gVar.f12600b = true;
                    arrayList.add(fVar2);
                    arrayList.add(fVar);
                }
            } else if (i12 == 3) {
                if (eVar9.f11396s == 3) {
                    fVar2.f12599a = this;
                    fVar.f12599a = this;
                    l lVar = eVar9.f11372e;
                    lVar.f12630h.f12599a = this;
                    lVar.f12631i.f12599a = this;
                    gVar.f12599a = this;
                    if (eVar9.w()) {
                        arrayList2.add(this.f12624b.f11372e.f12627e);
                        this.f12624b.f11372e.f12627e.f12609k.add(gVar);
                        l lVar2 = this.f12624b.f11372e;
                        lVar2.f12627e.f12599a = this;
                        arrayList2.add(lVar2.f12630h);
                        arrayList2.add(this.f12624b.f11372e.f12631i);
                        this.f12624b.f11372e.f12630h.f12609k.add(gVar);
                        this.f12624b.f11372e.f12631i.f12609k.add(gVar);
                    } else if (this.f12624b.v()) {
                        this.f12624b.f11372e.f12627e.f12610l.add(gVar);
                        arrayList.add(this.f12624b.f11372e.f12627e);
                    } else {
                        this.f12624b.f11372e.f12627e.f12610l.add(gVar);
                    }
                } else {
                    g gVar3 = eVar9.f11372e.f12627e;
                    arrayList2.add(gVar3);
                    gVar3.f12609k.add(gVar);
                    this.f12624b.f11372e.f12630h.f12609k.add(gVar);
                    this.f12624b.f11372e.f12631i.f12609k.add(gVar);
                    gVar.f12600b = true;
                    arrayList.add(fVar2);
                    arrayList.add(fVar);
                    fVar2.f12610l.add(gVar);
                    fVar.f12610l.add(gVar);
                }
            }
        }
        g0.e eVar11 = this.f12624b;
        g0.d[] dVarArr2 = eVar11.P;
        g0.d dVar4 = dVarArr2[0];
        g0.d dVar5 = dVar4.f11360f;
        if (dVar5 != null && dVarArr2[1].f11360f != null) {
            if (eVar11.v()) {
                fVar2.f12604f = this.f12624b.P[0].d();
                fVar.f12604f = -this.f12624b.P[1].d();
                return;
            }
            f fVarH5 = n.h(this.f12624b.P[0]);
            f fVarH6 = n.h(this.f12624b.P[1]);
            if (fVarH5 != null) {
                fVarH5.b(this);
            }
            if (fVarH6 != null) {
                fVarH6.b(this);
            }
            this.f12632j = 4;
            return;
        }
        if (dVar5 != null) {
            f fVarH7 = n.h(dVar4);
            if (fVarH7 != null) {
                n.b(fVar2, fVarH7, this.f12624b.P[0].d());
                c(fVar, fVar2, 1, gVar);
                return;
            }
            return;
        }
        g0.d dVar6 = dVarArr2[1];
        if (dVar6.f11360f != null) {
            f fVarH8 = n.h(dVar6);
            if (fVarH8 != null) {
                n.b(fVar, fVarH8, -this.f12624b.P[1].d());
                c(fVar2, fVar, -1, gVar);
                return;
            }
            return;
        }
        if ((eVar11 instanceof g0.h) || (eVar3 = eVar11.S) == null) {
            return;
        }
        n.b(fVar2, eVar3.f11370d.f12630h, eVar11.p());
        c(fVar, fVar2, 1, gVar);
    }

    @Override // h0.n
    public final void e() {
        f fVar = this.f12630h;
        if (fVar.f12608j) {
            this.f12624b.X = fVar.f12605g;
        }
    }

    @Override // h0.n
    public final void f() {
        this.f12625c = null;
        this.f12630h.c();
        this.f12631i.c();
        this.f12627e.c();
        this.f12629g = false;
    }

    @Override // h0.n
    public final boolean k() {
        return this.f12626d != 3 || this.f12624b.f11395r == 0;
    }

    public final void n() {
        this.f12629g = false;
        f fVar = this.f12630h;
        fVar.c();
        fVar.f12608j = false;
        f fVar2 = this.f12631i;
        fVar2.c();
        fVar2.f12608j = false;
        this.f12627e.f12608j = false;
    }

    public final String toString() {
        return "HorizontalRun " + this.f12624b.f11376g0;
    }
}
