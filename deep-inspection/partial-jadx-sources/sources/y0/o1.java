package y0;

import android.view.WindowInsets;

/* JADX INFO: loaded from: classes.dex */
public abstract class o1 extends q1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WindowInsets.Builder f25883a;

    public o1() {
        this.f25883a = new WindowInsets.Builder();
    }

    @Override // y0.q1
    public y1 b() {
        a();
        y1 y1VarF = y1.f(null, this.f25883a.build());
        y1VarF.f25905a.l(null);
        return y1VarF;
    }

    public void c(r0.c cVar) {
        this.f25883a.setStableInsets(cVar.c());
    }

    public void d(r0.c cVar) {
        this.f25883a.setSystemWindowInsets(cVar.c());
    }

    public o1(y1 y1Var) {
        WindowInsets.Builder builder;
        super(y1Var);
        WindowInsets windowInsetsE = y1Var.e();
        if (windowInsetsE != null) {
            builder = new WindowInsets.Builder(windowInsetsE);
        } else {
            builder = new WindowInsets.Builder();
        }
        this.f25883a = builder;
    }
}
