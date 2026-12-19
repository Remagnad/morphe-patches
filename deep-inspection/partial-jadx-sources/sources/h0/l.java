package h0;

import androidx.appcompat.widget.b3;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class l extends n {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f f12615k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a f12616l;

    public l(g0.e eVar) {
        super(eVar);
        f fVar = new f(this);
        this.f12615k = fVar;
        this.f12616l = null;
        this.f12630h.f12603e = 6;
        this.f12631i.f12603e = 7;
        fVar.f12603e = 8;
        this.f12628f = 1;
    }

    @Override // h0.d
    public final void a(d dVar) {
        float f10;
        float f11;
        float f12;
        int i6;
        if (b3.g(this.f12632j) == 3) {
            g0.e eVar = this.f12624b;
            l(eVar.I, eVar.K, 1);
            return;
        }
        g gVar = this.f12627e;
        if (gVar.f12601c && !gVar.f12608j && this.f12626d == 3) {
            g0.e eVar2 = this.f12624b;
            int i10 = eVar2.f11396s;
            if (i10 == 2) {
                g0.e eVar3 = eVar2.S;
                if (eVar3 != null) {
                    g gVar2 = eVar3.f11372e.f12627e;
                    if (gVar2.f12608j) {
                        gVar.d((int) ((gVar2.f12605g * eVar2.f11402z) + 0.5f));
                    }
                }
            } else if (i10 == 3) {
                g gVar3 = eVar2.f11370d.f12627e;
                if (gVar3.f12608j) {
                    int i11 = eVar2.W;
                    if (i11 != -1) {
                        if (i11 == 0) {
                            f12 = gVar3.f12605g * eVar2.V;
                            i6 = (int) (f12 + 0.5f);
                        } else if (i11 != 1) {
                            i6 = 0;
                        } else {
                            f10 = gVar3.f12605g;
                            f11 = eVar2.V;
                        }
                        gVar.d(i6);
                    } else {
                        f10 = gVar3.f12605g;
                        f11 = eVar2.V;
                    }
                    f12 = f10 / f11;
                    i6 = (int) (f12 + 0.5f);
                    gVar.d(i6);
                }
            }
        }
        f fVar = this.f12630h;
        if (fVar.f12601c) {
            f fVar2 = this.f12631i;
            if (fVar2.f12601c) {
                if (fVar.f12608j && fVar2.f12608j && gVar.f12608j) {
                    return;
                }
                boolean z2 = gVar.f12608j;
                ArrayList arrayList = fVar.f12610l;
                ArrayList arrayList2 = fVar2.f12610l;
                if (!z2 && this.f12626d == 3) {
                    g0.e eVar4 = this.f12624b;
                    if (eVar4.f11395r == 0 && !eVar4.w()) {
                        f fVar3 = (f) arrayList.get(0);
                        f fVar4 = (f) arrayList2.get(0);
                        int i12 = fVar3.f12605g + fVar.f12604f;
                        int i13 = fVar4.f12605g + fVar2.f12604f;
                        fVar.d(i12);
                        fVar2.d(i13);
                        gVar.d(i13 - i12);
                        return;
                    }
                }
                if (!gVar.f12608j && this.f12626d == 3 && this.f12623a == 1 && arrayList.size() > 0 && arrayList2.size() > 0) {
                    f fVar5 = (f) arrayList.get(0);
                    int i14 = (((f) arrayList2.get(0)).f12605g + fVar2.f12604f) - (fVar5.f12605g + fVar.f12604f);
                    int i15 = gVar.f12611m;
                    if (i14 < i15) {
                        gVar.d(i14);
                    } else {
                        gVar.d(i15);
                    }
                }
                if (gVar.f12608j && arrayList.size() > 0 && arrayList2.size() > 0) {
                    f fVar6 = (f) arrayList.get(0);
                    f fVar7 = (f) arrayList2.get(0);
                    int i16 = fVar6.f12605g;
                    int i17 = fVar.f12604f + i16;
                    int i18 = fVar7.f12605g;
                    int i19 = fVar2.f12604f + i18;
                    float f13 = this.f12624b.f11371d0;
                    if (fVar6 == fVar7) {
                        f13 = 0.5f;
                    } else {
                        i16 = i17;
                        i18 = i19;
                    }
                    fVar.d((int) ((((i18 - i16) - gVar.f12605g) * f13) + i16 + 0.5f));
                    fVar2.d(fVar.f12605g + gVar.f12605g);
                }
            }
        }
    }

    @Override // h0.n
    public final void d() {
        g0.e eVar;
        g0.e eVar2;
        g0.e eVar3;
        g0.e eVar4;
        g0.e eVar5 = this.f12624b;
        boolean z2 = eVar5.f11364a;
        g gVar = this.f12627e;
        if (z2) {
            gVar.d(eVar5.i());
        }
        boolean z3 = gVar.f12608j;
        f fVar = this.f12631i;
        f fVar2 = this.f12630h;
        if (!z3) {
            g0.e eVar6 = this.f12624b;
            this.f12626d = eVar6.f11392o0[1];
            if (eVar6.E) {
                this.f12616l = new a(this);
            }
            int i6 = this.f12626d;
            if (i6 != 3) {
                if (i6 == 4 && (eVar4 = this.f12624b.S) != null && eVar4.f11392o0[1] == 1) {
                    int i10 = (eVar4.i() - this.f12624b.I.d()) - this.f12624b.K.d();
                    n.b(fVar2, eVar4.f11372e.f12630h, this.f12624b.I.d());
                    n.b(fVar, eVar4.f11372e.f12631i, -this.f12624b.K.d());
                    gVar.d(i10);
                    return;
                }
                if (i6 == 1) {
                    gVar.d(this.f12624b.i());
                }
            }
        } else if (this.f12626d == 4 && (eVar2 = (eVar = this.f12624b).S) != null && eVar2.f11392o0[1] == 1) {
            n.b(fVar2, eVar2.f11372e.f12630h, eVar.I.d());
            n.b(fVar, eVar2.f11372e.f12631i, -this.f12624b.K.d());
            return;
        }
        boolean z9 = gVar.f12608j;
        f fVar3 = this.f12615k;
        if (z9) {
            g0.e eVar7 = this.f12624b;
            if (eVar7.f11364a) {
                g0.d[] dVarArr = eVar7.P;
                g0.d dVar = dVarArr[2];
                g0.d dVar2 = dVar.f11360f;
                if (dVar2 != null && dVarArr[3].f11360f != null) {
                    if (eVar7.w()) {
                        fVar2.f12604f = this.f12624b.P[2].d();
                        fVar.f12604f = -this.f12624b.P[3].d();
                    } else {
                        f fVarH = n.h(this.f12624b.P[2]);
                        if (fVarH != null) {
                            n.b(fVar2, fVarH, this.f12624b.P[2].d());
                        }
                        f fVarH2 = n.h(this.f12624b.P[3]);
                        if (fVarH2 != null) {
                            n.b(fVar, fVarH2, -this.f12624b.P[3].d());
                        }
                        fVar2.f12600b = true;
                        fVar.f12600b = true;
                    }
                    g0.e eVar8 = this.f12624b;
                    if (eVar8.E) {
                        n.b(fVar3, fVar2, eVar8.Z);
                        return;
                    }
                    return;
                }
                if (dVar2 != null) {
                    f fVarH3 = n.h(dVar);
                    if (fVarH3 != null) {
                        n.b(fVar2, fVarH3, this.f12624b.P[2].d());
                        n.b(fVar, fVar2, gVar.f12605g);
                        g0.e eVar9 = this.f12624b;
                        if (eVar9.E) {
                            n.b(fVar3, fVar2, eVar9.Z);
                            return;
                        }
                        return;
                    }
                    return;
                }
                g0.d dVar3 = dVarArr[3];
                if (dVar3.f11360f != null) {
                    f fVarH4 = n.h(dVar3);
                    if (fVarH4 != null) {
                        n.b(fVar, fVarH4, -this.f12624b.P[3].d());
                        n.b(fVar2, fVar, -gVar.f12605g);
                    }
                    g0.e eVar10 = this.f12624b;
                    if (eVar10.E) {
                        n.b(fVar3, fVar2, eVar10.Z);
                        return;
                    }
                    return;
                }
                g0.d dVar4 = dVarArr[4];
                if (dVar4.f11360f != null) {
                    f fVarH5 = n.h(dVar4);
                    if (fVarH5 != null) {
                        n.b(fVar3, fVarH5, 0);
                        n.b(fVar2, fVar3, -this.f12624b.Z);
                        n.b(fVar, fVar2, gVar.f12605g);
                        return;
                    }
                    return;
                }
                if ((eVar7 instanceof g0.h) || eVar7.S == null || eVar7.g(g0.c.CENTER).f11360f != null) {
                    return;
                }
                g0.e eVar11 = this.f12624b;
                n.b(fVar2, eVar11.S.f11372e.f12630h, eVar11.q());
                n.b(fVar, fVar2, gVar.f12605g);
                g0.e eVar12 = this.f12624b;
                if (eVar12.E) {
                    n.b(fVar3, fVar2, eVar12.Z);
                    return;
                }
                return;
            }
        }
        ArrayList arrayList = gVar.f12610l;
        if (z9 || this.f12626d != 3) {
            gVar.b(this);
        } else {
            g0.e eVar13 = this.f12624b;
            int i11 = eVar13.f11396s;
            ArrayList arrayList2 = gVar.f12609k;
            if (i11 == 2) {
                g0.e eVar14 = eVar13.S;
                if (eVar14 != null) {
                    g gVar2 = eVar14.f11372e.f12627e;
                    arrayList.add(gVar2);
                    gVar2.f12609k.add(gVar);
                    gVar.f12600b = true;
                    arrayList2.add(fVar2);
                    arrayList2.add(fVar);
                }
            } else if (i11 == 3 && !eVar13.w()) {
                g0.e eVar15 = this.f12624b;
                if (eVar15.f11395r != 3) {
                    g gVar3 = eVar15.f11370d.f12627e;
                    arrayList.add(gVar3);
                    gVar3.f12609k.add(gVar);
                    gVar.f12600b = true;
                    arrayList2.add(fVar2);
                    arrayList2.add(fVar);
                }
            }
        }
        g0.e eVar16 = this.f12624b;
        g0.d[] dVarArr2 = eVar16.P;
        g0.d dVar5 = dVarArr2[2];
        g0.d dVar6 = dVar5.f11360f;
        if (dVar6 != null && dVarArr2[3].f11360f != null) {
            if (eVar16.w()) {
                fVar2.f12604f = this.f12624b.P[2].d();
                fVar.f12604f = -this.f12624b.P[3].d();
            } else {
                f fVarH6 = n.h(this.f12624b.P[2]);
                f fVarH7 = n.h(this.f12624b.P[3]);
                if (fVarH6 != null) {
                    fVarH6.b(this);
                }
                if (fVarH7 != null) {
                    fVarH7.b(this);
                }
                this.f12632j = 4;
            }
            if (this.f12624b.E) {
                c(fVar3, fVar2, 1, this.f12616l);
            }
        } else if (dVar6 != null) {
            f fVarH8 = n.h(dVar5);
            if (fVarH8 != null) {
                n.b(fVar2, fVarH8, this.f12624b.P[2].d());
                c(fVar, fVar2, 1, gVar);
                if (this.f12624b.E) {
                    c(fVar3, fVar2, 1, this.f12616l);
                }
                if (this.f12626d == 3) {
                    g0.e eVar17 = this.f12624b;
                    if (eVar17.V > 0.0f) {
                        j jVar = eVar17.f11370d;
                        if (jVar.f12626d == 3) {
                            jVar.f12627e.f12609k.add(gVar);
                            arrayList.add(this.f12624b.f11370d.f12627e);
                            gVar.f12599a = this;
                        }
                    }
                }
            }
        } else {
            g0.d dVar7 = dVarArr2[3];
            if (dVar7.f11360f != null) {
                f fVarH9 = n.h(dVar7);
                if (fVarH9 != null) {
                    n.b(fVar, fVarH9, -this.f12624b.P[3].d());
                    c(fVar2, fVar, -1, gVar);
                    if (this.f12624b.E) {
                        c(fVar3, fVar2, 1, this.f12616l);
                    }
                }
            } else {
                g0.d dVar8 = dVarArr2[4];
                if (dVar8.f11360f != null) {
                    f fVarH10 = n.h(dVar8);
                    if (fVarH10 != null) {
                        n.b(fVar3, fVarH10, 0);
                        c(fVar2, fVar3, -1, this.f12616l);
                        c(fVar, fVar2, 1, gVar);
                    }
                } else if (!(eVar16 instanceof g0.h) && (eVar3 = eVar16.S) != null) {
                    n.b(fVar2, eVar3.f11372e.f12630h, eVar16.q());
                    c(fVar, fVar2, 1, gVar);
                    if (this.f12624b.E) {
                        c(fVar3, fVar2, 1, this.f12616l);
                    }
                    if (this.f12626d == 3) {
                        g0.e eVar18 = this.f12624b;
                        if (eVar18.V > 0.0f) {
                            j jVar2 = eVar18.f11370d;
                            if (jVar2.f12626d == 3) {
                                jVar2.f12627e.f12609k.add(gVar);
                                arrayList.add(this.f12624b.f11370d.f12627e);
                                gVar.f12599a = this;
                            }
                        }
                    }
                }
            }
        }
        if (arrayList.size() == 0) {
            gVar.f12601c = true;
        }
    }

    @Override // h0.n
    public final void e() {
        f fVar = this.f12630h;
        if (fVar.f12608j) {
            this.f12624b.Y = fVar.f12605g;
        }
    }

    @Override // h0.n
    public final void f() {
        this.f12625c = null;
        this.f12630h.c();
        this.f12631i.c();
        this.f12615k.c();
        this.f12627e.c();
        this.f12629g = false;
    }

    @Override // h0.n
    public final boolean k() {
        return this.f12626d != 3 || this.f12624b.f11396s == 0;
    }

    public final void m() {
        this.f12629g = false;
        f fVar = this.f12630h;
        fVar.c();
        fVar.f12608j = false;
        f fVar2 = this.f12631i;
        fVar2.c();
        fVar2.f12608j = false;
        f fVar3 = this.f12615k;
        fVar3.c();
        fVar3.f12608j = false;
        this.f12627e.f12608j = false;
    }

    public final String toString() {
        return "VerticalRun " + this.f12624b.f11376g0;
    }
}
