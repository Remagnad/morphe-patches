package f;

import android.view.View;
import android.view.Window;
import androidx.appcompat.widget.d1;
import y0.p1;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public final class y implements y0.x, d1, k.y {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l0 f10131e;

    public /* synthetic */ y(l0 l0Var) {
        this.f10131e = l0Var;
    }

    @Override // k.y
    public final void b(k.l lVar, boolean z2) {
        this.f10131e.u(lVar);
    }

    @Override // y0.x
    public final y1 f(View view, y1 y1Var) {
        int iD = y1Var.d();
        int iM = this.f10131e.M(y1Var, null);
        if (iD != iM) {
            int iB = y1Var.b();
            int iC = y1Var.c();
            int iA = y1Var.a();
            p1 p1Var = new p1(y1Var);
            p1Var.d(r0.c.a(iB, iM, iC, iA));
            y1Var = p1Var.b();
        }
        return y0.y0.g(view, y1Var);
    }

    @Override // k.y
    public final boolean g(k.l lVar) {
        Window.Callback callbackD = this.f10131e.D();
        if (callbackD == null) {
            return true;
        }
        callbackD.onMenuOpened(108, lVar);
        return true;
    }
}
