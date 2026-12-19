package ha;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12927e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d0 f12928h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f12929i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b0(d0 d0Var, int i6, int i10) {
        super(0);
        this.f12927e = i10;
        this.f12928h = d0Var;
        this.f12929i = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f12927e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            case 3:
                break;
            default:
                break;
        }
        return mo181invoke();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f12927e;
        d0 d0Var = this.f12928h;
        int i10 = this.f12929i;
        switch (i6) {
            case 0:
                return Integer.valueOf(d0Var.J(R.fraction.screen_grid_panel_scale_y_height_ratio_tablet, i10));
            case 1:
                return Integer.valueOf(d0Var.J(R.fraction.screen_grid_panel_scale_x_width_ratio_tablet, i10));
            case 2:
                return Integer.valueOf(d0Var.J(R.fraction.screen_grid_page_indicator_height_ratio_tablet, i10));
            case 3:
                return Integer.valueOf(d0Var.J(R.fraction.cell_gap_x_ratio_tablet, i10) / 2);
            default:
                return Integer.valueOf(d0Var.J(R.fraction.cell_gap_y_ratio_tablet, i10) / 2);
        }
    }
}
