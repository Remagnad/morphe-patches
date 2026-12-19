package ha;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12947e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k f12948h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f12949i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(k kVar, int i6, int i10) {
        super(0);
        this.f12947e = i10;
        this.f12948h = kVar;
        this.f12949i = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f12947e) {
            case 0:
                break;
            case 1:
                break;
            default:
                break;
        }
        return mo181invoke();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f12947e;
        k kVar = this.f12948h;
        int i10 = this.f12949i;
        switch (i6) {
            case 0:
                return Integer.valueOf(kVar.J(R.fraction.screen_grid_panel_scale_y_height_ratio_fold_main, i10));
            case 1:
                return Integer.valueOf(kVar.J(R.fraction.screen_grid_panel_scale_x_width_ratio_fold_main, i10));
            default:
                return Integer.valueOf(kVar.J(R.fraction.screen_grid_page_indicator_height_ratio_fold_main, i10));
        }
    }
}
