package ta;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends j {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f22961o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f22962p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f22963q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f22964r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f22965s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f22966t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f22967u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f22968v;
    public final int w;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(Context context, int i6, int i10, WindowBounds windowBounds, SupportedGridStyle supportedGridStyle) {
        super(context, i6, i10, windowBounds, supportedGridStyle, 1);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(supportedGridStyle, "supportedGridStyle");
        this.f22961o = l(R.fraction.screen_grid_title_top_margin_ratio_fold_front, i10);
        this.f22962p = l(R.fraction.screen_grid_title_start_margin_ratio_fold_front, i6);
        this.f22963q = l(R.fraction.screen_grid_button_container_bottom_margin_ratio_fold_front, i10);
        this.f22964r = l(R.fraction.screen_grid_button_side_margin_width_ratio_fold_front, i6);
        this.f22965s = l(R.fraction.screen_grid_button_height_ratio_fold_front, i10);
        this.f22966t = l(R.fraction.screen_grid_button_vertical_padding_height_fold_front, i10);
        this.f22967u = context.getResources().getConfiguration().orientation == 2 ? 8388661 : 81;
        this.f22968v = context.getResources().getConfiguration().orientation == 2 ? -2 : -1;
        this.w = l(R.fraction.screen_grid_cancel_save_button_side_margin_ratio_fold_front, i6);
    }

    @Override // ta.j, ta.k
    public final int b() {
        return this.f22967u;
    }

    @Override // ta.j, ta.k
    public final int c() {
        return this.w;
    }

    @Override // ta.j, ta.k
    public final int e() {
        return this.f22968v;
    }

    @Override // ta.j, ta.k
    public final int f() {
        return this.f22963q;
    }

    @Override // ta.j, ta.k
    public final int g() {
        return this.f22965s;
    }

    @Override // ta.j, ta.k
    public final int h() {
        return this.f22964r;
    }

    @Override // ta.j, ta.k
    public final int i() {
        return this.f22966t;
    }

    @Override // ta.j, ta.k
    public final int j() {
        return this.f22962p;
    }

    @Override // ta.j, ta.k
    public final int k() {
        return this.f22961o;
    }
}
