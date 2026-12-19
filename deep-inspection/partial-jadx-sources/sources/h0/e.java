package h0;

import android.content.Context;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f12590a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f12591b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f12592c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f12593d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Serializable f12594e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Serializable f12595f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Serializable f12596g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f12597h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f12598i;

    public e(Context context) {
        this.f12593d = "";
        this.f12594e = "";
        this.f12595f = "";
        this.f12596g = "";
        this.f12597h = "";
        this.f12592c = context;
        this.f12590a = false;
        this.f12591b = true;
        this.f12594e = k9.a.O(context);
        if (bm.a.a(context) == 1) {
            this.f12598i = new com.google.gson.internal.e(this);
        }
    }

    public final void a(f fVar, int i6, int i10, ArrayList arrayList, k kVar) {
        n nVar = fVar.f12602d;
        if (nVar.f12625c == null) {
            g0.f fVar2 = (g0.f) this.f12592c;
            if (nVar == fVar2.f11370d || nVar == fVar2.f11372e) {
                return;
            }
            if (kVar == null) {
                kVar = new k(nVar);
                arrayList.add(kVar);
            }
            nVar.f12625c = kVar;
            kVar.f12614b.add(nVar);
            f fVar3 = nVar.f12630h;
            for (d dVar : fVar3.f12609k) {
                if (dVar instanceof f) {
                    a((f) dVar, i6, 0, arrayList, kVar);
                }
            }
            f fVar4 = nVar.f12631i;
            for (d dVar2 : fVar4.f12609k) {
                if (dVar2 instanceof f) {
                    a((f) dVar2, i6, 1, arrayList, kVar);
                }
            }
            if (i6 == 1 && (nVar instanceof l)) {
                for (d dVar3 : ((l) nVar).f12615k.f12609k) {
                    if (dVar3 instanceof f) {
                        a((f) dVar3, i6, 2, arrayList, kVar);
                    }
                }
            }
            Iterator it = fVar3.f12610l.iterator();
            while (it.hasNext()) {
                a((f) it.next(), i6, 0, arrayList, kVar);
            }
            Iterator it2 = fVar4.f12610l.iterator();
            while (it2.hasNext()) {
                a((f) it2.next(), i6, 1, arrayList, kVar);
            }
            if (i6 == 1 && (nVar instanceof l)) {
                Iterator it3 = ((l) nVar).f12615k.f12610l.iterator();
                while (it3.hasNext()) {
                    a((f) it3.next(), i6, 2, arrayList, kVar);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:150:0x0244 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:159:0x0247 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:181:0x0008 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:0x017a  */
    public final void b(g0.f fVar) {
        int iO;
        int i6;
        int i10;
        int i11;
        int i12;
        for (g0.e eVar : fVar.f11421p0) {
            int[] iArr = eVar.f11392o0;
            int i13 = iArr[0];
            int i14 = iArr[1];
            if (eVar.f0 == 8) {
                eVar.f11364a = true;
            } else {
                float f10 = eVar.w;
                if (f10 < 1.0f && i13 == 3) {
                    eVar.f11395r = 2;
                }
                float f11 = eVar.f11402z;
                if (f11 < 1.0f && i14 == 3) {
                    eVar.f11396s = 2;
                }
                if (eVar.V > 0.0f) {
                    if (i13 == 3 && (i14 == 2 || i14 == 1)) {
                        eVar.f11395r = 3;
                    } else if (i14 == 3 && (i13 == 2 || i13 == 1)) {
                        eVar.f11396s = 3;
                    } else if (i13 == 3 && i14 == 3) {
                        if (eVar.f11395r == 0) {
                            eVar.f11395r = 3;
                        }
                        if (eVar.f11396s == 0) {
                            eVar.f11396s = 3;
                        }
                    }
                }
                g0.d dVar = eVar.J;
                g0.d dVar2 = eVar.H;
                if (i13 == 3 && eVar.f11395r == 1 && (dVar2.f11360f == null || dVar.f11360f == null)) {
                    i13 = 2;
                }
                g0.d dVar3 = eVar.K;
                g0.d dVar4 = eVar.I;
                int i15 = (i14 == 3 && eVar.f11396s == 1 && (dVar4.f11360f == null || dVar3.f11360f == null)) ? 2 : i14;
                j jVar = eVar.f11370d;
                jVar.f12626d = i13;
                int i16 = eVar.f11395r;
                jVar.f12623a = i16;
                l lVar = eVar.f11372e;
                lVar.f12626d = i15;
                int i17 = eVar.f11396s;
                lVar.f12623a = i17;
                if ((i13 == 4 || i13 == 1 || i13 == 2) && (i15 == 4 || i15 == 1 || i15 == 2)) {
                    int iO2 = eVar.o();
                    if (i13 == 4) {
                        iO = (fVar.o() - dVar2.f11361g) - dVar.f11361g;
                        i13 = 1;
                    } else {
                        iO = iO2;
                    }
                    int i18 = eVar.i();
                    if (i15 == 4) {
                        i6 = (fVar.i() - dVar4.f11361g) - dVar3.f11361g;
                        i10 = 1;
                    } else {
                        i6 = i18;
                        i10 = i15;
                    }
                    h(eVar, i13, iO, i10, i6);
                    eVar.f11370d.f12627e.d(eVar.o());
                    eVar.f11372e.f12627e.d(eVar.i());
                    eVar.f11364a = true;
                } else {
                    int[] iArr2 = fVar.f11392o0;
                    g0.d[] dVarArr = eVar.P;
                    if (i13 != 3 || (i15 != 2 && i15 != 1)) {
                        i11 = 3;
                        if (i15 == i11 || !(i13 == 2 || i13 == 1)) {
                            i12 = i11;
                            if (i13 != i12 && i15 == i12) {
                                if (i16 == 1 || i17 == 1) {
                                    h(eVar, 2, 0, 2, 0);
                                    eVar.f11370d.f12627e.f12611m = eVar.o();
                                    eVar.f11372e.f12627e.f12611m = eVar.i();
                                } else if (i17 == 2 && i16 == 2 && iArr2[0] == 1 && iArr2[1] == 1) {
                                    h(eVar, 1, (int) ((f10 * fVar.o()) + 0.5f), 1, (int) ((f11 * fVar.i()) + 0.5f));
                                    eVar.f11370d.f12627e.d(eVar.o());
                                    eVar.f11372e.f12627e.d(eVar.i());
                                    eVar.f11364a = true;
                                }
                            }
                        } else if (i17 == i11) {
                            if (i13 == 2) {
                                h(eVar, 2, 0, 2, 0);
                            }
                            int iO3 = eVar.o();
                            float f12 = eVar.V;
                            if (eVar.W == -1) {
                                f12 = 1.0f / f12;
                            }
                            h(eVar, 1, iO3, 1, (int) ((iO3 * f12) + 0.5f));
                            eVar.f11370d.f12627e.d(eVar.o());
                            eVar.f11372e.f12627e.d(eVar.i());
                            eVar.f11364a = true;
                        } else if (i17 == 1) {
                            h(eVar, i13, 0, 2, 0);
                            eVar.f11372e.f12627e.f12611m = eVar.i();
                        } else if (i17 == 2) {
                            int i19 = iArr2[1];
                            if (i19 == 1 || i19 == 4) {
                                h(eVar, i13, eVar.o(), 1, (int) ((f11 * fVar.i()) + 0.5f));
                                eVar.f11370d.f12627e.d(eVar.o());
                                eVar.f11372e.f12627e.d(eVar.i());
                                eVar.f11364a = true;
                            } else {
                                i12 = 3;
                                if (i13 != i12) {
                                }
                            }
                        } else if (dVarArr[2].f11360f == null || dVarArr[3].f11360f == null) {
                            h(eVar, 2, 0, i15, 0);
                            eVar.f11370d.f12627e.d(eVar.o());
                            eVar.f11372e.f12627e.d(eVar.i());
                            eVar.f11364a = true;
                        } else {
                            i12 = 3;
                            if (i13 != i12) {
                            }
                        }
                    } else if (i16 == 3) {
                        if (i15 == 2) {
                            h(eVar, 2, 0, 2, 0);
                        }
                        int i20 = eVar.i();
                        h(eVar, 1, (int) ((i20 * eVar.V) + 0.5f), 1, i20);
                        eVar.f11370d.f12627e.d(eVar.o());
                        eVar.f11372e.f12627e.d(eVar.i());
                        eVar.f11364a = true;
                    } else if (i16 == 1) {
                        h(eVar, 2, 0, i15, 0);
                        eVar.f11370d.f12627e.f12611m = eVar.o();
                    } else if (i16 == 2) {
                        int i21 = iArr2[0];
                        if (i21 == 1 || i21 == 4) {
                            h(eVar, 1, (int) ((f10 * fVar.o()) + 0.5f), i15, eVar.i());
                            eVar.f11370d.f12627e.d(eVar.o());
                            eVar.f11372e.f12627e.d(eVar.i());
                            eVar.f11364a = true;
                        } else {
                            i11 = 3;
                            if (i15 == i11) {
                            }
                            i12 = i11;
                            if (i13 != i12) {
                            }
                        }
                    } else if (dVarArr[0].f11360f == null || dVarArr[1].f11360f == null) {
                        h(eVar, 2, 0, i15, 0);
                        eVar.f11370d.f12627e.d(eVar.o());
                        eVar.f11372e.f12627e.d(eVar.i());
                        eVar.f11364a = true;
                    } else {
                        i11 = 3;
                        if (i15 == i11) {
                        }
                        i12 = i11;
                        if (i13 != i12) {
                        }
                    }
                }
            }
        }
    }

    public final void c() {
        ArrayList<n> arrayList = (ArrayList) this.f12594e;
        arrayList.clear();
        ((g0.f) this.f12593d).f11370d.f();
        ((g0.f) this.f12593d).f11372e.f();
        arrayList.add(((g0.f) this.f12593d).f11370d);
        arrayList.add(((g0.f) this.f12593d).f11372e);
        HashSet hashSet = null;
        for (g0.e eVar : ((g0.f) this.f12593d).f11421p0) {
            if (eVar instanceof g0.g) {
                arrayList.add(new h(eVar));
            } else {
                if (eVar.v()) {
                    if (eVar.f11366b == null) {
                        eVar.f11366b = new c(0, eVar);
                    }
                    if (hashSet == null) {
                        hashSet = new HashSet();
                    }
                    hashSet.add(eVar.f11366b);
                } else {
                    arrayList.add(eVar.f11370d);
                }
                if (eVar.w()) {
                    if (eVar.f11368c == null) {
                        eVar.f11368c = new c(1, eVar);
                    }
                    if (hashSet == null) {
                        hashSet = new HashSet();
                    }
                    hashSet.add(eVar.f11368c);
                } else {
                    arrayList.add(eVar.f11372e);
                }
                if (eVar instanceof g0.i) {
                    arrayList.add(new i(eVar));
                }
            }
        }
        if (hashSet != null) {
            arrayList.addAll(hashSet);
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((n) it.next()).f();
        }
        for (n nVar : arrayList) {
            if (nVar.f12624b != ((g0.f) this.f12593d)) {
                nVar.d();
            }
        }
        ArrayList arrayList2 = (ArrayList) this.f12596g;
        arrayList2.clear();
        g0.f fVar = (g0.f) this.f12592c;
        e(fVar.f11370d, 0, arrayList2);
        e(fVar.f11372e, 1, arrayList2);
        this.f12590a = false;
    }

    public final int d(g0.f fVar, int i6) {
        ArrayList arrayList;
        int i10;
        int i11;
        float f10;
        long j10;
        ArrayList arrayList2 = (ArrayList) this.f12596g;
        int size = arrayList2.size();
        int i12 = 0;
        long jMax = 0;
        long j11 = 0;
        while (i12 < size) {
            n nVar = ((k) arrayList2.get(i12)).f12613a;
            if (!(nVar instanceof c) ? !(i6 != 0 ? (nVar instanceof l) : (nVar instanceof j)) : ((c) nVar).f12628f != i6) {
                f fVar2 = (i6 == 0 ? fVar.f11370d : fVar.f11372e).f12630h;
                f fVar3 = (i6 == 0 ? fVar.f11370d : fVar.f11372e).f12631i;
                boolean zContains = nVar.f12630h.f12610l.contains(fVar2);
                f fVar4 = nVar.f12631i;
                boolean zContains2 = fVar4.f12610l.contains(fVar3);
                long j12 = nVar.j();
                f fVar5 = nVar.f12630h;
                if (zContains && zContains2) {
                    long jB = k.b(fVar5, j11);
                    long jA = k.a(fVar4, j11);
                    long j13 = jB - j12;
                    int i13 = fVar4.f12604f;
                    arrayList = arrayList2;
                    i10 = size;
                    i11 = i12;
                    if (j13 >= (-i13)) {
                        j13 += (long) i13;
                    }
                    long j14 = fVar5.f12604f;
                    long j15 = ((-jA) - j12) - j14;
                    if (j15 >= j14) {
                        j15 -= j14;
                    }
                    g0.e eVar = nVar.f12624b;
                    if (i6 == 0) {
                        f10 = eVar.f11369c0;
                    } else if (i6 == 1) {
                        f10 = eVar.f11371d0;
                    } else {
                        eVar.getClass();
                        f10 = -1.0f;
                    }
                    if (f10 > 0.0f) {
                        j10 = (long) ((j13 / (1.0f - f10)) + (j15 / f10));
                    } else {
                        j10 = 0;
                    }
                    float f11 = j10;
                    j11 = (((long) fVar5.f12604f) + ((((long) ((f11 * f10) + 0.5f)) + j12) + ((long) com.honeyspace.ui.common.parser.a.c(1.0f, f10, f11, 0.5f)))) - ((long) fVar4.f12604f);
                } else {
                    arrayList = arrayList2;
                    i10 = size;
                    i11 = i12;
                    if (zContains) {
                        j11 = Math.max(k.b(fVar5, fVar5.f12604f), ((long) fVar5.f12604f) + j12);
                    } else if (zContains2) {
                        j11 = Math.max(-k.a(fVar4, fVar4.f12604f), ((long) (-fVar4.f12604f)) + j12);
                    } else {
                        j11 = (nVar.j() + ((long) fVar5.f12604f)) - ((long) fVar4.f12604f);
                    }
                }
            } else {
                arrayList = arrayList2;
                i10 = size;
                i11 = i12;
            }
            jMax = Math.max(jMax, j11);
            i12 = i11 + 1;
            j11 = 0;
            arrayList2 = arrayList;
            size = i10;
        }
        return (int) jMax;
    }

    public final void e(n nVar, int i6, ArrayList arrayList) {
        f fVar;
        Iterator it = nVar.f12630h.f12609k.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            fVar = nVar.f12631i;
            if (!zHasNext) {
                break;
            }
            d dVar = (d) it.next();
            if (dVar instanceof f) {
                a((f) dVar, i6, 0, arrayList, null);
            } else if (dVar instanceof n) {
                a(((n) dVar).f12630h, i6, 0, arrayList, null);
            }
        }
        for (d dVar2 : fVar.f12609k) {
            if (dVar2 instanceof f) {
                a((f) dVar2, i6, 1, arrayList, null);
            } else if (dVar2 instanceof n) {
                a(((n) dVar2).f12631i, i6, 1, arrayList, null);
            }
        }
        if (i6 == 1) {
            for (d dVar3 : ((l) nVar).f12615k.f12609k) {
                if (dVar3 instanceof f) {
                    a((f) dVar3, i6, 2, arrayList, null);
                }
            }
        }
    }

    public final boolean f() {
        return bm.a.a((Context) this.f12592c) == 1 ? ((com.google.gson.internal.e) this.f12598i).f5717b : this.f12590a;
    }

    public final String g() {
        return bm.a.a((Context) this.f12592c) == 1 ? (String) ((com.google.gson.internal.e) this.f12598i).f5718c : (String) this.f12595f;
    }

    public final void h(g0.e eVar, int i6, int i10, int i11, int i12) {
        b bVar = (b) this.f12598i;
        bVar.f12578a = i6;
        bVar.f12579b = i11;
        bVar.f12580c = i10;
        bVar.f12581d = i12;
        ((androidx.constraintlayout.widget.e) this.f12597h).b(eVar, bVar);
        eVar.K(bVar.f12582e);
        eVar.H(bVar.f12583f);
        eVar.E = bVar.f12585h;
        int i13 = bVar.f12584g;
        eVar.Z = i13;
        eVar.E = i13 > 0;
    }

    public final void i() {
        a aVar;
        for (g0.e eVar : ((g0.f) this.f12592c).f11421p0) {
            if (!eVar.f11364a) {
                int[] iArr = eVar.f11392o0;
                boolean z2 = false;
                int i6 = iArr[0];
                int i10 = iArr[1];
                int i11 = eVar.f11395r;
                int i12 = eVar.f11396s;
                boolean z3 = i6 == 2 || (i6 == 3 && i11 == 1);
                if (i10 == 2 || (i10 == 3 && i12 == 1)) {
                    z2 = true;
                }
                g gVar = eVar.f11370d.f12627e;
                boolean z9 = gVar.f12608j;
                g gVar2 = eVar.f11372e.f12627e;
                boolean z10 = gVar2.f12608j;
                if (z9 && z10) {
                    h(eVar, 1, gVar.f12605g, 1, gVar2.f12605g);
                    eVar.f11364a = true;
                } else if (z9 && z2) {
                    h(eVar, 1, gVar.f12605g, 2, gVar2.f12605g);
                    if (i10 == 3) {
                        eVar.f11372e.f12627e.f12611m = eVar.i();
                    } else {
                        eVar.f11372e.f12627e.d(eVar.i());
                        eVar.f11364a = true;
                    }
                } else if (z10 && z3) {
                    h(eVar, 2, gVar.f12605g, 1, gVar2.f12605g);
                    if (i6 == 3) {
                        eVar.f11370d.f12627e.f12611m = eVar.o();
                    } else {
                        eVar.f11370d.f12627e.d(eVar.o());
                        eVar.f11364a = true;
                    }
                }
                if (eVar.f11364a && (aVar = eVar.f11372e.f12616l) != null) {
                    aVar.d(eVar.Z);
                }
            }
        }
    }

    public e(g0.f fVar) {
        this.f12590a = true;
        this.f12591b = true;
        this.f12594e = new ArrayList();
        this.f12595f = new ArrayList();
        this.f12597h = null;
        this.f12598i = new b();
        this.f12596g = new ArrayList();
        this.f12592c = fVar;
        this.f12593d = fVar;
    }
}
