package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class j extends f {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f26036g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f26037h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mm.j f26038i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f26039j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f26040k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f26041l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f26042m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f26043n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f26044o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final mm.j f26045p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final mm.j f26046q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final mm.j f26047r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f26036g = gi.k.G(new i(this, 5));
        this.f26037h = gi.k.G(new i(this, 4));
        this.f26038i = gi.k.G(new i(this, 3));
        this.f26039j = p(R.fraction.screen_grid_button_container_side_margin_width_ratio, this.f26024b);
        this.f26040k = p(R.fraction.screen_grid_button_container_height_ratio, this.f26025c);
        this.f26041l = p(R.fraction.screen_grid_button_vertical_padding_height, this.f26025c);
        this.f26042m = p(R.fraction.screen_grid_button_gap_width_ratio, this.f26024b);
        this.f26043n = context.getResources().getConfiguration().orientation == 2 ? 8388661 : 81;
        this.f26044o = context.getResources().getConfiguration().orientation == 2 ? -2 : -1;
        this.f26045p = gi.k.G(new i(this, 2));
        this.f26046q = gi.k.G(new i(this, 1));
        this.f26047r = gi.k.G(new i(this, 0));
    }

    @Override // yb.f
    public int b() {
        return ((Number) this.f26047r.getValue()).intValue();
    }

    @Override // yb.f
    public int c() {
        return this.f26043n;
    }

    @Override // yb.f
    public int d() {
        return ((Number) this.f26046q.getValue()).intValue();
    }

    @Override // yb.f
    public int e() {
        return ((Number) this.f26045p.getValue()).intValue();
    }

    @Override // yb.f
    public int f() {
        return this.f26044o;
    }

    @Override // yb.f
    public int g() {
        return ((Number) this.f26038i.getValue()).intValue();
    }

    @Override // yb.f
    public int h() {
        return this.f26040k;
    }

    @Override // yb.f
    public int i() {
        return this.f26039j;
    }

    @Override // yb.f
    public int j() {
        return this.f26042m;
    }

    @Override // yb.f
    public int k() {
        return this.f26041l;
    }

    @Override // yb.f
    public int n() {
        return ((Number) this.f26037h.getValue()).intValue();
    }

    @Override // yb.f
    public int o() {
        return ((Number) this.f26036g.getValue()).intValue();
    }
}
