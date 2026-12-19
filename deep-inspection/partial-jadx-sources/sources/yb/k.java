package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import ha.c0;

/* JADX INFO: loaded from: classes2.dex */
public class k extends f {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f26048g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f26049h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mm.j f26050i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f26051j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f26052k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f26053l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f26054m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f26055n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f26056o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f26057p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f26058q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final mm.j f26059r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f26060s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        int i6 = windowBounds.getScreenSizeIncludeCutout().x;
        this.f26048g = i6;
        int i10 = windowBounds.getScreenSizeIncludeCutout().y;
        this.f26049h = gi.k.G(new c0(windowBounds, 7));
        this.f26050i = gi.k.G(new c0(windowBounds, 8));
        this.f26051j = context.getResources().getConfiguration().orientation == 2 ? context.getResources().getDimensionPixelSize(R.dimen.screen_grid_cancel_save_button_height) : p(R.fraction.screen_grid_button_container_bottom_margin_ratio_tablet, i10);
        this.f26052k = p(R.fraction.screen_grid_title_top_margin_ratio_tablet, i10);
        this.f26053l = p(R.fraction.screen_grid_title_start_margin_ratio_tablet, i6);
        this.f26054m = p(R.fraction.screen_grid_button_container_side_margin_width_ratio_tablet, i6);
        this.f26055n = p(R.fraction.screen_grid_button_container_height_ratio_tablet, i10);
        this.f26056o = p(R.fraction.screen_grid_button_vertical_padding_height_tablet, i10);
        this.f26057p = 81;
        this.f26058q = -1;
        this.f26059r = gi.k.G(new r9.b(27, this));
        this.f26060s = p(R.fraction.screen_grid_cancel_save_button_top_margin_ratio_tablet, i10);
    }

    @Override // yb.f
    public final int c() {
        return this.f26057p;
    }

    @Override // yb.f
    public final int d() {
        return ((Number) this.f26059r.getValue()).intValue();
    }

    @Override // yb.f
    public final int e() {
        return this.f26060s;
    }

    @Override // yb.f
    public final int f() {
        return this.f26058q;
    }

    @Override // yb.f
    public final int g() {
        return this.f26051j;
    }

    @Override // yb.f
    public final int h() {
        return this.f26055n;
    }

    @Override // yb.f
    public final int i() {
        return this.f26054m;
    }

    @Override // yb.f
    public final int j() {
        return 0;
    }

    @Override // yb.f
    public final int k() {
        return this.f26056o;
    }

    @Override // yb.f
    public final int l() {
        return ((Number) this.f26049h.getValue()).intValue();
    }

    @Override // yb.f
    public final int m() {
        return ((Number) this.f26050i.getValue()).intValue();
    }

    @Override // yb.f
    public final int n() {
        return this.f26053l;
    }

    @Override // yb.f
    public final int o() {
        return this.f26052k;
    }
}
