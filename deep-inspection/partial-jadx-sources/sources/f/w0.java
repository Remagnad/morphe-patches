package f;

import androidx.appcompat.widget.ActionMenuView;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import java.util.ArrayList;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class w0 implements k.y {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f10119e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f10120h;

    public w0(ln.c cVar, ln.f fVar) {
        gi.k.m(cVar, "configuration");
        gi.k.m(fVar, "reader");
        this.f10120h = fVar;
        this.f10119e = cVar.f17322c;
    }

    public final kn.j a() {
        byte b3;
        byte b10;
        ln.f fVar = (ln.f) this.f10120h;
        if (!fVar.f()) {
            ln.f.d(fVar, "Can't begin reading value from here");
            throw null;
        }
        byte b11 = fVar.f17332b;
        boolean z2 = false;
        if (b11 == 0) {
            return c(false);
        }
        if (b11 == 1) {
            return c(true);
        }
        if (b11 != 6) {
            if (b11 != 8) {
                if (b11 != 10) {
                    ln.f.d(fVar, "Can't begin reading element, unexpected token");
                    throw null;
                }
                kn.o oVar = kn.o.INSTANCE;
                fVar.g();
                return oVar;
            }
            if (b11 != 8) {
                fVar.c(fVar.f17333c, "Expected start of the array");
                throw null;
            }
            fVar.g();
            boolean z3 = fVar.f17332b != 4;
            int i6 = fVar.f17331a;
            if (!z3) {
                fVar.c(i6, "Unexpected leading comma");
                throw null;
            }
            ArrayList arrayList = new ArrayList();
            do {
                boolean z9 = false;
                while (true) {
                    if (!fVar.f()) {
                        boolean z10 = !z9;
                        int i10 = fVar.f17331a;
                        if (z10) {
                            fVar.g();
                            return new kn.d(arrayList);
                        }
                        fVar.c(i10, "Unexpected trailing comma");
                        throw null;
                    }
                    arrayList.add(a());
                    b10 = fVar.f17332b;
                    if (b10 != 4) {
                        break;
                    }
                    fVar.g();
                    z9 = true;
                }
            } while (b10 == 9);
            fVar.c(fVar.f17333c, "Expected end of the array or comma");
            throw null;
        }
        if (b11 != 6) {
            fVar.c(fVar.f17333c, "Expected start of the object");
            throw null;
        }
        fVar.g();
        boolean z11 = fVar.f17332b != 4;
        int i11 = fVar.f17331a;
        if (!z11) {
            fVar.c(i11, "Unexpected leading comma");
            throw null;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        do {
            boolean z12 = false;
            while (true) {
                if (!fVar.f()) {
                    if (!z12 && fVar.f17332b == 7) {
                        z2 = true;
                    }
                    int i12 = fVar.f17331a;
                    if (z2) {
                        fVar.g();
                        return new kn.r(linkedHashMap);
                    }
                    fVar.c(i12, "Expected end of the object");
                    throw null;
                }
                String strH = this.f10119e ? fVar.h() : fVar.j();
                if (fVar.f17332b != 5) {
                    fVar.c(fVar.f17333c, "Expected ':'");
                    throw null;
                }
                fVar.g();
                linkedHashMap.put(strH, a());
                b3 = fVar.f17332b;
                if (b3 != 4) {
                    break;
                }
                fVar.g();
                z12 = true;
            }
            break;
        } while (b3 == 7);
        fVar.c(fVar.f17333c, "Expected end of the object or comma");
        throw null;
    }

    @Override // k.y
    public final void b(k.l lVar, boolean z2) {
        androidx.appcompat.widget.n nVar;
        if (this.f10119e) {
            return;
        }
        this.f10119e = true;
        x0 x0Var = (x0) this.f10120h;
        ActionMenuView actionMenuView = x0Var.f10123a.f1291a.f919e;
        if (actionMenuView != null && (nVar = actionMenuView.f777z) != null) {
            nVar.h();
            androidx.appcompat.widget.i iVar = nVar.f1186z;
            if (iVar != null && iVar.b()) {
                iVar.f15993j.dismiss();
            }
        }
        x0Var.f10124b.onPanelClosed(108, lVar);
        this.f10119e = false;
    }

    public final kn.m c(boolean z2) {
        String strJ;
        boolean z3 = this.f10119e;
        Object obj = this.f10120h;
        if (z3) {
            strJ = ((ln.f) obj).h();
        } else {
            ln.f fVar = (ln.f) obj;
            strJ = z2 ? fVar.j() : fVar.h();
        }
        return new kn.m(strJ, z2);
    }

    @Override // k.y
    public final boolean g(k.l lVar) {
        ((x0) this.f10120h).f10124b.onMenuOpened(108, lVar);
        return true;
    }

    public w0(x0 x0Var) {
        this.f10120h = x0Var;
    }

    public w0(BottomSheetBehavior bottomSheetBehavior, boolean z2) {
        this.f10120h = bottomSheetBehavior;
        this.f10119e = z2;
    }
}
