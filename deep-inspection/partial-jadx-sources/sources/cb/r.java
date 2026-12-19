package cb;

import android.content.Context;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends q {
    public final int B;
    public final int C;
    public final int D;
    public final int E;
    public final int F;
    public final int G;
    public final int H;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(Context context, int i6, int i10) {
        super(context, i6, i10);
        gi.k.m(context, "context");
        this.B = F(R.fraction.container_height_popup_small, i10);
        this.C = F(R.fraction.icon_tray_height_popup_small, i10);
        this.D = F(R.fraction.option_btn_icon_size_popup_small, i6);
        this.E = F(R.fraction.title_height_popup_small, i10);
        this.F = F(R.fraction.title_margin_top_popup_small, i10);
        this.G = F(R.fraction.palette_width_popup_small, i6);
        this.H = F(R.fraction.page_indicator_height_popup_small, i10);
    }

    @Override // cb.q, cb.i
    public final int A() {
        return this.E;
    }

    @Override // cb.q, cb.i
    public final int D() {
        return this.F;
    }

    @Override // cb.q, cb.i
    public final int c() {
        return this.B;
    }

    @Override // cb.q, cb.i
    public final int f() {
        return this.C;
    }

    @Override // cb.q, cb.i
    public final int m() {
        return this.D;
    }

    @Override // cb.q, cb.i
    public final int n() {
        return this.H;
    }

    @Override // cb.q, cb.i
    public final int u() {
        return this.G;
    }
}
