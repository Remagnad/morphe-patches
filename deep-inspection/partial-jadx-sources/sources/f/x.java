package f;

import android.view.ViewGroup;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.WeakHashMap;
import y0.j1;

/* JADX INFO: loaded from: classes.dex */
public final class x implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l0 f10122h;

    public /* synthetic */ x(l0 l0Var, int i6) {
        this.f10121e = i6;
        this.f10122h = l0Var;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0043  */
    @Override // java.lang.Runnable
    public final void run() {
        boolean z2;
        ViewGroup viewGroup;
        int i6 = this.f10121e;
        int i10 = 0;
        l0 l0Var = this.f10122h;
        switch (i6) {
            case 0:
                if ((l0Var.f0 & 1) != 0) {
                    l0Var.y(0);
                }
                if ((l0Var.f0 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0) {
                    l0Var.y(108);
                }
                l0Var.f10034e0 = false;
                l0Var.f0 = 0;
                break;
            default:
                l0Var.C.showAtLocation(l0Var.B, 55, 0, 0);
                j1 j1Var = l0Var.E;
                if (j1Var != null) {
                    j1Var.b();
                }
                if (l0Var.F && (viewGroup = l0Var.G) != null) {
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    z2 = y0.n0.c(viewGroup);
                }
                if (!z2) {
                    l0Var.B.setAlpha(1.0f);
                    l0Var.B.setVisibility(0);
                } else {
                    l0Var.B.setAlpha(0.0f);
                    j1 j1VarA = y0.y0.a(l0Var.B);
                    j1VarA.a(1.0f);
                    l0Var.E = j1VarA;
                    j1VarA.d(new a0(i10, this));
                }
                break;
        }
    }
}
