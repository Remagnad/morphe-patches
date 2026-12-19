package lf;

import android.content.Context;
import android.graphics.Point;
import android.util.TypedValue;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import f9.y1;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r {
    public final mm.j A;
    public final mm.j B;
    public final mm.j C;
    public final mm.j D;
    public final mm.j E;
    public final mm.j F;
    public final mm.j G;
    public final mm.j H;
    public final mm.j I;
    public final mm.j J;
    public final mm.j K;
    public final mm.j L;
    public final mm.j M;
    public final mm.j N;
    public final mm.j O;
    public final mm.j P;
    public final mm.j Q;
    public final mm.j R;
    public final mm.j S;
    public final mm.j T;
    public final mm.j U;
    public final mm.j V;
    public final mm.j W;
    public final mm.j X;
    public final mm.j Y;
    public final mm.j Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f17002a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final mm.j f17003a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f17004b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final mm.j f17005b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f17006c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final mm.j f17007c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final mm.j f17008d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final mm.j f17009d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f17010e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final mm.j f17011e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f17012f;
    public final mm.j f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f17013g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final mm.j f17014g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f17015h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final mm.j f17016h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mm.j f17017i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final mm.j f17018i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final mm.j f17019j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final mm.j f17020j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f17021k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final mm.j f17022k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f17023l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final mm.j f17024l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f17025m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final mm.j f17026m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final mm.j f17027n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final mm.j f17028n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final mm.j f17029o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final mm.j f17030o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final mm.j f17031p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final mm.j f17032p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final mm.j f17033q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final mm.j f17034q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final mm.j f17035r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final mm.j f17036s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final mm.j f17037t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final mm.j f17038u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final mm.j f17039v;
    public final mm.j w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final mm.j f17040x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final mm.j f17041y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f17042z;

    public r(Context context, WindowBounds windowBounds) {
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f17002a = context;
        this.f17004b = windowBounds.getBaseScreenSize().x;
        this.f17006c = windowBounds.getBaseScreenSize().y;
        this.f17008d = gi.k.G(new i1.a(26, this, windowBounds));
        this.f17010e = i4.e.x(this, 23);
        this.f17012f = i4.e.p(this, 12);
        this.f17013g = gi.k.G(new ha.c0(windowBounds, 9));
        this.f17015h = gi.k.G(new ha.c0(windowBounds, 11));
        this.f17017i = i4.e.p(this, 9);
        this.f17019j = i4.e.p(this, 8);
        windowBounds.isLandscape();
        this.f17021k = gi.k.G(new m(this, 7));
        this.f17023l = N(R.dimen.page_edit_cell_layout_scale_ratio).getFloat();
        this.f17025m = N(R.dimen.screen_grid_cell_layout_scale_ratio).getFloat();
        this.f17027n = i4.e.x(this, 24);
        this.f17029o = i4.e.p(this, 27);
        this.f17031p = i4.e.p(this, 28);
        this.f17033q = i4.e.x(this, 15);
        this.f17035r = i4.e.x(this, 16);
        this.f17036s = i4.e.x(this, 20);
        this.f17037t = i4.e.x(this, 21);
        this.f17038u = i4.e.p(this, 23);
        this.f17039v = i4.e.p(this, 24);
        this.w = i4.e.x(this, 11);
        this.f17040x = i4.e.x(this, 12);
        this.f17041y = i4.e.p(this, 29);
        this.f17042z = i4.e.x(this, 17);
        this.A = i4.e.p(this, 2);
        this.B = i4.e.p(this, 0);
        this.C = i4.e.p(this, 3);
        this.D = i4.e.p(this, 1);
        this.E = i4.e.p(this, 4);
        this.F = i4.e.p(this, 5);
        this.G = i4.e.p(this, 6);
        this.H = i4.e.x(this, 10);
        this.I = i4.e.p(this, 26);
        this.J = i4.e.p(this, 25);
        this.K = i4.e.x(this, 14);
        this.L = i4.e.x(this, 13);
        this.M = i4.e.p(this, 18);
        this.N = i4.e.p(this, 19);
        this.O = i4.e.p(this, 17);
        this.P = i4.e.p(this, 15);
        this.Q = i4.e.p(this, 16);
        this.R = i4.e.p(this, 22);
        this.S = i4.e.p(this, 20);
        this.T = i4.e.p(this, 21);
        this.U = i4.e.p(this, 13);
        this.V = i4.e.p(this, 14);
        this.W = gi.k.G(new ha.c0(windowBounds, 10));
        this.X = gi.k.G(new p(this));
        this.Y = gi.k.G(new n(this));
        this.Z = gi.k.G(o.f16998e);
        this.f17003a0 = i4.e.x(this, 1);
        this.f17005b0 = i4.e.x(this, 0);
        this.f17007c0 = gi.k.G(y1.F);
        this.f17009d0 = i4.e.x(this, 19);
        this.f17011e0 = i4.e.x(this, 18);
        this.f0 = gi.k.G(y1.G);
        this.f17014g0 = i4.e.x(this, 9);
        this.f17016h0 = i4.e.x(this, 8);
        this.f17018i0 = i4.e.x(this, 7);
        this.f17020j0 = i4.e.x(this, 6);
        this.f17022k0 = i4.e.x(this, 2);
        this.f17024l0 = i4.e.x(this, 4);
        this.f17026m0 = i4.e.x(this, 5);
        this.f17028n0 = i4.e.x(this, 3);
        this.f17030o0 = i4.e.x(this, 22);
        this.f17032p0 = i4.e.p(this, 10);
        this.f17034q0 = i4.e.p(this, 11);
    }

    public int A() {
        return ((Number) this.f17024l0.getValue()).intValue();
    }

    public int B() {
        return ((Number) this.f17026m0.getValue()).intValue();
    }

    public abstract int C();

    public int D() {
        return ((Number) this.f17020j0.getValue()).intValue();
    }

    public int E() {
        return ((Number) this.f17018i0.getValue()).intValue();
    }

    public int F() {
        return ((Number) this.H.getValue()).intValue();
    }

    public int G() {
        return ((Number) this.f17015h.getValue()).intValue();
    }

    public int H() {
        return ((Number) this.w.getValue()).intValue();
    }

    public int I() {
        return ((Number) this.f17040x.getValue()).intValue();
    }

    public int J() {
        return ((Number) this.f17035r.getValue()).intValue();
    }

    public int K() {
        return ((Number) this.f0.getValue()).intValue();
    }

    public int L() {
        return ((Number) this.f17042z.getValue()).intValue();
    }

    public int M() {
        return ((Number) this.f17037t.getValue()).intValue();
    }

    public final TypedValue N(int i6) {
        TypedValue typedValue = new TypedValue();
        this.f17002a.getResources().getValue(i6, typedValue, true);
        return typedValue;
    }

    public final int O(int i6) {
        return (int) this.f17002a.getResources().getDimension(i6);
    }

    public final int P(int i6, int i10) {
        return (int) this.f17002a.getResources().getFraction(i6, i10, 1);
    }

    public int Q() {
        return this.f17004b;
    }

    public Point R() {
        return (Point) this.f17030o0.getValue();
    }

    public int S() {
        return ((Number) this.f17008d.getValue()).intValue();
    }

    public int T() {
        return ((Number) this.f17010e.getValue()).intValue();
    }

    public int a() {
        return ((Number) this.B.getValue()).intValue();
    }

    public int b() {
        return ((Number) this.A.getValue()).intValue();
    }

    public int c() {
        return ((Number) this.C.getValue()).intValue();
    }

    public int d() {
        return ((Number) this.E.getValue()).intValue();
    }

    public int e() {
        return ((Number) this.F.getValue()).intValue();
    }

    public int f() {
        return ((Number) this.f17019j.getValue()).intValue();
    }

    public abstract int g();

    public final int h() {
        return ((Number) this.f17017i.getValue()).intValue();
    }

    public abstract int i();

    public int j() {
        return this.f17006c;
    }

    public float k() {
        return this.f17025m;
    }

    public int l() {
        return ((Number) this.f17032p0.getValue()).intValue();
    }

    public int m() {
        return ((Number) this.f17034q0.getValue()).intValue();
    }

    public int n() {
        return ((Number) this.f17013g.getValue()).intValue();
    }

    public int o() {
        return ((Number) this.W.getValue()).intValue();
    }

    public int p() {
        return ((Number) this.M.getValue()).intValue();
    }

    public int q() {
        return ((Number) this.f17038u.getValue()).intValue();
    }

    public int r() {
        return ((Number) this.f17039v.getValue()).intValue();
    }

    public final int s() {
        return ((Number) this.J.getValue()).intValue();
    }

    public float t() {
        return this.f17023l;
    }

    public final int u() {
        return ((Number) this.I.getValue()).intValue();
    }

    public final int v(int i6) {
        return (int) (i6 / t());
    }

    public int w() {
        return ((Number) this.f17031p.getValue()).intValue();
    }

    public int x() {
        return ((Number) this.f17007c0.getValue()).intValue();
    }

    public int y() {
        return ((Number) this.f17041y.getValue()).intValue();
    }

    public int z() {
        return ((Number) this.f17028n0.getValue()).intValue();
    }
}
