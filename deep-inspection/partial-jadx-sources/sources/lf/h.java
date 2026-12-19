package lf;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class h extends w {
    public final mm.j A0;
    public final mm.j B0;
    public final mm.j C0;
    public final mm.j D0;
    public final int E0;
    public final mm.j F0;
    public final mm.j G0;
    public final int H0;
    public final int I0;
    public final mm.j J0;
    public final mm.j K0;
    public final mm.j L0;
    public final mm.j M0;
    public final mm.j N0;
    public final mm.j O0;
    public final mm.j P0;
    public final mm.j Q0;
    public final mm.j R0;
    public final mm.j S0;
    public final mm.j T0;
    public final mm.j U0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final mm.j f16944u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final float f16945v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final float f16946w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final mm.j f16947x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final mm.j f16948y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public final mm.j f16949z0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f16944u0 = i4.e.o(this, 21);
        this.f16945v0 = N(R.dimen.page_edit_cell_layout_scale_ratio_fold_main).getFloat();
        this.f16946w0 = N(R.dimen.screen_grid_cell_layout_scale_ratio_fold_main).getFloat();
        this.f16947x0 = i4.e.o(this, 8);
        this.f16948y0 = i4.e.o(this, 18);
        this.f16949z0 = i4.e.o(this, 20);
        this.A0 = i4.e.o(this, 6);
        this.B0 = i4.e.o(this, 7);
        this.C0 = i4.e.o(this, 16);
        this.D0 = i4.e.o(this, 17);
        this.E0 = P(R.fraction.indicator_area_height_ratio_fold_main, this.f17006c);
        this.F0 = i4.e.o(this, 14);
        this.G0 = i4.e.o(this, 13);
        this.H0 = P(R.fraction.page_top_padding_height_ratio_fold_main, this.f17006c);
        this.I0 = P(R.fraction.page_side_padding_width_ratio_fold_main, this.f17004b);
        this.J0 = i4.e.o(this, 4);
        this.K0 = i4.e.o(this, 5);
        this.L0 = i4.e.o(this, 9);
        this.M0 = i4.e.o(this, 19);
        this.N0 = i4.e.o(this, 0);
        this.O0 = i4.e.o(this, 1);
        this.P0 = i4.e.o(this, 2);
        this.Q0 = i4.e.o(this, 3);
        this.R0 = i4.e.o(this, 15);
        this.S0 = i4.e.o(this, 11);
        this.T0 = i4.e.o(this, 12);
        this.U0 = i4.e.o(this, 10);
    }

    @Override // lf.r
    public final int A() {
        return ((Number) this.S0.getValue()).intValue();
    }

    @Override // lf.r
    public int B() {
        return ((Number) this.T0.getValue()).intValue();
    }

    @Override // lf.w, lf.r
    public int C() {
        return this.E0;
    }

    @Override // lf.r
    public final int D() {
        return ((Number) this.G0.getValue()).intValue();
    }

    @Override // lf.r
    public int E() {
        return ((Number) this.F0.getValue()).intValue();
    }

    @Override // lf.r
    public final int F() {
        return ((Number) this.R0.getValue()).intValue();
    }

    @Override // lf.r
    public int H() {
        return ((Number) this.C0.getValue()).intValue();
    }

    @Override // lf.r
    public int I() {
        return ((Number) this.D0.getValue()).intValue();
    }

    @Override // lf.r
    public int J() {
        return ((Number) this.f16948y0.getValue()).intValue();
    }

    @Override // lf.r
    public int L() {
        return ((Number) this.M0.getValue()).intValue();
    }

    @Override // lf.r
    public int M() {
        return ((Number) this.f16949z0.getValue()).intValue();
    }

    @Override // lf.r
    public final int T() {
        return ((Number) this.f16944u0.getValue()).intValue();
    }

    @Override // lf.r
    public final int a() {
        return ((Number) this.N0.getValue()).intValue();
    }

    @Override // lf.r
    public final int c() {
        return ((Number) this.O0.getValue()).intValue();
    }

    @Override // lf.r
    public int d() {
        return ((Number) this.P0.getValue()).intValue();
    }

    @Override // lf.r
    public final int e() {
        return ((Number) this.Q0.getValue()).intValue();
    }

    @Override // lf.w, lf.r
    public int g() {
        return this.I0;
    }

    @Override // lf.w, lf.r
    public int i() {
        return this.H0;
    }

    @Override // lf.r
    public final float k() {
        return this.f16946w0;
    }

    @Override // lf.r
    public int l() {
        return ((Number) this.J0.getValue()).intValue();
    }

    @Override // lf.r
    public int m() {
        return ((Number) this.K0.getValue()).intValue();
    }

    @Override // lf.r
    public int q() {
        return ((Number) this.A0.getValue()).intValue();
    }

    @Override // lf.r
    public int r() {
        return ((Number) this.B0.getValue()).intValue();
    }

    @Override // lf.r
    public final float t() {
        return this.f16945v0;
    }

    @Override // lf.r
    public final int w() {
        return ((Number) this.f16947x0.getValue()).intValue();
    }

    @Override // lf.r
    public int y() {
        return ((Number) this.L0.getValue()).intValue();
    }

    @Override // lf.r
    public int z() {
        return ((Number) this.U0.getValue()).intValue();
    }
}
