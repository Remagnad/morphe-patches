package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class g extends a0 {
    public final int Q;
    public final int R;
    public final float S;
    public final mm.j T;
    public final mm.j U;
    public final mm.j V;
    public final int W;
    public final int X;
    public final mm.j Y;
    public final mm.j Z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point, int i11) {
        super(context, i6, i10, windowBounds, j4Var, point, i11);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        int iJ = J(R.fraction.apps_page_side_padding_width_ratio_sync, i6);
        this.Q = iJ;
        this.R = iJ;
        this.S = H(R.dimen.screen_grid_cell_layout_scale_ratio_fold).getFloat();
        this.T = gi.k.G(new f(this, i6, 1));
        this.U = gi.k.G(new f(this, i10, 0));
        this.V = gi.k.G(new f(this, i10, 2));
        this.W = J(R.fraction.screen_grid_cell_layout_top_margin_fold_sync, i10);
        this.X = J(R.fraction.screen_grid_page_spacing_ratio_fold_sync, i6);
        this.Y = gi.k.G(new f(i6, this));
        this.Z = gi.k.G(new r9.b(4, this));
    }

    @Override // ha.n
    public final int E() {
        return this.f12956a.getResources().getDimensionPixelSize(R.dimen.search_bar_container_height_fold);
    }

    @Override // ha.n
    public final int F() {
        return ((Number) this.Z.getValue()).intValue();
    }

    @Override // ha.a0, ha.n
    public final int i() {
        return this.Q;
    }

    @Override // ha.a0, ha.n
    public final int j() {
        return this.R;
    }

    @Override // ha.n
    public final int k() {
        return ((Number) this.U.getValue()).intValue();
    }

    @Override // ha.n
    public final int l() {
        return ((Number) this.T.getValue()).intValue();
    }

    @Override // ha.n
    public final int m() {
        return this.X;
    }

    @Override // ha.a0, ha.n
    public final int n() {
        return this.W;
    }

    @Override // ha.a0, ha.n
    public final int s() {
        return ((Number) this.V.getValue()).intValue();
    }

    @Override // ha.a0, ha.n
    public final float u() {
        return this.S;
    }

    @Override // ha.n
    public final float v() {
        return ((Number) this.Y.getValue()).floatValue();
    }
}
