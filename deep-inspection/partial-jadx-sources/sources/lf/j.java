package lf;

import android.graphics.Point;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16968e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k f16969h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(k kVar, int i6) {
        super(0);
        this.f16968e = i6;
        this.f16969h = kVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f16968e;
        k kVar = this.f16969h;
        switch (i6) {
            case 0:
                return Integer.valueOf(kVar.P(R.fraction.default_page_icon_container_width_fold_sync, kVar.f17004b));
            case 1:
                return Integer.valueOf(kVar.v(kVar.P(R.fraction.page_edit_scaled_page_top_padding_ratio_fold_sync, kVar.f17006c)));
            case 2:
                return Integer.valueOf(kVar.P(R.fraction.cell_gap_x_ratio_fold_sync, kVar.f17004b) / 2);
            case 3:
                return Integer.valueOf(kVar.P(R.fraction.cell_gap_y_ratio_fold_sync, kVar.f17006c) / 2);
            case 4:
                return Integer.valueOf(kVar.P(R.fraction.page_edit_scale_y_height_ratio_fold_sync, kVar.f17006c));
            case 5:
                return Integer.valueOf(kVar.P(R.fraction.page_edit_scale_x_width_ratio_fold_sync, kVar.f17004b));
            case 6:
                return Integer.valueOf(kVar.P(R.fraction.page_edit_horizontal_spacing_with_screen_fold_sync, kVar.f17004b));
            case 7:
                return Integer.valueOf(kVar.P(R.fraction.page_edit_top_padding_height_ratio_fold_sync, kVar.f17006c));
            case 8:
                return Integer.valueOf(kVar.P(R.fraction.page_indicator_bottom_margin_in_screen_grid_fold_sync, kVar.f17006c));
            case 9:
                return Integer.valueOf(kVar.P(R.fraction.page_edit_panel_height_ratio_fold_sync, kVar.f17006c));
            case 10:
                return Integer.valueOf(kVar.P(R.fraction.page_indicator_height_ratio_in_page_edit_fold_sync, kVar.f17006c));
            case 11:
                return Integer.valueOf(kVar.P(R.fraction.screen_grid_panel_scale_y_height_ratio_fold_sync, kVar.f17006c));
            case 12:
                return Integer.valueOf(kVar.P(R.fraction.screen_grid_panel_scale_x_width_ratio_fold_sync, kVar.f17004b));
            case 13:
                return Integer.valueOf(kVar.P(R.fraction.page_spacing_in_screen_grid_fold_sync, kVar.f17004b));
            case 14:
                return Integer.valueOf(kVar.P(R.fraction.screen_grid_horizontal_spacing_with_screen_fold_sync, kVar.f17004b));
            case 15:
                return Integer.valueOf(kVar.P(R.fraction.screen_grid_top_padding_height_ratio_fold_sync, kVar.f17006c));
            default:
                return Integer.valueOf(kVar.P(R.fraction.page_spacing_in_select_fold_sync, kVar.f17004b));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        switch (this.f16968e) {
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
            default:
                k kVar = this.f16969h;
                return new Point((kVar.f17004b - (kVar.X0 * 3)) / 2, ((kVar.f17006c - kVar.f()) - kVar.A()) - kVar.W0);
        }
    }
}
