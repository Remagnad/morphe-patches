package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends j {
    public final mm.j A;
    public final mm.j B;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final mm.j f26007s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final mm.j f26008t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final mm.j f26009u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f26010v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f26011x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f26012y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f26013z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f26007s = gi.k.G(new a(this, 5));
        this.f26008t = gi.k.G(new a(this, 4));
        this.f26009u = gi.k.G(new a(this, 3));
        this.f26010v = p(R.fraction.screen_grid_button_container_side_margin_width_ratio_fold_front, this.f26024b);
        this.w = p(R.fraction.screen_grid_button_container_height_ratio_fold_front, this.f26025c);
        this.f26011x = p(R.fraction.screen_grid_button_gap_width_ratio_fold_front, this.f26024b);
        this.f26012y = p(R.fraction.screen_grid_button_vertical_padding_height_fold_front, this.f26025c);
        this.f26013z = gi.k.G(new a(this, 2));
        this.A = gi.k.G(new a(this, 1));
        this.B = gi.k.G(new a(this, 0));
    }

    @Override // yb.j, yb.f
    public final int b() {
        return ((Number) this.B.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public final int d() {
        return ((Number) this.A.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public final int e() {
        return ((Number) this.f26013z.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public final int g() {
        return ((Number) this.f26009u.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public final int h() {
        return this.w;
    }

    @Override // yb.j, yb.f
    public final int i() {
        return this.f26010v;
    }

    @Override // yb.j, yb.f
    public final int j() {
        return this.f26011x;
    }

    @Override // yb.j, yb.f
    public final int k() {
        return this.f26012y;
    }

    @Override // yb.j, yb.f
    public final int n() {
        return ((Number) this.f26008t.getValue()).intValue();
    }

    @Override // yb.j, yb.f
    public final int o() {
        return ((Number) this.f26007s.getValue()).intValue();
    }
}
