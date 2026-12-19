package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class d extends j {
    public final int A;
    public final mm.j B;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final mm.j f26016s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final mm.j f26017t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final mm.j f26018u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f26019v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f26020x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f26021y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f26022z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f26016s = gi.k.G(new c(this, 3));
        this.f26017t = gi.k.G(new c(this, 2));
        this.f26018u = gi.k.G(new c(this, 1));
        this.f26019v = p(R.fraction.screen_grid_button_container_side_margin_width_ratio_fold_main, this.f26024b);
        this.w = p(R.fraction.screen_grid_button_container_height_ratio_fold_main, this.f26025c);
        this.f26020x = p(R.fraction.screen_grid_button_vertical_padding_height_fold_main, this.f26025c);
        this.f26021y = p(R.fraction.screen_grid_button_gap_width_ratio_fold_main, this.f26024b);
        this.f26022z = 81;
        this.A = -1;
        this.B = gi.k.G(new c(this, 0));
    }

    @Override // yb.j, yb.f
    public final int b() {
        return 0;
    }

    @Override // yb.j, yb.f
    public final int c() {
        return this.f26022z;
    }

    @Override // yb.j, yb.f
    public final int d() {
        return ((Number) this.B.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public final int e() {
        return 0;
    }

    @Override // yb.j, yb.f
    public final int f() {
        return this.A;
    }

    @Override // yb.j, yb.f
    public final int g() {
        return ((Number) this.f26018u.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public int h() {
        return this.w;
    }

    @Override // yb.j, yb.f
    public final int i() {
        return this.f26019v;
    }

    @Override // yb.j, yb.f
    public final int j() {
        return this.f26021y;
    }

    @Override // yb.j, yb.f
    public final int k() {
        return this.f26020x;
    }

    @Override // yb.j, yb.f
    public final int n() {
        return ((Number) this.f26017t.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public final int o() {
        return ((Number) this.f26016s.getValue()).intValue();
    }
}
