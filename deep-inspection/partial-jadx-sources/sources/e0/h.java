package e0;

import java.util.Arrays;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class h extends c {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public i[] f9165f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public i[] f9166g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f9167h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final fe.g f9168i;

    public h(h0 h0Var) {
        super(h0Var);
        this.f9165f = new i[128];
        this.f9166g = new i[128];
        this.f9167h = 0;
        this.f9168i = new fe.g(this, this);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0057  */
    @Override // e0.c
    public final i d(boolean[] zArr) {
        int i6 = -1;
        for (int i10 = 0; i10 < this.f9167h; i10++) {
            i[] iVarArr = this.f9165f;
            i iVar = iVarArr[i10];
            if (!zArr[iVar.f9170h]) {
                fe.g gVar = this.f9168i;
                gVar.f11185h = iVar;
                boolean z2 = true;
                int i11 = 8;
                if (i6 == -1) {
                    while (true) {
                        if (i11 >= 0) {
                            float f10 = ((i) gVar.f11185h).f9176n[i11];
                            if (f10 <= 0.0f) {
                                if (f10 < 0.0f) {
                                    break;
                                }
                                i11--;
                            }
                        }
                        z2 = false;
                        break;
                    }
                    if (z2) {
                        i6 = i10;
                    }
                } else {
                    i iVar2 = iVarArr[i6];
                    while (true) {
                        if (i11 >= 0) {
                            float f11 = iVar2.f9176n[i11];
                            float f12 = ((i) gVar.f11185h).f9176n[i11];
                            if (f12 != f11) {
                                if (f12 < f11) {
                                    break;
                                }
                                break;
                            }
                            i11--;
                        }
                        z2 = false;
                        break;
                    }
                    if (z2) {
                        i6 = i10;
                    }
                }
            }
        }
        if (i6 == -1) {
            return null;
        }
        return this.f9165f[i6];
    }

    @Override // e0.c
    public final boolean e() {
        return this.f9167h == 0;
    }

    @Override // e0.c
    public final void i(d dVar, c cVar, boolean z2) {
        boolean z3;
        i iVar = cVar.f9138a;
        if (iVar == null) {
            return;
        }
        b bVar = cVar.f9141d;
        int iD = bVar.d();
        for (int i6 = 0; i6 < iD; i6++) {
            i iVarE = bVar.e(i6);
            float fI = bVar.i(i6);
            fe.g gVar = this.f9168i;
            gVar.f11185h = iVarE;
            boolean z9 = iVarE.f9169e;
            float[] fArr = iVar.f9176n;
            if (z9) {
                boolean z10 = true;
                for (int i10 = 0; i10 < 9; i10++) {
                    float[] fArr2 = ((i) gVar.f11185h).f9176n;
                    float f10 = (fArr[i10] * fI) + fArr2[i10];
                    fArr2[i10] = f10;
                    if (Math.abs(f10) < 1.0E-4f) {
                        ((i) gVar.f11185h).f9176n[i10] = 0.0f;
                    } else {
                        z10 = false;
                    }
                }
                if (z10) {
                    ((h) gVar.f11187j).k((i) gVar.f11185h);
                }
                z3 = false;
            } else {
                for (int i11 = 0; i11 < 9; i11++) {
                    float f11 = fArr[i11];
                    if (f11 != 0.0f) {
                        float f12 = f11 * fI;
                        if (Math.abs(f12) < 1.0E-4f) {
                            f12 = 0.0f;
                        }
                        ((i) gVar.f11185h).f9176n[i11] = f12;
                    } else {
                        ((i) gVar.f11185h).f9176n[i11] = 0.0f;
                    }
                }
                z3 = true;
            }
            if (z3) {
                j(iVarE);
            }
            this.f9139b = (cVar.f9139b * fI) + this.f9139b;
        }
        k(iVar);
    }

    public final void j(i iVar) {
        int i6;
        int i10 = this.f9167h + 1;
        i[] iVarArr = this.f9165f;
        if (i10 > iVarArr.length) {
            i[] iVarArr2 = (i[]) Arrays.copyOf(iVarArr, iVarArr.length * 2);
            this.f9165f = iVarArr2;
            this.f9166g = (i[]) Arrays.copyOf(iVarArr2, iVarArr2.length * 2);
        }
        i[] iVarArr3 = this.f9165f;
        int i11 = this.f9167h;
        iVarArr3[i11] = iVar;
        int i12 = i11 + 1;
        this.f9167h = i12;
        if (i12 > 1 && iVarArr3[i12 - 1].f9170h > iVar.f9170h) {
            int i13 = 0;
            int i14 = 0;
            while (true) {
                i6 = this.f9167h;
                if (i14 >= i6) {
                    break;
                }
                this.f9166g[i14] = this.f9165f[i14];
                i14++;
            }
            Arrays.sort(this.f9166g, 0, i6, new g(i13, this));
            while (i13 < this.f9167h) {
                this.f9165f[i13] = this.f9166g[i13];
                i13++;
            }
        }
        iVar.f9169e = true;
        iVar.a(this);
    }

    public final void k(i iVar) {
        int i6 = 0;
        while (i6 < this.f9167h) {
            if (this.f9165f[i6] == iVar) {
                while (true) {
                    int i10 = this.f9167h;
                    if (i6 >= i10 - 1) {
                        this.f9167h = i10 - 1;
                        iVar.f9169e = false;
                        return;
                    } else {
                        i[] iVarArr = this.f9165f;
                        int i11 = i6 + 1;
                        iVarArr[i6] = iVarArr[i11];
                        i6 = i11;
                    }
                }
            } else {
                i6++;
            }
        }
    }

    @Override // e0.c
    public final String toString() {
        String str = " goal -> (" + this.f9139b + ") : ";
        for (int i6 = 0; i6 < this.f9167h; i6++) {
            i iVar = this.f9165f[i6];
            fe.g gVar = this.f9168i;
            gVar.f11185h = iVar;
            str = str + gVar + " ";
        }
        return str;
    }
}
