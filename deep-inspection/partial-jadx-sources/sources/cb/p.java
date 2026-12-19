package cb;

import android.content.Context;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends q {
    public final int B;
    public final int C;
    public final int D;
    public final int E;
    public final int F;
    public final int G;
    public final int H;
    public final int I;
    public final int J;
    public final int K;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(Context context, int i6, int i10) {
        super(context, i6, i10);
        gi.k.m(context, "context");
        this.B = F(R.fraction.container_width_popup_large, i6);
        this.C = F(R.fraction.container_height_popup_large, i10);
        this.D = F(R.fraction.icon_tray_width_popup_large, i6);
        this.E = F(R.fraction.icon_tray_height_popup_large, i10);
        this.F = F(R.fraction.title_margin_start_popup_large, i6);
        this.G = F(R.fraction.option_btn_icon_size_popup_large, i6);
        this.H = F(R.fraction.add_apps_btn_margin_start_popup_large, i6);
        this.I = F(R.fraction.color_btn_margin_start_popup_large, i6);
        this.J = F(R.fraction.palette_width_popup_large, i6);
        this.K = F(R.fraction.palette_margin_start_popup_large, i6);
    }

    @Override // cb.q, cb.i
    public final int C() {
        return this.F;
    }

    @Override // cb.q, cb.i
    public final int a() {
        return this.H;
    }

    @Override // cb.q, cb.i
    public final int b() {
        return this.I;
    }

    @Override // cb.q, cb.i
    public final int c() {
        return this.C;
    }

    @Override // cb.q, cb.i
    public final int d() {
        return this.B;
    }

    @Override // cb.q, cb.i
    public final int f() {
        return this.E;
    }

    @Override // cb.q, cb.i
    public final int k() {
        return this.D;
    }

    @Override // cb.q, cb.i
    public final int m() {
        return this.G;
    }

    @Override // cb.q, cb.i
    public final int s() {
        return this.K;
    }

    @Override // cb.q, cb.i
    public final int u() {
        return this.J;
    }
}
