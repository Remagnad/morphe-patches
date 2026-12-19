package cb;

import android.content.Context;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class d extends i {
    public final int A;
    public final int B;
    public final int C;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f4373d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f4374e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f4375f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f4376g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f4377h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f4378i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f4379j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f4380k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f4381l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f4382m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f4383n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f4384o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f4385p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f4386q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f4387r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f4388s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f4389t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f4390u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f4391v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f4392x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f4393y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f4394z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(int i6, Context context, int i10, int i11) {
        super(context, i6, i10);
        if (i11 != 1) {
            gi.k.m(context, "context");
            this.f4373d = F(R.fraction.icon_tray_width_fold_main, i6);
            this.f4374e = F(R.fraction.icon_tray_height_fold_main, i10);
            this.f4375f = F(R.fraction.icon_tray_margin_top_fold_main, i10);
            this.f4376g = F(R.fraction.icon_tray_horizontal_padding_fold_main, i6);
            this.f4377h = F(R.fraction.icon_tray_padding_top_fold_main, i10);
            this.f4378i = F(R.fraction.icon_tray_padding_bottom_fold_main, i10);
            this.f4379j = F(R.fraction.title_width_fold_main, i6);
            this.f4380k = F(R.fraction.title_height_fold_main, i10);
            this.f4381l = F(R.fraction.title_margin_top_fold_main, i10);
            this.f4382m = F(R.fraction.title_margin_start_fold_main, i6);
            this.f4383n = F(R.fraction.title_horizontal_padding, i6);
            this.f4384o = F(R.fraction.option_btn_icon_size_fold_main, i6);
            this.f4385p = F(R.fraction.option_btn_margin_top_fold_main, i10);
            this.f4386q = F(R.fraction.add_apps_btn_margin_start_fold_main, i6);
            this.f4387r = F(R.fraction.color_btn_margin_start_fold_main, i6);
            this.f4388s = F(R.fraction.palette_width_fold_main, i6);
            this.f4389t = F(R.fraction.palette_margin_start_fold_main, i6);
            this.f4390u = F(R.fraction.palette_margin_top_fold_main, i10);
            this.f4391v = F(R.fraction.palette_cancel_btn_gap_fold_main, i6);
            this.w = F(R.fraction.palette_color_btn_gap_fold_main, i6);
            this.f4392x = F(R.fraction.preview_size_fold_main, i10);
            this.f4393y = F(R.fraction.preview_margin_top_fold_main, i10);
            this.f4394z = F(R.fraction.preview_margin_start_fold_main, i6);
            this.A = F(R.fraction.page_indicator_height_fold_main, i10);
            this.B = F(R.fraction.page_indicator_margin_top_fold_main, i10);
            this.C = F(R.fraction.icon_horizontal_padding_fold_main, i6);
            return;
        }
        gi.k.m(context, "context");
        super(context, i6, i10);
        this.f4373d = F(R.fraction.icon_tray_width, i6);
        this.f4374e = F(R.fraction.icon_tray_height, i10);
        this.f4375f = F(R.fraction.icon_tray_margin_top, i10);
        this.f4376g = F(R.fraction.icon_tray_horizontal_padding, i6);
        this.f4377h = F(R.fraction.icon_tray_padding_top, i10);
        this.f4378i = F(R.fraction.icon_tray_padding_bottom, i10);
        this.f4379j = F(R.fraction.title_width, i6);
        this.f4380k = F(R.fraction.title_height, i10);
        this.f4381l = F(R.fraction.title_margin_top, i10);
        this.f4382m = F(R.fraction.title_margin_start, i6);
        this.f4383n = F(R.fraction.title_horizontal_padding, i6);
        this.f4384o = F(R.fraction.option_btn_icon_size, i6);
        this.f4385p = F(R.fraction.option_btn_margin_top, i10);
        this.f4386q = F(R.fraction.add_apps_btn_margin_start, i6);
        this.f4387r = F(R.fraction.color_btn_margin_start, i6);
        this.f4388s = F(R.fraction.palette_width, i6);
        this.f4389t = F(R.fraction.palette_margin_start, i6);
        this.f4390u = F(R.fraction.palette_margin_top, i10);
        this.f4391v = F(R.fraction.palette_cancel_btn_gap, i6);
        this.w = F(R.fraction.palette_color_btn_gap, i6);
        this.f4392x = F(R.fraction.preview_size, i10);
        this.f4393y = F(R.fraction.preview_margin_top, i10);
        this.f4394z = F(R.fraction.preview_margin_start, i6);
        this.A = F(R.fraction.page_indicator_height, i10);
        this.B = F(R.fraction.page_indicator_margin_top, i10);
        this.C = F(R.fraction.icon_horizontal_padding, i6);
    }

    @Override // cb.i
    public final int A() {
        return this.f4380k;
    }

    @Override // cb.i
    public final int B() {
        return this.f4383n;
    }

    @Override // cb.i
    public final int C() {
        return this.f4382m;
    }

    @Override // cb.i
    public final int D() {
        return this.f4381l;
    }

    @Override // cb.i
    public final int E() {
        return this.f4379j;
    }

    @Override // cb.i
    public int a() {
        return this.f4386q;
    }

    @Override // cb.i
    public int b() {
        return this.f4387r;
    }

    @Override // cb.i
    public int e() {
        return this.C;
    }

    @Override // cb.i
    public int f() {
        return this.f4374e;
    }

    @Override // cb.i
    public int g() {
        return this.f4376g;
    }

    @Override // cb.i
    public final int h() {
        return this.f4375f;
    }

    @Override // cb.i
    public final int i() {
        return this.f4378i;
    }

    @Override // cb.i
    public final int j() {
        return this.f4377h;
    }

    @Override // cb.i
    public int k() {
        return this.f4373d;
    }

    @Override // cb.i
    public final int l() {
        return this.f4385p;
    }

    @Override // cb.i
    public final int m() {
        return this.f4384o;
    }

    @Override // cb.i
    public final int n() {
        return this.A;
    }

    @Override // cb.i
    public final int p() {
        return this.B;
    }

    @Override // cb.i
    public final int q() {
        return this.f4391v;
    }

    @Override // cb.i
    public final int r() {
        return this.w;
    }

    @Override // cb.i
    public final int s() {
        return this.f4389t;
    }

    @Override // cb.i
    public final int t() {
        return this.f4390u;
    }

    @Override // cb.i
    public final int u() {
        return this.f4388s;
    }

    @Override // cb.i
    public final int x() {
        return this.f4394z;
    }

    @Override // cb.i
    public final int y() {
        return this.f4393y;
    }

    @Override // cb.i
    public final int z() {
        return this.f4392x;
    }
}
