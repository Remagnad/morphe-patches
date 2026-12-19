package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class k extends n {
    public final int C;
    public final int D;
    public final int E;
    public final int F;
    public final int G;
    public final float H;
    public final int I;
    public final int J;
    public final int K;
    public final float L;
    public final float M;
    public final int N;
    public final int O;
    public final int P;
    public final int Q;
    public final int R;
    public final mm.j S;
    public final mm.j T;
    public final mm.j U;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point) {
        super(context, i6, i10, windowBounds, j4Var, point);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        this.C = J(R.fraction.apps_page_side_padding_width_ratio_fold, i6);
        this.D = i();
        this.E = J(R.fraction.apps_page_bottom_padding_height_ratio_fold, i10);
        this.F = i10;
        this.G = J(R.fraction.apps_page_indicator_height_ratio_fold, i10);
        this.H = -(J(R.fraction.apps_page_indicator_transition_y_bottom_padding_ratio_fold, i10) + windowBounds.getInsets().bottom);
        this.I = context.getResources().getDimensionPixelSize(R.dimen.workspace_tab_button_height);
        this.J = I(R.dimen.knox_icon_margin_right_fold);
        this.K = I(R.dimen.knox_icon_margin_bottom_fold);
        this.L = H(R.dimen.screen_grid_cell_layout_scale_ratio_fold).getFloat();
        this.M = J(R.fraction.screen_grid_page_indicator_transition_y_ratio_fold, i10);
        this.N = context.getResources().getDimensionPixelSize(R.dimen.cell_layout_padding_left_right);
        this.O = J(R.fraction.screen_grid_cell_layout_top_margin_fold, i10);
        this.P = J(R.fraction.cell_gap_x_ratio_fold_main, i6) / 2;
        this.Q = J(R.fraction.cell_gap_y_ratio_fold_main, i10) / 2;
        this.R = J(R.fraction.screen_grid_page_spacing_ratio_fold, i6);
        this.S = gi.k.G(new j(this, i6, 1));
        this.T = gi.k.G(new j(this, i10, 0));
        this.U = gi.k.G(new j(this, i10, 2));
    }

    @Override // ha.n
    public final int B() {
        return this.G;
    }

    @Override // ha.n
    public final int E() {
        return this.f12956a.getResources().getDimensionPixelSize(R.dimen.search_bar_container_height_fold);
    }

    @Override // ha.n
    public int K() {
        return this.I;
    }

    @Override // ha.n
    public float a() {
        return this.H;
    }

    @Override // ha.n
    public final int c() {
        return this.N;
    }

    @Override // ha.n
    public final int g() {
        return this.F;
    }

    @Override // ha.n
    public int h() {
        return this.E;
    }

    @Override // ha.n
    public int i() {
        return this.C;
    }

    @Override // ha.n
    public int j() {
        return this.D;
    }

    @Override // ha.n
    public final int k() {
        return ((Number) this.T.getValue()).intValue();
    }

    @Override // ha.n
    public final int l() {
        return ((Number) this.S.getValue()).intValue();
    }

    @Override // ha.n
    public final int m() {
        return this.R;
    }

    @Override // ha.n
    public final int n() {
        return this.O;
    }

    @Override // ha.n
    public final float r() {
        return this.M;
    }

    @Override // ha.n
    public final int s() {
        return ((Number) this.U.getValue()).intValue();
    }

    @Override // ha.n
    public final float u() {
        return this.L;
    }

    @Override // ha.n
    public final int w() {
        return this.P;
    }

    @Override // ha.n
    public int x() {
        return this.Q;
    }

    @Override // ha.n
    public final int y() {
        return this.K;
    }

    @Override // ha.n
    public final int z() {
        return this.J;
    }
}
