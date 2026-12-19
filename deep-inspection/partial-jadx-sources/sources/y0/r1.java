package y0;

import android.view.WindowInsets;

/* JADX INFO: loaded from: classes.dex */
public abstract class r1 extends w1 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final WindowInsets f25885c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public r0.c f25886d;

    public r1(y1 y1Var, WindowInsets windowInsets) {
        super(y1Var);
        this.f25886d = null;
        this.f25885c = windowInsets;
    }

    @Override // y0.w1
    public final r0.c h() {
        if (this.f25886d == null) {
            WindowInsets windowInsets = this.f25885c;
            this.f25886d = r0.c.a(windowInsets.getSystemWindowInsetLeft(), windowInsets.getSystemWindowInsetTop(), windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
        }
        return this.f25886d;
    }

    @Override // y0.w1
    public boolean k() {
        return this.f25885c.isRound();
    }

    @Override // y0.w1
    public void l(r0.c[] cVarArr) {
    }

    @Override // y0.w1
    public void m(y1 y1Var) {
    }
}
