package ha;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12940e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f12941h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f12942i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(int i6, g gVar) {
        super(0);
        this.f12940e = 3;
        this.f12942i = i6;
        this.f12941h = gVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f12940e;
        g gVar = this.f12941h;
        int i10 = this.f12942i;
        switch (i6) {
            case 0:
                return Integer.valueOf(gVar.J(R.fraction.screen_grid_panel_scale_y_height_ratio_fold_sync, i10));
            case 1:
                return Integer.valueOf(gVar.J(R.fraction.screen_grid_panel_scale_x_width_ratio_fold_sync, i10));
            default:
                return Integer.valueOf(gVar.J(R.fraction.screen_grid_page_indicator_height_ratio_fold_main, i10));
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(g gVar, int i6, int i10) {
        super(0);
        this.f12940e = i10;
        this.f12941h = gVar;
        this.f12942i = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        switch (this.f12940e) {
            case 0:
                return mo181invoke();
            case 1:
                return mo181invoke();
            case 2:
                return mo181invoke();
            default:
                g gVar = this.f12941h;
                float fL = ((this.f12942i - ((gVar.l() + gVar.q(gVar.l())) + gVar.X)) / 2.0f) - (gVar.Q - ((Number) gVar.f12977v.getValue()).intValue());
                if (gVar.f12961f) {
                    fL = -fL;
                }
                return Float.valueOf(fL);
        }
    }
}
