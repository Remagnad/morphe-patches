package h0;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class c extends n {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f12588k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12589l;

    public c(int i6, g0.e eVar) {
        super(eVar);
        this.f12588k = new ArrayList();
        this.f12628f = i6;
        g0.e eVar2 = this.f12624b;
        g0.e eVarK = eVar2.k(i6);
        while (eVarK != null) {
            eVar2 = eVarK;
            eVarK = eVarK.k(this.f12628f);
        }
        this.f12624b = eVar2;
        int i10 = this.f12628f;
        n nVar = i10 == 0 ? eVar2.f11370d : i10 == 1 ? eVar2.f11372e : null;
        ArrayList<n> arrayList = this.f12588k;
        arrayList.add(nVar);
        g0.e eVarJ = eVar2.j(this.f12628f);
        while (eVarJ != null) {
            int i11 = this.f12628f;
            arrayList.add(i11 == 0 ? eVarJ.f11370d : i11 == 1 ? eVarJ.f11372e : null);
            eVarJ = eVarJ.j(this.f12628f);
        }
        for (n nVar2 : arrayList) {
            int i12 = this.f12628f;
            if (i12 == 0) {
                nVar2.f12624b.f11366b = this;
            } else if (i12 == 1) {
                nVar2.f12624b.f11368c = this;
            }
        }
        if ((this.f12628f == 0 && ((g0.f) this.f12624b.S).f11407u0) && arrayList.size() > 1) {
            this.f12624b = ((n) arrayList.get(arrayList.size() - 1)).f12624b;
        }
        this.f12589l = this.f12628f == 0 ? this.f12624b.f11378h0 : this.f12624b.f11380i0;
    }

    /* JADX WARN: Code duplicated, block: B:114:0x01a1  */
    /* JADX WARN: Code duplicated, block: B:295:0x00e5 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:64:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:65:0x00da  */
    /* JADX WARN: Code duplicated, block: B:67:0x00dd A[ADDED_TO_REGION] */
    @Override // h0.d
    public final void a(d dVar) {
        int i6;
        int i10;
        ArrayList arrayList;
        int i11;
        int i12;
        int i13;
        int i14;
        float f10;
        int i15;
        boolean z2;
        ArrayList arrayList2;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int i23;
        float f11;
        f fVar = this.f12630h;
        if (fVar.f12608j) {
            f fVar2 = this.f12631i;
            if (fVar2.f12608j) {
                g0.e eVar = this.f12624b.S;
                boolean z3 = eVar instanceof g0.f ? ((g0.f) eVar).f11407u0 : false;
                int i24 = fVar2.f12605g - fVar.f12605g;
                ArrayList arrayList3 = this.f12588k;
                int size = arrayList3.size();
                int i25 = 0;
                while (true) {
                    i6 = -1;
                    i10 = 8;
                    if (i25 >= size) {
                        i25 = -1;
                        break;
                    } else if (((n) arrayList3.get(i25)).f12624b.f0 != 8) {
                        break;
                    } else {
                        i25++;
                    }
                }
                int i26 = size - 1;
                for (int i27 = i26; i27 >= 0; i27--) {
                    if (((n) arrayList3.get(i27)).f12624b.f0 != 8) {
                        i6 = i27;
                        break;
                    }
                }
                int i28 = 0;
                while (true) {
                    if (i28 >= 2) {
                        arrayList = arrayList3;
                        i11 = i25;
                        i12 = 0;
                        i13 = 0;
                        i14 = 0;
                        f10 = 0.0f;
                        break;
                    }
                    i14 = 0;
                    int i29 = 0;
                    int i30 = 0;
                    int i31 = 0;
                    f10 = 0.0f;
                    while (i29 < size) {
                        n nVar = (n) arrayList3.get(i29);
                        g0.e eVar2 = nVar.f12624b;
                        ArrayList arrayList4 = arrayList3;
                        if (eVar2.f0 == i10) {
                            i22 = i25;
                        } else {
                            i31++;
                            if (i29 > 0 && i29 >= i25) {
                                i14 += nVar.f12630h.f12604f;
                            }
                            g gVar = nVar.f12627e;
                            int i32 = gVar.f12605g;
                            i22 = i25;
                            boolean z9 = nVar.f12626d != 3;
                            if (z9) {
                                int i33 = this.f12628f;
                                if (i33 == 0 && !eVar2.f11370d.f12627e.f12608j) {
                                    return;
                                }
                                if (i33 == 1 && !eVar2.f11372e.f12627e.f12608j) {
                                    return;
                                }
                            } else {
                                if (nVar.f12623a == 1 && i28 == 0) {
                                    i23 = gVar.f12611m;
                                    i30++;
                                } else {
                                    if (gVar.f12608j) {
                                        i23 = i32;
                                    }
                                    if (z9) {
                                        i14 += i23;
                                    } else {
                                        i30++;
                                        f11 = eVar2.f11382j0[this.f12628f];
                                        if (f11 >= 0.0f) {
                                            f10 += f11;
                                        }
                                    }
                                    if (i29 >= i26 && i29 < i6) {
                                        i14 += -nVar.f12631i.f12604f;
                                    }
                                }
                                z9 = true;
                                if (z9) {
                                    i30++;
                                    f11 = eVar2.f11382j0[this.f12628f];
                                    if (f11 >= 0.0f) {
                                        f10 += f11;
                                    }
                                } else {
                                    i14 += i23;
                                }
                                if (i29 >= i26) {
                                }
                            }
                            i23 = i32;
                            if (z9) {
                                i30++;
                                f11 = eVar2.f11382j0[this.f12628f];
                                if (f11 >= 0.0f) {
                                    f10 += f11;
                                }
                            } else {
                                i14 += i23;
                            }
                            if (i29 >= i26) {
                            }
                        }
                        i29++;
                        arrayList3 = arrayList4;
                        i25 = i22;
                        i10 = 8;
                    }
                    arrayList = arrayList3;
                    i11 = i25;
                    if (i14 < i24 || i30 == 0) {
                        i12 = i30;
                        i13 = i31;
                        break;
                    } else {
                        i28++;
                        arrayList3 = arrayList;
                        i25 = i11;
                        i10 = 8;
                    }
                }
                int i34 = fVar.f12605g;
                if (z3) {
                    i34 = fVar2.f12605g;
                }
                if (i14 > i24) {
                    int i35 = (int) (((i14 - i24) / 2.0f) + 0.5f);
                    i34 = z3 ? i34 + i35 : i34 - i35;
                }
                if (i12 > 0) {
                    float f12 = i24 - i14;
                    int i36 = (int) ((f12 / i12) + 0.5f);
                    int i37 = 0;
                    int i38 = 0;
                    while (i37 < size) {
                        ArrayList arrayList5 = arrayList;
                        n nVar2 = (n) arrayList5.get(i37);
                        int i39 = i36;
                        g0.e eVar3 = nVar2.f12624b;
                        int i40 = i14;
                        int i41 = i34;
                        if (eVar3.f0 != 8 && nVar2.f12626d == 3) {
                            g gVar2 = nVar2.f12627e;
                            if (gVar2.f12608j) {
                                z3 = z3;
                            } else {
                                int i42 = f10 > 0.0f ? (int) (((eVar3.f11382j0[this.f12628f] * f12) / f10) + 0.5f) : i39;
                                if (this.f12628f == 0) {
                                    i20 = eVar3.f11399v;
                                    i21 = eVar3.f11398u;
                                } else {
                                    i20 = eVar3.f11401y;
                                    i21 = eVar3.f11400x;
                                }
                                int iMax = Math.max(i21, nVar2.f12623a == 1 ? Math.min(i42, gVar2.f12611m) : i42);
                                if (i20 > 0) {
                                    iMax = Math.min(i20, iMax);
                                }
                                if (iMax != i42) {
                                    i38++;
                                    i42 = iMax;
                                }
                                gVar2.d(i42);
                            }
                        } else {
                            z3 = z3;
                        }
                        i37++;
                        i36 = i39;
                        i14 = i40;
                        i34 = i41;
                        z3 = z3;
                        f12 = f12;
                        arrayList = arrayList5;
                    }
                    i15 = i34;
                    z2 = z3;
                    arrayList2 = arrayList;
                    int i43 = i14;
                    if (i38 > 0) {
                        i12 -= i38;
                        int i44 = 0;
                        int i45 = 0;
                        while (i44 < size) {
                            n nVar3 = (n) arrayList2.get(i44);
                            if (nVar3.f12624b.f0 == 8) {
                                i19 = i11;
                            } else {
                                i19 = i11;
                                if (i44 > 0 && i44 >= i19) {
                                    i45 += nVar3.f12630h.f12604f;
                                }
                                i45 += nVar3.f12627e.f12605g;
                                if (i44 < i26 && i44 < i6) {
                                    i45 += -nVar3.f12631i.f12604f;
                                }
                            }
                            i44++;
                            i11 = i19;
                        }
                        i16 = i11;
                        i14 = i45;
                    } else {
                        i16 = i11;
                        i14 = i43;
                    }
                    i18 = 2;
                    if (this.f12589l == 2 && i38 == 0) {
                        i17 = 0;
                        this.f12589l = 0;
                    } else {
                        i17 = 0;
                    }
                } else {
                    i15 = i34;
                    z2 = z3;
                    arrayList2 = arrayList;
                    i16 = i11;
                    i17 = 0;
                    i18 = 2;
                }
                if (i14 > i24) {
                    this.f12589l = i18;
                }
                if (i13 > 0 && i12 == 0 && i16 == i6) {
                    this.f12589l = i18;
                }
                int i46 = this.f12589l;
                if (i46 == 1) {
                    int i47 = i13 > 1 ? (i24 - i14) / (i13 - 1) : i13 == 1 ? (i24 - i14) / 2 : i17;
                    if (i12 > 0) {
                        i47 = i17;
                    }
                    int i48 = i15;
                    for (int i49 = i17; i49 < size; i49++) {
                        n nVar4 = (n) arrayList2.get(z2 ? size - (i49 + 1) : i49);
                        int i50 = nVar4.f12624b.f0;
                        f fVar3 = nVar4.f12631i;
                        f fVar4 = nVar4.f12630h;
                        if (i50 == 8) {
                            fVar4.d(i48);
                            fVar3.d(i48);
                        } else {
                            if (i49 > 0) {
                                i48 = z2 ? i48 - i47 : i48 + i47;
                            }
                            if (i49 > 0 && i49 >= i16) {
                                i48 = z2 ? i48 - fVar4.f12604f : i48 + fVar4.f12604f;
                            }
                            if (z2) {
                                fVar3.d(i48);
                            } else {
                                fVar4.d(i48);
                            }
                            g gVar3 = nVar4.f12627e;
                            int i51 = gVar3.f12605g;
                            if (nVar4.f12626d == 3 && nVar4.f12623a == 1) {
                                i51 = gVar3.f12611m;
                            }
                            i48 = z2 ? i48 - i51 : i48 + i51;
                            if (z2) {
                                fVar4.d(i48);
                            } else {
                                fVar3.d(i48);
                            }
                            nVar4.f12629g = true;
                            if (i49 < i26 && i49 < i6) {
                                i48 = z2 ? i48 - (-fVar3.f12604f) : i48 + (-fVar3.f12604f);
                            }
                        }
                    }
                    return;
                }
                if (i46 == 0) {
                    int i52 = (i24 - i14) / (i13 + 1);
                    if (i12 > 0) {
                        i52 = i17;
                    }
                    int i53 = i15;
                    for (int i54 = i17; i54 < size; i54++) {
                        n nVar5 = (n) arrayList2.get(z2 ? size - (i54 + 1) : i54);
                        int i55 = nVar5.f12624b.f0;
                        f fVar5 = nVar5.f12631i;
                        f fVar6 = nVar5.f12630h;
                        if (i55 == 8) {
                            fVar6.d(i53);
                            fVar5.d(i53);
                        } else {
                            int i56 = z2 ? i53 - i52 : i53 + i52;
                            if (i54 > 0 && i54 >= i16) {
                                i56 = z2 ? i56 - fVar6.f12604f : i56 + fVar6.f12604f;
                            }
                            if (z2) {
                                fVar5.d(i56);
                            } else {
                                fVar6.d(i56);
                            }
                            g gVar4 = nVar5.f12627e;
                            int iMin = gVar4.f12605g;
                            if (nVar5.f12626d == 3 && nVar5.f12623a == 1) {
                                iMin = Math.min(iMin, gVar4.f12611m);
                            }
                            i53 = z2 ? i56 - iMin : i56 + iMin;
                            if (z2) {
                                fVar6.d(i53);
                            } else {
                                fVar5.d(i53);
                            }
                            if (i54 < i26 && i54 < i6) {
                                i53 = z2 ? i53 - (-fVar5.f12604f) : i53 + (-fVar5.f12604f);
                            }
                        }
                    }
                    return;
                }
                if (i46 == 2) {
                    int i57 = this.f12628f;
                    g0.e eVar4 = this.f12624b;
                    float f13 = i57 == 0 ? eVar4.f11369c0 : eVar4.f11371d0;
                    if (z2) {
                        f13 = 1.0f - f13;
                    }
                    int i58 = (int) (((i24 - i14) * f13) + 0.5f);
                    if (i58 < 0 || i12 > 0) {
                        i58 = i17;
                    }
                    int i59 = z2 ? i15 - i58 : i15 + i58;
                    for (int i60 = i17; i60 < size; i60++) {
                        n nVar6 = (n) arrayList2.get(z2 ? size - (i60 + 1) : i60);
                        int i61 = nVar6.f12624b.f0;
                        f fVar7 = nVar6.f12631i;
                        f fVar8 = nVar6.f12630h;
                        if (i61 == 8) {
                            fVar8.d(i59);
                            fVar7.d(i59);
                        } else {
                            if (i60 > 0 && i60 >= i16) {
                                i59 = z2 ? i59 - fVar8.f12604f : i59 + fVar8.f12604f;
                            }
                            if (z2) {
                                fVar7.d(i59);
                            } else {
                                fVar8.d(i59);
                            }
                            g gVar5 = nVar6.f12627e;
                            int i62 = gVar5.f12605g;
                            if (nVar6.f12626d == 3 && nVar6.f12623a == 1) {
                                i62 = gVar5.f12611m;
                            }
                            i59 = z2 ? i59 - i62 : i59 + i62;
                            if (z2) {
                                fVar8.d(i59);
                            } else {
                                fVar7.d(i59);
                            }
                            if (i60 < i26 && i60 < i6) {
                                i59 = z2 ? i59 - (-fVar7.f12604f) : i59 + (-fVar7.f12604f);
                            }
                        }
                    }
                }
            }
        }
    }

    @Override // h0.n
    public final void d() {
        ArrayList arrayList = this.f12588k;
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((n) it.next()).d();
        }
        int size = arrayList.size();
        if (size < 1) {
            return;
        }
        g0.e eVar = ((n) arrayList.get(0)).f12624b;
        g0.e eVar2 = ((n) arrayList.get(size - 1)).f12624b;
        int i6 = this.f12628f;
        f fVar = this.f12631i;
        f fVar2 = this.f12630h;
        if (i6 == 0) {
            g0.d dVar = eVar.H;
            g0.d dVar2 = eVar2.J;
            f fVarI = n.i(dVar, 0);
            int iD = dVar.d();
            g0.e eVarM = m();
            if (eVarM != null) {
                iD = eVarM.H.d();
            }
            if (fVarI != null) {
                n.b(fVar2, fVarI, iD);
            }
            f fVarI2 = n.i(dVar2, 0);
            int iD2 = dVar2.d();
            g0.e eVarN = n();
            if (eVarN != null) {
                iD2 = eVarN.J.d();
            }
            if (fVarI2 != null) {
                n.b(fVar, fVarI2, -iD2);
            }
        } else {
            g0.d dVar3 = eVar.I;
            g0.d dVar4 = eVar2.K;
            f fVarI3 = n.i(dVar3, 1);
            int iD3 = dVar3.d();
            g0.e eVarM2 = m();
            if (eVarM2 != null) {
                iD3 = eVarM2.I.d();
            }
            if (fVarI3 != null) {
                n.b(fVar2, fVarI3, iD3);
            }
            f fVarI4 = n.i(dVar4, 1);
            int iD4 = dVar4.d();
            g0.e eVarN2 = n();
            if (eVarN2 != null) {
                iD4 = eVarN2.K.d();
            }
            if (fVarI4 != null) {
                n.b(fVar, fVarI4, -iD4);
            }
        }
        fVar2.f12599a = this;
        fVar.f12599a = this;
    }

    @Override // h0.n
    public final void e() {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f12588k;
            if (i6 >= arrayList.size()) {
                return;
            }
            ((n) arrayList.get(i6)).e();
            i6++;
        }
    }

    @Override // h0.n
    public final void f() {
        this.f12625c = null;
        Iterator it = this.f12588k.iterator();
        while (it.hasNext()) {
            ((n) it.next()).f();
        }
    }

    @Override // h0.n
    public final long j() {
        ArrayList arrayList = this.f12588k;
        int size = arrayList.size();
        long j10 = 0;
        for (int i6 = 0; i6 < size; i6++) {
            n nVar = (n) arrayList.get(i6);
            j10 = ((long) nVar.f12631i.f12604f) + nVar.j() + j10 + ((long) nVar.f12630h.f12604f);
        }
        return j10;
    }

    @Override // h0.n
    public final boolean k() {
        ArrayList arrayList = this.f12588k;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (!((n) arrayList.get(i6)).k()) {
                return false;
            }
        }
        return true;
    }

    public final g0.e m() {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f12588k;
            if (i6 >= arrayList.size()) {
                return null;
            }
            g0.e eVar = ((n) arrayList.get(i6)).f12624b;
            if (eVar.f0 != 8) {
                return eVar;
            }
            i6++;
        }
    }

    public final g0.e n() {
        ArrayList arrayList = this.f12588k;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            g0.e eVar = ((n) arrayList.get(size)).f12624b;
            if (eVar.f0 != 8) {
                return eVar;
            }
        }
        return null;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("ChainRun ");
        sb2.append(this.f12628f == 0 ? "horizontal : " : "vertical : ");
        for (n nVar : this.f12588k) {
            sb2.append("<");
            sb2.append(nVar);
            sb2.append("> ");
        }
        return sb2.toString();
    }
}
