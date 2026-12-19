package e0;

import java.util.ArrayList;
import java.util.Arrays;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static boolean f9143p = false;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static int f9144q = 1000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h f9147c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public c[] f9150f;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final h0 f9156l;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public c f9159o;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f9145a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f9146b = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f9148d = 32;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9149e = 32;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f9151g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean[] f9152h = new boolean[32];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f9153i = 1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f9154j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f9155k = 32;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i[] f9157m = new i[f9144q];

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f9158n = 0;

    public d() {
        this.f9150f = null;
        this.f9150f = new c[32];
        s();
        h0 h0Var = new h0(3);
        this.f9156l = h0Var;
        this.f9147c = new h(h0Var);
        this.f9159o = new c(h0Var);
    }

    public static int n(g0.d dVar) {
        i iVar = dVar.f11363i;
        if (iVar != null) {
            return (int) (iVar.f9173k + 0.5f);
        }
        return 0;
    }

    public final i a(int i6) {
        i iVar = (i) ((f) this.f9156l.f24862c).a();
        if (iVar == null) {
            iVar = new i(i6);
            iVar.f9180r = i6;
        } else {
            iVar.c();
            iVar.f9180r = i6;
        }
        int i10 = this.f9158n;
        int i11 = f9144q;
        if (i10 >= i11) {
            int i12 = i11 * 2;
            f9144q = i12;
            this.f9157m = (i[]) Arrays.copyOf(this.f9157m, i12);
        }
        i[] iVarArr = this.f9157m;
        int i13 = this.f9158n;
        this.f9158n = i13 + 1;
        iVarArr[i13] = iVar;
        return iVar;
    }

    public final void b(i iVar, i iVar2, int i6, float f10, i iVar3, i iVar4, int i10, int i11) {
        c cVarL = l();
        if (iVar2 == iVar3) {
            cVarL.f9141d.c(iVar, 1.0f);
            cVarL.f9141d.c(iVar4, 1.0f);
            cVarL.f9141d.c(iVar2, -2.0f);
        } else if (f10 == 0.5f) {
            cVarL.f9141d.c(iVar, 1.0f);
            cVarL.f9141d.c(iVar2, -1.0f);
            cVarL.f9141d.c(iVar3, -1.0f);
            cVarL.f9141d.c(iVar4, 1.0f);
            if (i6 > 0 || i10 > 0) {
                cVarL.f9139b = (-i6) + i10;
            }
        } else if (f10 <= 0.0f) {
            cVarL.f9141d.c(iVar, -1.0f);
            cVarL.f9141d.c(iVar2, 1.0f);
            cVarL.f9139b = i6;
        } else if (f10 >= 1.0f) {
            cVarL.f9141d.c(iVar4, -1.0f);
            cVarL.f9141d.c(iVar3, 1.0f);
            cVarL.f9139b = -i10;
        } else {
            float f11 = 1.0f - f10;
            cVarL.f9141d.c(iVar, f11 * 1.0f);
            cVarL.f9141d.c(iVar2, f11 * (-1.0f));
            cVarL.f9141d.c(iVar3, (-1.0f) * f10);
            cVarL.f9141d.c(iVar4, 1.0f * f10);
            if (i6 > 0 || i10 > 0) {
                cVarL.f9139b = (i10 * f10) + ((-i6) * f11);
            }
        }
        if (i11 != 8) {
            cVarL.a(this, i11);
        }
        c(cVarL);
    }

    /* JADX WARN: Code duplicated, block: B:121:0x019e  */
    /* JADX WARN: Code duplicated, block: B:59:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:80:0x00ec  */
    public final void c(c cVar) {
        boolean z2;
        boolean z3;
        boolean z9;
        i iVarF;
        ArrayList arrayList;
        boolean z10 = true;
        if (this.f9154j + 1 >= this.f9155k || this.f9153i + 1 >= this.f9149e) {
            o();
        }
        if (cVar.f9142e) {
            z2 = false;
        } else {
            if (this.f9150f.length != 0) {
                boolean z11 = false;
                while (!z11) {
                    int iD = cVar.f9141d.d();
                    int i6 = 0;
                    while (true) {
                        arrayList = cVar.f9140c;
                        if (i6 >= iD) {
                            break;
                        }
                        i iVarE = cVar.f9141d.e(i6);
                        if (iVarE.f9171i != -1 || iVarE.f9174l) {
                            arrayList.add(iVarE);
                        }
                        i6++;
                    }
                    int size = arrayList.size();
                    if (size > 0) {
                        for (int i10 = 0; i10 < size; i10++) {
                            i iVar = (i) arrayList.get(i10);
                            if (iVar.f9174l) {
                                cVar.h(this, iVar, true);
                            } else {
                                cVar.i(this, this.f9150f[iVar.f9171i], true);
                            }
                        }
                        arrayList.clear();
                    } else {
                        z11 = true;
                    }
                }
                if (cVar.f9138a != null && cVar.f9141d.d() == 0) {
                    cVar.f9142e = true;
                    this.f9145a = true;
                }
            }
            if (cVar.e()) {
                return;
            }
            float f10 = cVar.f9139b;
            if (f10 < 0.0f) {
                cVar.f9139b = f10 * (-1.0f);
                cVar.f9141d.h();
            }
            int iD2 = cVar.f9141d.d();
            float f11 = 0.0f;
            float f12 = 0.0f;
            i iVar2 = null;
            i iVar3 = null;
            boolean z12 = false;
            boolean z13 = false;
            for (int i11 = 0; i11 < iD2; i11++) {
                float fI = cVar.f9141d.i(i11);
                i iVarE2 = cVar.f9141d.e(i11);
                if (iVarE2.f9180r == 1) {
                    if (iVar2 == null) {
                        if (iVarE2.f9179q <= 1) {
                            z12 = true;
                        } else {
                            z12 = false;
                        }
                        iVar2 = iVarE2;
                        f11 = fI;
                    } else {
                        if (f11 > fI) {
                            if (iVarE2.f9179q > 1) {
                                z12 = false;
                            }
                            iVar2 = iVarE2;
                            f11 = fI;
                        } else if (!z12) {
                            if (iVarE2.f9179q <= 1) {
                            }
                        }
                        z12 = true;
                        iVar2 = iVarE2;
                        f11 = fI;
                    }
                } else if (iVar2 == null && fI < 0.0f) {
                    if (iVar3 == null) {
                        if (iVarE2.f9179q <= 1) {
                            z13 = true;
                        } else {
                            z13 = false;
                        }
                        iVar3 = iVarE2;
                        f12 = fI;
                    } else {
                        if (f12 > fI) {
                            if (iVarE2.f9179q > 1) {
                                z13 = false;
                            }
                            iVar3 = iVarE2;
                            f12 = fI;
                        } else if (!z13) {
                            if (iVarE2.f9179q <= 1) {
                            }
                        }
                        z13 = true;
                        iVar3 = iVarE2;
                        f12 = fI;
                    }
                }
            }
            if (iVar2 == null) {
                iVar2 = iVar3;
            }
            if (iVar2 == null) {
                z3 = true;
            } else {
                cVar.g(iVar2);
                z3 = false;
            }
            if (cVar.f9141d.d() == 0) {
                cVar.f9142e = true;
            }
            if (z3) {
                if (this.f9153i + 1 >= this.f9149e) {
                    o();
                }
                i iVarA = a(3);
                int i12 = this.f9146b + 1;
                this.f9146b = i12;
                this.f9153i++;
                iVarA.f9170h = i12;
                h0 h0Var = this.f9156l;
                ((i[]) h0Var.f24863d)[i12] = iVarA;
                cVar.f9138a = iVarA;
                int i13 = this.f9154j;
                h(cVar);
                if (this.f9154j == i13 + 1) {
                    c cVar2 = this.f9159o;
                    cVar2.getClass();
                    cVar2.f9138a = null;
                    cVar2.f9141d.clear();
                    for (int i14 = 0; i14 < cVar.f9141d.d(); i14++) {
                        cVar2.f9141d.g(cVar.f9141d.e(i14), cVar.f9141d.i(i14), true);
                    }
                    r(this.f9159o);
                    if (iVarA.f9171i == -1) {
                        if (cVar.f9138a == iVarA && (iVarF = cVar.f(null, iVarA)) != null) {
                            cVar.g(iVarF);
                        }
                        if (!cVar.f9142e) {
                            cVar.f9138a.e(this, cVar);
                        }
                        ((f) h0Var.f24861b).b(cVar);
                        this.f9154j--;
                    }
                    z9 = true;
                } else {
                    z9 = false;
                }
            } else {
                z9 = false;
            }
            i iVar4 = cVar.f9138a;
            if (iVar4 == null || (iVar4.f9180r != 1 && cVar.f9139b < 0.0f)) {
                z10 = false;
            }
            if (!z10) {
                return;
            } else {
                z2 = z9;
            }
        }
        if (z2) {
            return;
        }
        h(cVar);
    }

    public final void d(i iVar, int i6) {
        int i10 = iVar.f9171i;
        if (i10 == -1) {
            iVar.d(this, i6);
            for (int i11 = 0; i11 < this.f9146b + 1; i11++) {
                i iVar2 = ((i[]) this.f9156l.f24863d)[i11];
            }
            return;
        }
        if (i10 == -1) {
            c cVarL = l();
            cVarL.f9138a = iVar;
            float f10 = i6;
            iVar.f9173k = f10;
            cVarL.f9139b = f10;
            cVarL.f9142e = true;
            c(cVarL);
            return;
        }
        c cVar = this.f9150f[i10];
        if (cVar.f9142e) {
            cVar.f9139b = i6;
            return;
        }
        if (cVar.f9141d.d() == 0) {
            cVar.f9142e = true;
            cVar.f9139b = i6;
            return;
        }
        c cVarL2 = l();
        if (i6 < 0) {
            cVarL2.f9139b = i6 * (-1);
            cVarL2.f9141d.c(iVar, 1.0f);
        } else {
            cVarL2.f9139b = i6;
            cVarL2.f9141d.c(iVar, -1.0f);
        }
        c(cVarL2);
    }

    public final void e(i iVar, i iVar2, int i6, int i10) {
        if (i10 == 8 && iVar2.f9174l && iVar.f9171i == -1) {
            iVar.d(this, iVar2.f9173k + i6);
            return;
        }
        c cVarL = l();
        boolean z2 = false;
        if (i6 != 0) {
            if (i6 < 0) {
                i6 *= -1;
                z2 = true;
            }
            cVarL.f9139b = i6;
        }
        if (z2) {
            cVarL.f9141d.c(iVar, 1.0f);
            cVarL.f9141d.c(iVar2, -1.0f);
        } else {
            cVarL.f9141d.c(iVar, -1.0f);
            cVarL.f9141d.c(iVar2, 1.0f);
        }
        if (i10 != 8) {
            cVarL.a(this, i10);
        }
        c(cVarL);
    }

    public final void f(i iVar, i iVar2, int i6, int i10) {
        c cVarL = l();
        i iVarM = m();
        iVarM.f9172j = 0;
        cVarL.b(iVar, iVar2, iVarM, i6);
        if (i10 != 8) {
            cVarL.f9141d.c(j(i10), (int) (cVarL.f9141d.a(iVarM) * (-1.0f)));
        }
        c(cVarL);
    }

    public final void g(i iVar, i iVar2, int i6, int i10) {
        c cVarL = l();
        i iVarM = m();
        iVarM.f9172j = 0;
        cVarL.c(iVar, iVar2, iVarM, i6);
        if (i10 != 8) {
            cVarL.f9141d.c(j(i10), (int) (cVarL.f9141d.a(iVarM) * (-1.0f)));
        }
        c(cVarL);
    }

    public final void h(c cVar) {
        int i6;
        if (cVar.f9142e) {
            cVar.f9138a.d(this, cVar.f9139b);
        } else {
            c[] cVarArr = this.f9150f;
            int i10 = this.f9154j;
            cVarArr[i10] = cVar;
            i iVar = cVar.f9138a;
            iVar.f9171i = i10;
            this.f9154j = i10 + 1;
            iVar.e(this, cVar);
        }
        if (this.f9145a) {
            int i11 = 0;
            while (i11 < this.f9154j) {
                if (this.f9150f[i11] == null) {
                    System.out.println("WTF");
                }
                c cVar2 = this.f9150f[i11];
                if (cVar2 != null && cVar2.f9142e) {
                    cVar2.f9138a.d(this, cVar2.f9139b);
                    ((f) this.f9156l.f24861b).b(cVar2);
                    this.f9150f[i11] = null;
                    int i12 = i11 + 1;
                    int i13 = i12;
                    while (true) {
                        i6 = this.f9154j;
                        if (i12 >= i6) {
                            break;
                        }
                        c[] cVarArr2 = this.f9150f;
                        int i14 = i12 - 1;
                        c cVar3 = cVarArr2[i12];
                        cVarArr2[i14] = cVar3;
                        i iVar2 = cVar3.f9138a;
                        if (iVar2.f9171i == i12) {
                            iVar2.f9171i = i14;
                        }
                        i13 = i12;
                        i12++;
                    }
                    if (i13 < i6) {
                        this.f9150f[i13] = null;
                    }
                    this.f9154j = i6 - 1;
                    i11--;
                }
                i11++;
            }
            this.f9145a = false;
        }
    }

    public final void i() {
        for (int i6 = 0; i6 < this.f9154j; i6++) {
            c cVar = this.f9150f[i6];
            cVar.f9138a.f9173k = cVar.f9139b;
        }
    }

    public final i j(int i6) {
        if (this.f9153i + 1 >= this.f9149e) {
            o();
        }
        i iVarA = a(4);
        int i10 = this.f9146b + 1;
        this.f9146b = i10;
        this.f9153i++;
        iVarA.f9170h = i10;
        iVarA.f9172j = i6;
        ((i[]) this.f9156l.f24863d)[i10] = iVarA;
        h hVar = this.f9147c;
        hVar.f9168i.f11185h = iVarA;
        float[] fArr = iVarA.f9176n;
        Arrays.fill(fArr, 0.0f);
        fArr[iVarA.f9172j] = 1.0f;
        hVar.j(iVarA);
        return iVarA;
    }

    public final i k(Object obj) {
        i iVar = null;
        if (obj == null) {
            return null;
        }
        if (this.f9153i + 1 >= this.f9149e) {
            o();
        }
        if (obj instanceof g0.d) {
            g0.d dVar = (g0.d) obj;
            iVar = dVar.f11363i;
            if (iVar == null) {
                dVar.h();
                iVar = dVar.f11363i;
            }
            int i6 = iVar.f9170h;
            h0 h0Var = this.f9156l;
            if (i6 == -1 || i6 > this.f9146b || ((i[]) h0Var.f24863d)[i6] == null) {
                if (i6 != -1) {
                    iVar.c();
                }
                int i10 = this.f9146b + 1;
                this.f9146b = i10;
                this.f9153i++;
                iVar.f9170h = i10;
                iVar.f9180r = 1;
                ((i[]) h0Var.f24863d)[i10] = iVar;
            }
        }
        return iVar;
    }

    public final c l() {
        h0 h0Var = this.f9156l;
        c cVar = (c) ((f) h0Var.f24861b).a();
        if (cVar == null) {
            return new c(h0Var);
        }
        cVar.f9138a = null;
        cVar.f9141d.clear();
        cVar.f9139b = 0.0f;
        cVar.f9142e = false;
        return cVar;
    }

    public final i m() {
        if (this.f9153i + 1 >= this.f9149e) {
            o();
        }
        i iVarA = a(3);
        int i6 = this.f9146b + 1;
        this.f9146b = i6;
        this.f9153i++;
        iVarA.f9170h = i6;
        ((i[]) this.f9156l.f24863d)[i6] = iVarA;
        return iVarA;
    }

    public final void o() {
        int i6 = this.f9148d * 2;
        this.f9148d = i6;
        this.f9150f = (c[]) Arrays.copyOf(this.f9150f, i6);
        h0 h0Var = this.f9156l;
        h0Var.f24863d = (i[]) Arrays.copyOf((i[]) h0Var.f24863d, this.f9148d);
        int i10 = this.f9148d;
        this.f9152h = new boolean[i10];
        this.f9149e = i10;
        this.f9155k = i10;
    }

    public final void p() {
        h hVar = this.f9147c;
        if (hVar.e()) {
            i();
            return;
        }
        if (!this.f9151g) {
            q(hVar);
            return;
        }
        boolean z2 = false;
        int i6 = 0;
        while (true) {
            if (i6 >= this.f9154j) {
                z2 = true;
                break;
            } else if (!this.f9150f[i6].f9142e) {
                break;
            } else {
                i6++;
            }
        }
        if (z2) {
            i();
        } else {
            q(hVar);
        }
    }

    public final void q(h hVar) {
        float f10;
        int i6;
        boolean z2;
        int i10 = 0;
        while (true) {
            f10 = 0.0f;
            i6 = 1;
            if (i10 >= this.f9154j) {
                z2 = false;
                break;
            }
            c cVar = this.f9150f[i10];
            if (cVar.f9138a.f9180r != 1 && cVar.f9139b < 0.0f) {
                z2 = true;
                break;
            }
            i10++;
        }
        if (z2) {
            boolean z3 = false;
            int i11 = 0;
            while (!z3) {
                i11 += i6;
                float f11 = Float.MAX_VALUE;
                int i12 = -1;
                int i13 = -1;
                int i14 = 0;
                int i15 = 0;
                while (i14 < this.f9154j) {
                    c cVar2 = this.f9150f[i14];
                    if (cVar2.f9138a.f9180r != i6 && !cVar2.f9142e && cVar2.f9139b < f10) {
                        int iD = cVar2.f9141d.d();
                        int i16 = 0;
                        while (i16 < iD) {
                            i iVarE = cVar2.f9141d.e(i16);
                            float fA = cVar2.f9141d.a(iVarE);
                            if (fA > f10) {
                                for (int i17 = 0; i17 < 9; i17++) {
                                    float f12 = iVarE.f9175m[i17] / fA;
                                    if ((f12 < f11 && i17 == i15) || i17 > i15) {
                                        i13 = iVarE.f9170h;
                                        i15 = i17;
                                        f11 = f12;
                                        i12 = i14;
                                    }
                                }
                            }
                            i16++;
                            f10 = 0.0f;
                        }
                    }
                    i14++;
                    f10 = 0.0f;
                    i6 = 1;
                }
                if (i12 != -1) {
                    c cVar3 = this.f9150f[i12];
                    cVar3.f9138a.f9171i = -1;
                    cVar3.g(((i[]) this.f9156l.f24863d)[i13]);
                    i iVar = cVar3.f9138a;
                    iVar.f9171i = i12;
                    iVar.e(this, cVar3);
                } else {
                    z3 = true;
                }
                if (i11 > this.f9153i / 2) {
                    z3 = true;
                }
                f10 = 0.0f;
                i6 = 1;
            }
        }
        r(hVar);
        i();
    }

    public final void r(c cVar) {
        for (int i6 = 0; i6 < this.f9153i; i6++) {
            this.f9152h[i6] = false;
        }
        boolean z2 = false;
        int i10 = 0;
        while (!z2) {
            i10++;
            if (i10 >= this.f9153i * 2) {
                return;
            }
            i iVar = cVar.f9138a;
            if (iVar != null) {
                this.f9152h[iVar.f9170h] = true;
            }
            i iVarD = cVar.d(this.f9152h);
            if (iVarD != null) {
                boolean[] zArr = this.f9152h;
                int i11 = iVarD.f9170h;
                if (zArr[i11]) {
                    return;
                } else {
                    zArr[i11] = true;
                }
            }
            if (iVarD != null) {
                float f10 = Float.MAX_VALUE;
                int i12 = -1;
                for (int i13 = 0; i13 < this.f9154j; i13++) {
                    c cVar2 = this.f9150f[i13];
                    if (cVar2.f9138a.f9180r != 1 && !cVar2.f9142e && cVar2.f9141d.b(iVarD)) {
                        float fA = cVar2.f9141d.a(iVarD);
                        if (fA < 0.0f) {
                            float f11 = (-cVar2.f9139b) / fA;
                            if (f11 < f10) {
                                i12 = i13;
                                f10 = f11;
                            }
                        }
                    }
                }
                if (i12 > -1) {
                    c cVar3 = this.f9150f[i12];
                    cVar3.f9138a.f9171i = -1;
                    cVar3.g(iVarD);
                    i iVar2 = cVar3.f9138a;
                    iVar2.f9171i = i12;
                    iVar2.e(this, cVar3);
                }
            } else {
                z2 = true;
            }
        }
    }

    public final void s() {
        for (int i6 = 0; i6 < this.f9154j; i6++) {
            c cVar = this.f9150f[i6];
            if (cVar != null) {
                ((f) this.f9156l.f24861b).b(cVar);
            }
            this.f9150f[i6] = null;
        }
    }

    public final void t() {
        h0 h0Var;
        int i6 = 0;
        while (true) {
            h0Var = this.f9156l;
            i[] iVarArr = (i[]) h0Var.f24863d;
            if (i6 >= iVarArr.length) {
                break;
            }
            i iVar = iVarArr[i6];
            if (iVar != null) {
                iVar.c();
            }
            i6++;
        }
        f fVar = (f) h0Var.f24862c;
        i[] iVarArr2 = this.f9157m;
        int length = this.f9158n;
        fVar.getClass();
        if (length > iVarArr2.length) {
            length = iVarArr2.length;
        }
        for (int i10 = 0; i10 < length; i10++) {
            i iVar2 = iVarArr2[i10];
            int i11 = fVar.f9162c;
            Object[] objArr = fVar.f9161b;
            if (i11 < objArr.length) {
                objArr[i11] = iVar2;
                fVar.f9162c = i11 + 1;
            }
        }
        this.f9158n = 0;
        Arrays.fill((i[]) h0Var.f24863d, (Object) null);
        this.f9146b = 0;
        h hVar = this.f9147c;
        hVar.f9167h = 0;
        hVar.f9139b = 0.0f;
        this.f9153i = 1;
        for (int i12 = 0; i12 < this.f9154j; i12++) {
            c cVar = this.f9150f[i12];
        }
        s();
        this.f9154j = 0;
        this.f9159o = new c(h0Var);
    }
}
