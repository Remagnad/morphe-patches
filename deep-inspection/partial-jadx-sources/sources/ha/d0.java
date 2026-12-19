package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class d0 extends n {
    public final mm.j C;
    public final mm.j D;
    public final int E;
    public final int F;
    public final int G;
    public final int H;
    public final int I;
    public final float J;
    public final int K;
    public final int L;
    public final int M;
    public final float N;
    public final float O;
    public final int P;
    public final int Q;
    public final mm.j R;
    public final mm.j S;
    public final mm.j T;
    public final mm.j U;
    public final int V;
    public final mm.j W;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point) {
        super(context, i6, i10, windowBounds, j4Var, point);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        this.C = gi.k.G(new c0(windowBounds, 0));
        this.D = gi.k.G(new c0(windowBounds, 1));
        this.E = J(R.fraction.apps_page_side_padding_width_ratio_tablet, i6);
        this.F = i();
        this.G = J(R.fraction.apps_page_bottom_padding_height_ratio_tablet, i10);
        this.H = i10;
        this.I = J(R.fraction.apps_page_indicator_height_ratio_tablet, i10);
        this.J = -(J(R.fraction.apps_page_indicator_transition_y_bottom_padding_ratio_tablet, i10) + windowBounds.getInsets().bottom);
        this.K = context.getResources().getDimensionPixelSize(R.dimen.workspace_tab_button_height_tablet);
        this.L = I(R.dimen.knox_icon_margin_right_tablet);
        this.M = I(R.dimen.knox_icon_margin_bottom_tablet);
        this.N = H(R.dimen.screen_grid_cell_layout_scale_ratio_tablet).getFloat();
        this.O = J(R.fraction.screen_grid_page_indicator_transition_y_ratio_tablet, i10);
        this.P = context.getResources().getDimensionPixelSize(R.dimen.cell_layout_padding_left_right);
        this.Q = J(R.fraction.screen_grid_cell_layout_top_margin_tablet, i10);
        this.R = gi.k.G(new b0(this, i6, 1));
        this.S = gi.k.G(new b0(this, i10, 0));
        this.T = gi.k.G(new b0(this, i6, 3));
        this.U = gi.k.G(new b0(this, i10, 4));
        this.V = J(R.fraction.screen_grid_page_spacing_ratio_tablet, i6);
        this.W = gi.k.G(new b0(this, i10, 2));
    }

    @Override // ha.n
    public final int A() {
        return ((Number) this.C.getValue()).intValue();
    }

    @Override // ha.n
    public final int B() {
        return this.I;
    }

    @Override // ha.n
    public final int D() {
        return ((Number) this.D.getValue()).intValue();
    }

    @Override // ha.n
    public final int E() {
        return this.f12956a.getResources().getDimensionPixelSize(R.dimen.search_bar_container_height_tablet);
    }

    @Override // ha.n
    public int K() {
        return this.K;
    }

    @Override // ha.n
    public float a() {
        return this.J;
    }

    @Override // ha.n
    public final int c() {
        return this.P;
    }

    @Override // ha.n
    public final int g() {
        return this.H;
    }

    @Override // ha.n
    public int h() {
        return this.G;
    }

    @Override // ha.n
    public int i() {
        return this.E;
    }

    @Override // ha.n
    public int j() {
        return this.F;
    }

    @Override // ha.n
    public final int k() {
        return ((Number) this.S.getValue()).intValue();
    }

    @Override // ha.n
    public final int l() {
        return ((Number) this.R.getValue()).intValue();
    }

    @Override // ha.n
    public final int m() {
        return this.V;
    }

    @Override // ha.n
    public final int n() {
        return this.Q;
    }

    @Override // ha.n
    public float r() {
        return this.O;
    }

    @Override // ha.n
    public final int s() {
        return ((Number) this.W.getValue()).intValue();
    }

    @Override // ha.n
    public final float u() {
        return this.N;
    }

    @Override // ha.n
    public final int w() {
        return ((Number) this.T.getValue()).intValue();
    }

    @Override // ha.n
    public final int x() {
        return ((Number) this.U.getValue()).intValue();
    }

    @Override // ha.n
    public final int y() {
        return this.M;
    }

    @Override // ha.n
    public final int z() {
        return this.L;
    }
}
