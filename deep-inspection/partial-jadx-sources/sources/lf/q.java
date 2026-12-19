package lf;

import android.graphics.Point;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17000e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r f17001h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q(r rVar, int i6) {
        super(0);
        this.f17000e = i6;
        this.f17001h = rVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        switch (this.f17000e) {
            case 0:
                return mo181invoke();
            case 1:
                return mo181invoke();
            case 2:
                return mo181invoke();
            case 3:
                return mo181invoke();
            case 4:
                return mo181invoke();
            case 5:
                return mo181invoke();
            case 6:
                return mo181invoke();
            case 7:
                return mo181invoke();
            case 8:
                return mo181invoke();
            case 9:
                return mo181invoke();
            case 10:
                return mo181invoke();
            case 11:
                return mo181invoke();
            case 12:
                return mo181invoke();
            case 13:
                return mo181invoke();
            case 14:
                return mo181invoke();
            case 15:
                return mo181invoke();
            case 16:
                return mo181invoke();
            case 17:
                return mo181invoke();
            case 18:
                return mo181invoke();
            case 19:
                return mo181invoke();
            case 20:
                return mo181invoke();
            case 21:
                return mo181invoke();
            case 22:
                r rVar = this.f17001h;
                return new Point((rVar.Q() - rVar.g()) - rVar.h(), ((rVar.j() - rVar.f()) - rVar.A()) - rVar.i());
            case 23:
                return mo181invoke();
            default:
                return mo181invoke();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f17000e;
        r rVar = this.f17001h;
        switch (i6) {
            case 2:
                return Integer.valueOf(rVar.A() - rVar.T());
            case 3:
                return Integer.valueOf(rVar.P(R.fraction.page_indicator_bottom_margin_in_screen_grid, rVar.j()));
            case 4:
                return Integer.valueOf(rVar.P(R.fraction.hotseat_bar_height_ratio, rVar.j()));
            case 5:
                return Integer.valueOf(rVar.P(R.fraction.page_edit_panel_height_ratio, rVar.j()));
            case 6:
                return Integer.valueOf(rVar.P(R.fraction.page_indicator_height_ratio_in_screen_grid, rVar.j()));
            case 7:
                return Integer.valueOf(rVar.P(R.fraction.page_indicator_height_ratio_in_page_edit, rVar.j()));
            case 8:
                return Integer.valueOf(((rVar.C() / 2) + rVar.A()) - ((rVar.D() / 2) + rVar.z()));
            case 9:
                return Integer.valueOf(((rVar.C() / 2) + rVar.A()) - ((rVar.E() / 2) + rVar.B()));
            case 10:
                return Integer.valueOf(rVar.v(rVar.P(R.fraction.plus_page_button_size_sw_ratio, rVar.Q())));
            case 11:
                return Integer.valueOf(rVar.P(R.fraction.screen_grid_panel_scale_y_height_ratio, rVar.j()));
            case 12:
                return Integer.valueOf(rVar.P(R.fraction.screen_grid_panel_scale_x_width_ratio, rVar.Q()));
            case 13:
                return Integer.valueOf((((int) (rVar.I() / rVar.k())) - rVar.R().x) / 2);
            case 14:
                return Integer.valueOf((((int) (rVar.H() / rVar.k())) - rVar.R().y) / 2);
            case 15:
            case 18:
            case 19:
            case 22:
            default:
                return Integer.valueOf(Math.max(rVar.n(), rVar.G()) + rVar.g());
            case 16:
                return Integer.valueOf(rVar.P(R.fraction.page_spacing_in_screen_grid, rVar.Q()));
            case 17:
                return Integer.valueOf(rVar.P(R.fraction.screen_grid_top_padding_height_ratio, rVar.j()));
            case 20:
                return Integer.valueOf(Math.max(rVar.n(), rVar.G()) + rVar.M());
            case 21:
                return Integer.valueOf(rVar.P(R.fraction.page_spacing_in_select, rVar.Q()));
            case 23:
                return Integer.valueOf(rVar.P(R.fraction.workspace_margin_bottom, rVar.j()));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        int i6 = this.f17000e;
        float fS = 0.0f;
        r rVar = this.f17001h;
        switch (i6) {
            case 0:
                if ((rVar.x() == 0 ? null : rVar) != null) {
                    float fR = rVar.r();
                    fS = ((rVar.s() + rVar.x()) - rVar.g()) - (((fR / rVar.t()) - fR) / 2);
                }
                return Float.valueOf(fS);
            case 1:
                float fQ = rVar.q();
                return Float.valueOf(((rVar.u() + rVar.y()) - rVar.i()) - (((fQ / rVar.t()) - fQ) / 2));
            case 15:
                return Float.valueOf((rVar.k() * ((Number) rVar.L.getValue()).intValue()) + rVar.J());
            case 18:
                if ((rVar.K() == 0 ? null : rVar) != null) {
                    float fI = rVar.I();
                    fS = ((((Number) rVar.L.getValue()).intValue() + rVar.K()) - rVar.g()) - (((fI / rVar.k()) - fI) / 2);
                }
                return Float.valueOf(fS);
            default:
                float fH = rVar.H();
                return Float.valueOf(((rVar.u() + rVar.L()) - rVar.i()) - (((fH / rVar.k()) - fH) / 2));
        }
    }
}
