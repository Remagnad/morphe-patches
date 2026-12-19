package lf;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class z extends w {
    public final mm.j A0;
    public final mm.j B0;
    public final mm.j C0;
    public final mm.j D0;
    public final mm.j E0;
    public final float F0;
    public final mm.j G0;
    public final mm.j H0;
    public final mm.j I0;
    public final mm.j J0;
    public final int K0;
    public final int L0;
    public final mm.j M0;
    public final mm.j N0;
    public final mm.j O0;
    public final mm.j P0;
    public final mm.j Q0;
    public final mm.j R0;
    public final mm.j S0;
    public final mm.j T0;
    public final float U0;
    public final mm.j V0;
    public final mm.j W0;
    public final mm.j X0;
    public final mm.j Y0;
    public final mm.j Z0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public final mm.j f17081a1;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final int f17082u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final int f17083v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final mm.j f17084w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final mm.j f17085x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final mm.j f17086y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public final int f17087z0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        int i6 = windowBounds.getScreenSizeIncludeCutout().x;
        this.f17082u0 = i6;
        this.f17083v0 = windowBounds.getScreenSizeIncludeCutout().y;
        this.f17084w0 = gi.k.G(new ha.c0(windowBounds, 12));
        this.f17085x0 = gi.k.G(new ha.c0(windowBounds, 13));
        this.f17086y0 = i4.e.q(this, 23);
        this.f17087z0 = P(R.fraction.indicator_area_height_ratio_tablet, j());
        this.A0 = i4.e.q(this, 4);
        this.B0 = i4.e.q(this, 0);
        this.C0 = i4.e.q(this, 1);
        this.D0 = i4.e.q(this, 2);
        this.E0 = i4.e.q(this, 3);
        this.F0 = N(R.dimen.page_edit_cell_layout_scale_ratio_tablet).getFloat();
        this.G0 = i4.e.q(this, 10);
        this.H0 = i4.e.q(this, 8);
        this.I0 = i4.e.q(this, 9);
        this.J0 = i4.e.q(this, 16);
        this.K0 = P(R.fraction.page_top_padding_height_ratio_tablet, j());
        this.L0 = P(R.fraction.page_side_padding_width_ratio_tablet, i6);
        this.M0 = i4.e.q(this, 5);
        this.N0 = i4.e.q(this, 6);
        this.O0 = i4.e.q(this, 11);
        this.P0 = i4.e.q(this, 17);
        this.Q0 = i4.e.q(this, 13);
        this.R0 = i4.e.q(this, 14);
        this.S0 = i4.e.q(this, 12);
        this.T0 = i4.e.q(this, 15);
        this.U0 = N(R.dimen.screen_grid_cell_layout_scale_ratio_tablet_workspace).getFloat();
        this.V0 = i4.e.q(this, 18);
        this.W0 = i4.e.q(this, 19);
        this.X0 = i4.e.q(this, 21);
        this.Y0 = i4.e.q(this, 20);
        this.Z0 = i4.e.q(this, 22);
        this.f17081a1 = i4.e.q(this, 7);
    }

    @Override // lf.r
    public int A() {
        return ((Number) this.Q0.getValue()).intValue();
    }

    @Override // lf.r
    public final int B() {
        return ((Number) this.R0.getValue()).intValue();
    }

    @Override // lf.w, lf.r
    public int C() {
        return this.f17087z0;
    }

    @Override // lf.r
    public final int D() {
        return ((Number) this.T0.getValue()).intValue();
    }

    @Override // lf.r
    public final int E() {
        return ((Number) this.J0.getValue()).intValue();
    }

    @Override // lf.r
    public final int F() {
        return ((Number) this.P0.getValue()).intValue();
    }

    @Override // lf.r
    public final int G() {
        return ((Number) this.f17085x0.getValue()).intValue();
    }

    @Override // lf.r
    public final int H() {
        return ((Number) this.V0.getValue()).intValue();
    }

    @Override // lf.r
    public final int I() {
        return ((Number) this.W0.getValue()).intValue();
    }

    @Override // lf.r
    public final int J() {
        return ((Number) this.Y0.getValue()).intValue();
    }

    @Override // lf.r
    public final int L() {
        return ((Number) this.X0.getValue()).intValue();
    }

    @Override // lf.r
    public final int M() {
        return ((Number) this.Z0.getValue()).intValue();
    }

    @Override // lf.r
    public final int Q() {
        return this.f17082u0;
    }

    @Override // lf.r
    public int T() {
        return ((Number) this.f17086y0.getValue()).intValue();
    }

    @Override // lf.r
    public final int a() {
        return ((Number) this.B0.getValue()).intValue();
    }

    @Override // lf.r
    public final int c() {
        return ((Number) this.C0.getValue()).intValue();
    }

    @Override // lf.r
    public final int d() {
        return ((Number) this.D0.getValue()).intValue();
    }

    @Override // lf.r
    public final int e() {
        return ((Number) this.E0.getValue()).intValue();
    }

    @Override // lf.r
    public int f() {
        return ((Number) this.A0.getValue()).intValue();
    }

    @Override // lf.w, lf.r
    public final int g() {
        return this.L0;
    }

    @Override // lf.w, lf.r
    public int i() {
        return this.K0;
    }

    @Override // lf.r
    public int j() {
        return this.f17083v0;
    }

    @Override // lf.r
    public final float k() {
        return this.U0;
    }

    @Override // lf.r
    public final int l() {
        return ((Number) this.M0.getValue()).intValue();
    }

    @Override // lf.r
    public final int m() {
        return ((Number) this.N0.getValue()).intValue();
    }

    @Override // lf.r
    public final int n() {
        return ((Number) this.f17084w0.getValue()).intValue();
    }

    @Override // lf.r
    public final int p() {
        return ((Number) this.f17081a1.getValue()).intValue();
    }

    @Override // lf.r
    public final int q() {
        return ((Number) this.H0.getValue()).intValue();
    }

    @Override // lf.r
    public final int r() {
        return ((Number) this.I0.getValue()).intValue();
    }

    @Override // lf.r
    public final float t() {
        return this.F0;
    }

    @Override // lf.r
    public final int w() {
        return ((Number) this.G0.getValue()).intValue();
    }

    @Override // lf.r
    public final int y() {
        return ((Number) this.O0.getValue()).intValue();
    }

    @Override // lf.r
    public final int z() {
        return ((Number) this.S0.getValue()).intValue();
    }
}
