package ta;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class j extends k {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f22969d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f22970e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f22971f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f22972g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f22973h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f22974i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f22975j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f22976k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f22977l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f22978m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f22979n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Context context, int i6, int i10, WindowBounds windowBounds, SupportedGridStyle supportedGridStyle, int i11) {
        super(context, supportedGridStyle);
        if (i11 != 1) {
            gi.k.m(context, "context");
            gi.k.m(windowBounds, "windowBounds");
            gi.k.m(supportedGridStyle, "supportedGridStyle");
            this.f22969d = l(R.fraction.screen_grid_title_top_margin_ratio_fold_main, i10);
            this.f22970e = l(R.fraction.screen_grid_title_start_margin_ratio_fold_main, i6);
            this.f22971f = l(R.fraction.screen_grid_button_container_bottom_margin_ratio_fold_main, i10);
            this.f22972g = l(R.fraction.screen_grid_button_side_margin_width_ratio_fold_main, i6);
            this.f22973h = l(R.fraction.screen_grid_button_height_ratio_fold_main, i10);
            this.f22974i = l(R.fraction.screen_grid_button_vertical_padding_height_fold_main, i10);
            this.f22975j = 81;
            this.f22976k = -1;
            this.f22977l = l(R.fraction.screen_grid_cancel_save_button_top_margin_ratio_fold_main, i10);
            this.f22978m = l(R.fraction.screen_grid_cancel_save_button_side_margin_ratio_fold_main, i6);
            return;
        }
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(supportedGridStyle, "supportedGridStyle");
        super(context, supportedGridStyle);
        this.f22969d = l(R.fraction.screen_grid_title_top_margin_ratio, i10);
        this.f22970e = l(R.fraction.screen_grid_title_start_margin_ratio, i6);
        this.f22971f = l(R.fraction.screen_grid_button_container_bottom_margin_ratio, i10);
        this.f22972g = l(R.fraction.screen_grid_button_side_margin_width_ratio, i6);
        this.f22973h = l(R.fraction.screen_grid_button_height_ratio, i10);
        this.f22974i = l(R.fraction.screen_grid_button_vertical_padding_height, i10);
        this.f22975j = context.getResources().getConfiguration().orientation == 2 ? 8388661 : 81;
        this.f22976k = context.getResources().getConfiguration().orientation == 2 ? -2 : -1;
        this.f22977l = l(R.fraction.screen_grid_cancel_save_button_top_margin_ratio, i10);
        this.f22978m = l(R.fraction.screen_grid_cancel_save_button_side_margin_ratio, i6);
        this.f22979n = l(R.fraction.screen_grid_cancel_save_button_side_padding_ratio, i6);
    }

    @Override // ta.k
    public final int a() {
        return this.f22979n;
    }

    @Override // ta.k
    public int b() {
        return this.f22975j;
    }

    @Override // ta.k
    public int c() {
        return this.f22978m;
    }

    @Override // ta.k
    public final int d() {
        return this.f22977l;
    }

    @Override // ta.k
    public int e() {
        return this.f22976k;
    }

    @Override // ta.k
    public int f() {
        return this.f22971f;
    }

    @Override // ta.k
    public int g() {
        return this.f22973h;
    }

    @Override // ta.k
    public int h() {
        return this.f22972g;
    }

    @Override // ta.k
    public int i() {
        return this.f22974i;
    }

    @Override // ta.k
    public int j() {
        return this.f22970e;
    }

    @Override // ta.k
    public int k() {
        return this.f22969d;
    }
}
