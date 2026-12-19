package ha;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12943e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f12944h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f12945i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(i iVar, int i6, int i10) {
        super(0);
        this.f12943e = i10;
        this.f12944h = iVar;
        this.f12945i = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f12943e) {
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
        int i6 = this.f12943e;
        i iVar = this.f12944h;
        int i10 = this.f12945i;
        switch (i6) {
            case 0:
                return Integer.valueOf(iVar.J(R.fraction.screen_grid_panel_scale_y_height_ratio_fold_front, i10));
            case 1:
                return Integer.valueOf(iVar.J(R.fraction.screen_grid_panel_scale_x_width_ratio_fold_front, i10));
            default:
                return Integer.valueOf(iVar.J(R.fraction.screen_grid_page_indicator_height_ratio_fold_front, i10));
        }
    }
}
