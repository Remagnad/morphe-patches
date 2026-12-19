package f;

import android.view.Window;
import androidx.appcompat.widget.m1;

/* JADX INFO: loaded from: classes.dex */
public final class z implements m1, c, k.y {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l0 f10136e;

    public /* synthetic */ z(l0 l0Var) {
        this.f10136e = l0Var;
    }

    @Override // k.y
    public final void b(k.l lVar, boolean z2) {
        k0 k0Var;
        k.l lVarK = lVar.k();
        int i6 = 0;
        boolean z3 = lVarK != lVar;
        if (z3) {
            lVar = lVarK;
        }
        l0 l0Var = this.f10136e;
        k0[] k0VarArr = l0Var.R;
        int length = k0VarArr != null ? k0VarArr.length : 0;
        while (true) {
            if (i6 < length) {
                k0Var = k0VarArr[i6];
                if (k0Var != null && k0Var.f10015h == lVar) {
                    break;
                } else {
                    i6++;
                }
            } else {
                k0Var = null;
                break;
            }
        }
        if (k0Var != null) {
            if (!z3) {
                l0Var.v(k0Var, z2);
            } else {
                l0Var.t(k0Var.f10008a, k0Var, lVarK);
                l0Var.v(k0Var, true);
            }
        }
    }

    @Override // k.y
    public final boolean g(k.l lVar) {
        Window.Callback callbackD;
        if (lVar != lVar.k()) {
            return true;
        }
        l0 l0Var = this.f10136e;
        if (!l0Var.L || (callbackD = l0Var.D()) == null || l0Var.W) {
            return true;
        }
        callbackD.onMenuOpened(108, lVar);
        return true;
    }
}
