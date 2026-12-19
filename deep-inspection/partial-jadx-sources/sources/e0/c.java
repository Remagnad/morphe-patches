package e0;

import java.util.ArrayList;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b f9141d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public i f9138a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f9139b = 0.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f9140c = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f9142e = false;

    public c(h0 h0Var) {
        this.f9141d = new a(this, h0Var);
    }

    public final void a(d dVar, int i6) {
        this.f9141d.c(dVar.j(i6), 1.0f);
        this.f9141d.c(dVar.j(i6), -1.0f);
    }

    public final void b(i iVar, i iVar2, i iVar3, int i6) {
        boolean z2 = false;
        if (i6 != 0) {
            if (i6 < 0) {
                i6 *= -1;
                z2 = true;
            }
            this.f9139b = i6;
        }
        if (z2) {
            this.f9141d.c(iVar, 1.0f);
            this.f9141d.c(iVar2, -1.0f);
            this.f9141d.c(iVar3, -1.0f);
        } else {
            this.f9141d.c(iVar, -1.0f);
            this.f9141d.c(iVar2, 1.0f);
            this.f9141d.c(iVar3, 1.0f);
        }
    }

    public final void c(i iVar, i iVar2, i iVar3, int i6) {
        boolean z2 = false;
        if (i6 != 0) {
            if (i6 < 0) {
                i6 *= -1;
                z2 = true;
            }
            this.f9139b = i6;
        }
        if (z2) {
            this.f9141d.c(iVar, 1.0f);
            this.f9141d.c(iVar2, -1.0f);
            this.f9141d.c(iVar3, 1.0f);
        } else {
            this.f9141d.c(iVar, -1.0f);
            this.f9141d.c(iVar2, 1.0f);
            this.f9141d.c(iVar3, -1.0f);
        }
    }

    public i d(boolean[] zArr) {
        return f(zArr, null);
    }

    public boolean e() {
        return this.f9138a == null && this.f9139b == 0.0f && this.f9141d.d() == 0;
    }

    public final i f(boolean[] zArr, i iVar) {
        int i6;
        int iD = this.f9141d.d();
        i iVar2 = null;
        float f10 = 0.0f;
        for (int i10 = 0; i10 < iD; i10++) {
            float fI = this.f9141d.i(i10);
            if (fI < 0.0f) {
                i iVarE = this.f9141d.e(i10);
                if ((zArr == null || !zArr[iVarE.f9170h]) && iVarE != iVar && (((i6 = iVarE.f9180r) == 3 || i6 == 4) && fI < f10)) {
                    f10 = fI;
                    iVar2 = iVarE;
                }
            }
        }
        return iVar2;
    }

    public final void g(i iVar) {
        i iVar2 = this.f9138a;
        if (iVar2 != null) {
            this.f9141d.c(iVar2, -1.0f);
            this.f9138a.f9171i = -1;
            this.f9138a = null;
        }
        float f10 = this.f9141d.f(iVar, true) * (-1.0f);
        this.f9138a = iVar;
        if (f10 == 1.0f) {
            return;
        }
        this.f9139b /= f10;
        this.f9141d.k(f10);
    }

    public final void h(d dVar, i iVar, boolean z2) {
        if (iVar == null || !iVar.f9174l) {
            return;
        }
        float fA = this.f9141d.a(iVar);
        this.f9139b = (iVar.f9173k * fA) + this.f9139b;
        this.f9141d.f(iVar, z2);
        if (z2) {
            iVar.b(this);
        }
        if (this.f9141d.d() == 0) {
            this.f9142e = true;
            dVar.f9145a = true;
        }
    }

    public void i(d dVar, c cVar, boolean z2) {
        float fJ = this.f9141d.j(cVar, z2);
        this.f9139b = (cVar.f9139b * fJ) + this.f9139b;
        if (z2) {
            cVar.f9138a.b(this);
        }
        if (this.f9138a == null || this.f9141d.d() != 0) {
            return;
        }
        this.f9142e = true;
        dVar.f9145a = true;
    }

    public String toString() {
        boolean z2;
        String strJ = com.honeyspace.ui.common.parser.a.j(this.f9138a == null ? "0" : "" + this.f9138a, " = ");
        if (this.f9139b != 0.0f) {
            StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(strJ);
            sbO.append(this.f9139b);
            strJ = sbO.toString();
            z2 = true;
        } else {
            z2 = false;
        }
        int iD = this.f9141d.d();
        for (int i6 = 0; i6 < iD; i6++) {
            i iVarE = this.f9141d.e(i6);
            if (iVarE != null) {
                float fI = this.f9141d.i(i6);
                if (fI != 0.0f) {
                    String string = iVarE.toString();
                    if (z2) {
                        if (fI > 0.0f) {
                            strJ = com.honeyspace.ui.common.parser.a.j(strJ, " + ");
                        } else {
                            strJ = com.honeyspace.ui.common.parser.a.j(strJ, " - ");
                            fI *= -1.0f;
                        }
                    } else if (fI < 0.0f) {
                        strJ = com.honeyspace.ui.common.parser.a.j(strJ, "- ");
                        fI *= -1.0f;
                    }
                    strJ = fI == 1.0f ? com.honeyspace.ui.common.parser.a.j(strJ, string) : strJ + fI + " " + string;
                    z2 = true;
                }
            }
        }
        return !z2 ? com.honeyspace.ui.common.parser.a.j(strJ, "0.0") : strJ;
    }
}
