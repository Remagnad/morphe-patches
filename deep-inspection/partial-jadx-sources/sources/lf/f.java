package lf;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends w {
    public final mm.j A0;
    public final mm.j B0;
    public final mm.j C0;
    public final mm.j D0;
    public final mm.j E0;
    public final mm.j F0;
    public final mm.j G0;
    public final mm.j H0;
    public final mm.j I0;
    public final mm.j J0;
    public final mm.j K0;
    public final mm.j L0;
    public final mm.j M0;
    public final mm.j N0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final mm.j f16921u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final float f16922v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final float f16923w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final int f16924x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final int f16925y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public final mm.j f16926z0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f16921u0 = gi.k.G(new e(this, 15));
        this.f16922v0 = N(R.dimen.screen_grid_cell_layout_scale_ratio_fold_front).getFloat();
        this.f16923w0 = N(R.dimen.page_edit_cell_layout_scale_ratio_fold_front).getFloat();
        this.f16924x0 = P(R.fraction.page_top_padding_height_ratio_fold_front, this.f17006c);
        this.f16925y0 = P(R.fraction.page_side_padding_width_ratio_fold_front, this.f17004b);
        this.f16926z0 = gi.k.G(new e(this, 13));
        this.A0 = gi.k.G(new e(this, 10));
        this.B0 = gi.k.G(new e(this, 11));
        this.C0 = gi.k.G(new e(this, 12));
        this.D0 = gi.k.G(new e(this, 14));
        this.E0 = gi.k.G(new e(this, 6));
        this.F0 = gi.k.G(new e(this, 4));
        this.G0 = gi.k.G(new e(this, 5));
        this.H0 = gi.k.G(new e(this, 9));
        this.I0 = gi.k.G(new e(this, 8));
        this.J0 = gi.k.G(new e(this, 7));
        this.K0 = gi.k.G(new e(this, 0));
        this.L0 = gi.k.G(new e(this, 1));
        this.M0 = gi.k.G(new e(this, 2));
        this.N0 = gi.k.G(new e(this, 3));
    }

    @Override // lf.r
    public final int A() {
        return ((Number) this.I0.getValue()).intValue();
    }

    @Override // lf.r
    public final int D() {
        return ((Number) this.H0.getValue()).intValue();
    }

    @Override // lf.r
    public final int H() {
        return ((Number) this.A0.getValue()).intValue();
    }

    @Override // lf.r
    public final int I() {
        return ((Number) this.B0.getValue()).intValue();
    }

    @Override // lf.r
    public final int J() {
        return ((Number) this.C0.getValue()).intValue();
    }

    @Override // lf.r
    public final int L() {
        return ((Number) this.f16926z0.getValue()).intValue();
    }

    @Override // lf.r
    public final int M() {
        return ((Number) this.D0.getValue()).intValue();
    }

    @Override // lf.r
    public final int T() {
        return ((Number) this.f16921u0.getValue()).intValue();
    }

    @Override // lf.r
    public final int a() {
        return ((Number) this.K0.getValue()).intValue();
    }

    @Override // lf.r
    public final int c() {
        return ((Number) this.L0.getValue()).intValue();
    }

    @Override // lf.r
    public final int d() {
        return ((Number) this.M0.getValue()).intValue();
    }

    @Override // lf.r
    public final int e() {
        return ((Number) this.N0.getValue()).intValue();
    }

    @Override // lf.w, lf.r
    public final int g() {
        return this.f16925y0;
    }

    @Override // lf.w, lf.r
    public final int i() {
        return this.f16924x0;
    }

    @Override // lf.r
    public final float k() {
        return this.f16922v0;
    }

    @Override // lf.r
    public final int l() {
        return ((Number) this.F0.getValue()).intValue();
    }

    @Override // lf.r
    public final int m() {
        return ((Number) this.G0.getValue()).intValue();
    }

    @Override // lf.r
    public final int r() {
        return ((Number) this.E0.getValue()).intValue();
    }

    @Override // lf.r
    public final float t() {
        return this.f16923w0;
    }

    @Override // lf.r
    public final int z() {
        return ((Number) this.J0.getValue()).intValue();
    }
}
