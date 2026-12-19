package y0;

import android.view.WindowInsets;

/* JADX INFO: loaded from: classes.dex */
public abstract class s1 extends r1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r0.c f25887e;

    public s1(y1 y1Var, WindowInsets windowInsets) {
        super(y1Var, windowInsets);
        this.f25887e = null;
    }

    @Override // y0.w1
    public y1 b() {
        return y1.f(null, this.f25885c.consumeStableInsets());
    }

    @Override // y0.w1
    public y1 c() {
        return y1.f(null, this.f25885c.consumeSystemWindowInsets());
    }

    @Override // y0.w1
    public final r0.c g() {
        if (this.f25887e == null) {
            WindowInsets windowInsets = this.f25885c;
            this.f25887e = r0.c.a(windowInsets.getStableInsetLeft(), windowInsets.getStableInsetTop(), windowInsets.getStableInsetRight(), windowInsets.getStableInsetBottom());
        }
        return this.f25887e;
    }

    @Override // y0.w1
    public boolean j() {
        return this.f25885c.isConsumed();
    }
}
