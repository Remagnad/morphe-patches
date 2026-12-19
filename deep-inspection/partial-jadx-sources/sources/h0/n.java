package h0;

/* JADX INFO: loaded from: classes.dex */
public abstract class n implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f12623a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public g0.e f12624b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public k f12625c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f12626d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f12627e = new g(this);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f12628f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f12629g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final f f12630h = new f(this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final f f12631i = new f(this);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f12632j = 1;

    public n(g0.e eVar) {
        this.f12624b = eVar;
    }

    public static void b(f fVar, f fVar2, int i6) {
        fVar.f12610l.add(fVar2);
        fVar.f12604f = i6;
        fVar2.f12609k.add(fVar);
    }

    public static f h(g0.d dVar) {
        g0.d dVar2 = dVar.f11360f;
        if (dVar2 == null) {
            return null;
        }
        int iOrdinal = dVar2.f11359e.ordinal();
        g0.e eVar = dVar2.f11358d;
        if (iOrdinal == 1) {
            return eVar.f11370d.f12630h;
        }
        if (iOrdinal == 2) {
            return eVar.f11372e.f12630h;
        }
        if (iOrdinal == 3) {
            return eVar.f11370d.f12631i;
        }
        if (iOrdinal == 4) {
            return eVar.f11372e.f12631i;
        }
        if (iOrdinal != 5) {
            return null;
        }
        return eVar.f11372e.f12615k;
    }

    public static f i(g0.d dVar, int i6) {
        g0.d dVar2 = dVar.f11360f;
        if (dVar2 == null) {
            return null;
        }
        g0.e eVar = dVar2.f11358d;
        n nVar = i6 == 0 ? eVar.f11370d : eVar.f11372e;
        int iOrdinal = dVar2.f11359e.ordinal();
        if (iOrdinal == 1 || iOrdinal == 2) {
            return nVar.f12630h;
        }
        if (iOrdinal == 3 || iOrdinal == 4) {
            return nVar.f12631i;
        }
        return null;
    }

    public final void c(f fVar, f fVar2, int i6, g gVar) {
        fVar.f12610l.add(fVar2);
        fVar.f12610l.add(this.f12627e);
        fVar.f12606h = i6;
        fVar.f12607i = gVar;
        fVar2.f12609k.add(fVar);
        gVar.f12609k.add(fVar);
    }

    public abstract void d();

    public abstract void e();

    public abstract void f();

    public final int g(int i6, int i10) {
        int iMax;
        if (i10 == 0) {
            g0.e eVar = this.f12624b;
            int i11 = eVar.f11399v;
            iMax = Math.max(eVar.f11398u, i6);
            if (i11 > 0) {
                iMax = Math.min(i11, i6);
            }
            if (iMax == i6) {
                return i6;
            }
        } else {
            g0.e eVar2 = this.f12624b;
            int i12 = eVar2.f11401y;
            iMax = Math.max(eVar2.f11400x, i6);
            if (i12 > 0) {
                iMax = Math.min(i12, i6);
            }
            if (iMax == i6) {
                return i6;
            }
        }
        return iMax;
    }

    public long j() {
        g gVar = this.f12627e;
        if (gVar.f12608j) {
            return gVar.f12605g;
        }
        return 0L;
    }

    public abstract boolean k();

    /* JADX WARN: Code duplicated, block: B:28:0x0054 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:29:0x0056  */
    /* JADX WARN: Code duplicated, block: B:32:0x005e  */
    /* JADX WARN: Code duplicated, block: B:34:0x0062  */
    /* JADX WARN: Code duplicated, block: B:35:0x0069  */
    public final void l(g0.d dVar, g0.d dVar2, int i6) {
        g gVar;
        float f10;
        int i10;
        f fVarH = h(dVar);
        f fVarH2 = h(dVar2);
        if (fVarH.f12608j && fVarH2.f12608j) {
            int iD = dVar.d() + fVarH.f12605g;
            int iD2 = fVarH2.f12605g - dVar2.d();
            int i11 = iD2 - iD;
            g gVar2 = this.f12627e;
            if (!gVar2.f12608j && this.f12626d == 3) {
                int i12 = this.f12623a;
                if (i12 == 0) {
                    gVar2.d(g(i11, i6));
                } else if (i12 == 1) {
                    gVar2.d(Math.min(g(gVar2.f12611m, i6), i11));
                } else if (i12 == 2) {
                    g0.e eVar = this.f12624b;
                    g0.e eVar2 = eVar.S;
                    if (eVar2 != null) {
                        g gVar3 = (i6 == 0 ? eVar2.f11370d : eVar2.f11372e).f12627e;
                        if (gVar3.f12608j) {
                            gVar2.d(g((int) ((gVar3.f12605g * (i6 == 0 ? eVar.w : eVar.f11402z)) + 0.5f), i6));
                        }
                    }
                } else if (i12 == 3) {
                    g0.e eVar3 = this.f12624b;
                    n nVar = eVar3.f11370d;
                    if (nVar.f12626d == 3 && nVar.f12623a == 3) {
                        l lVar = eVar3.f11372e;
                        if (lVar.f12626d != 3 || lVar.f12623a != 3) {
                            if (i6 == 0) {
                                nVar = eVar3.f11372e;
                            }
                            gVar = nVar.f12627e;
                            if (gVar.f12608j) {
                                f10 = eVar3.V;
                                if (i6 == 1) {
                                    i10 = (int) ((gVar.f12605g / f10) + 0.5f);
                                } else {
                                    i10 = (int) ((f10 * gVar.f12605g) + 0.5f);
                                }
                                gVar2.d(i10);
                            }
                        }
                    } else {
                        if (i6 == 0) {
                            nVar = eVar3.f11372e;
                        }
                        gVar = nVar.f12627e;
                        if (gVar.f12608j) {
                            f10 = eVar3.V;
                            if (i6 == 1) {
                                i10 = (int) ((gVar.f12605g / f10) + 0.5f);
                            } else {
                                i10 = (int) ((f10 * gVar.f12605g) + 0.5f);
                            }
                            gVar2.d(i10);
                        }
                    }
                }
            }
            if (gVar2.f12608j) {
                int i13 = gVar2.f12605g;
                f fVar = this.f12631i;
                f fVar2 = this.f12630h;
                if (i13 == i11) {
                    fVar2.d(iD);
                    fVar.d(iD2);
                    return;
                }
                g0.e eVar4 = this.f12624b;
                float f11 = i6 == 0 ? eVar4.f11369c0 : eVar4.f11371d0;
                if (fVarH == fVarH2) {
                    iD = fVarH.f12605g;
                    iD2 = fVarH2.f12605g;
                    f11 = 0.5f;
                }
                fVar2.d((int) ((((iD2 - iD) - i13) * f11) + iD + 0.5f));
                fVar.d(fVar2.f12605g + gVar2.f12605g);
            }
        }
    }
}
