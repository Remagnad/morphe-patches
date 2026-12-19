package f;

import android.view.MenuItem;
import android.view.ViewGroup;
import java.util.WeakHashMap;
import y0.j1;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements j.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j.b f9923a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l0 f9924b;

    public b0(l0 l0Var, j.b bVar) {
        this.f9924b = l0Var;
        this.f9923a = bVar;
    }

    @Override // j.b
    public final void a(j.c cVar) {
        this.f9923a.a(cVar);
        l0 l0Var = this.f9924b;
        if (l0Var.C != null) {
            l0Var.f10045r.getDecorView().removeCallbacks(l0Var.D);
        }
        if (l0Var.B != null) {
            j1 j1Var = l0Var.E;
            if (j1Var != null) {
                j1Var.b();
            }
            j1 j1VarA = y0.y0.a(l0Var.B);
            j1VarA.a(0.0f);
            l0Var.E = j1VarA;
            j1VarA.d(new a0(2, this));
        }
        s sVar = l0Var.f10047t;
        if (sVar != null) {
            sVar.onSupportActionModeFinished(l0Var.A);
        }
        l0Var.A = null;
        ViewGroup viewGroup = l0Var.G;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.o0.c(viewGroup);
        l0Var.L();
    }

    @Override // j.b
    public final boolean b(j.c cVar, MenuItem menuItem) {
        return this.f9923a.b(cVar, menuItem);
    }

    @Override // j.b
    public final boolean c(j.c cVar, k.l lVar) {
        return this.f9923a.c(cVar, lVar);
    }

    @Override // j.b
    public final boolean d(j.c cVar, k.l lVar) {
        ViewGroup viewGroup = this.f9924b.G;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.o0.c(viewGroup);
        return this.f9923a.d(cVar, lVar);
    }
}
