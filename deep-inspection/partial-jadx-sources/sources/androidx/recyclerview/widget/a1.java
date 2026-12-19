package androidx.recyclerview.widget;

import android.graphics.Rect;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class a1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x1 f3105a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3106b = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f3107c = new Rect();

    public a1(x1 x1Var) {
        this.f3105a = x1Var;
    }

    public static z0 a(x1 x1Var) {
        return new z0(x1Var, 0);
    }

    public static z0 b(x1 x1Var, int i6) {
        if (i6 == 0) {
            return a(x1Var);
        }
        if (i6 == 1) {
            return c(x1Var);
        }
        throw new IllegalArgumentException("invalid orientation");
    }

    public static z0 c(x1 x1Var) {
        return new z0(x1Var, 1);
    }

    public abstract int d(View view);

    public abstract int e(View view);

    public abstract int f(View view);

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public abstract int j();

    public abstract int k();

    public final int l() {
        if (Integer.MIN_VALUE == this.f3106b) {
            return 0;
        }
        return k() - this.f3106b;
    }

    public abstract int m(View view);

    public abstract int n(View view);

    public abstract void o(int i6);
}
