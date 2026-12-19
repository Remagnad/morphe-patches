package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import ha.c0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f26023a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f26024b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f26025c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final mm.j f26026d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f26027e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f26028f;

    public f(Context context, WindowBounds windowBounds) {
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f26023a = context;
        this.f26024b = windowBounds.getBaseScreenSize().x;
        this.f26025c = windowBounds.getBaseScreenSize().y;
        this.f26026d = gi.k.G(new c0(windowBounds, 5));
        this.f26027e = gi.k.G(new c0(windowBounds, 6));
        this.f26028f = gi.k.G(new c0(windowBounds, 4));
    }

    public int a() {
        return ((Number) this.f26028f.getValue()).intValue();
    }

    public int b() {
        return 0;
    }

    public abstract int c();

    public abstract int d();

    public abstract int e();

    public abstract int f();

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public abstract int j();

    public abstract int k();

    public int l() {
        return ((Number) this.f26026d.getValue()).intValue();
    }

    public int m() {
        return ((Number) this.f26027e.getValue()).intValue();
    }

    public abstract int n();

    public abstract int o();

    public final int p(int i6, int i10) {
        return (int) this.f26023a.getResources().getFraction(i6, i10, 1);
    }
}
