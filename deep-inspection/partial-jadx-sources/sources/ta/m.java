package ta;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends k {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f22990d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f22991e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f22992f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f22993g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f22994h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f22995i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f22996j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f22997k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f22998l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f22999m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(Context context, int i6, int i10, WindowBounds windowBounds, SupportedGridStyle supportedGridStyle) {
        super(context, supportedGridStyle);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(supportedGridStyle, "supportedGridStyle");
        boolean z2 = context.getResources().getConfiguration().orientation == 2;
        this.f22990d = l(R.fraction.screen_grid_title_top_margin_ratio_tablet, i10);
        this.f22991e = l(R.fraction.screen_grid_title_start_margin_ratio_tablet, i6);
        this.f22992f = z2 ? context.getResources().getDimensionPixelSize(R.dimen.screen_grid_cancel_save_button_height) : l(R.fraction.screen_grid_button_container_bottom_margin_ratio_tablet, i10);
        this.f22993g = l(R.fraction.screen_grid_button_side_margin_width_ratio_tablet, i6);
        this.f22994h = l(R.fraction.screen_grid_button_height_ratio_tablet, i10);
        this.f22995i = l(R.fraction.screen_grid_button_vertical_padding_height_tablet, i10);
        this.f22996j = 81;
        this.f22997k = -1;
        this.f22998l = l(R.fraction.screen_grid_cancel_save_button_top_margin_ratio_tablet, i10);
        this.f22999m = l(R.fraction.screen_grid_cancel_save_button_end_padding_ratio_tablet, i6);
    }

    @Override // ta.k
    public final int a() {
        return 0;
    }

    @Override // ta.k
    public final int b() {
        return this.f22996j;
    }

    @Override // ta.k
    public final int c() {
        return this.f22999m;
    }

    @Override // ta.k
    public final int d() {
        return this.f22998l;
    }

    @Override // ta.k
    public final int e() {
        return this.f22997k;
    }

    @Override // ta.k
    public final int f() {
        return this.f22992f;
    }

    @Override // ta.k
    public final int g() {
        return this.f22994h;
    }

    @Override // ta.k
    public final int h() {
        return this.f22993g;
    }

    @Override // ta.k
    public final int i() {
        return this.f22995i;
    }

    @Override // ta.k
    public final int j() {
        return this.f22991e;
    }

    @Override // ta.k
    public final int k() {
        return this.f22990d;
    }
}
