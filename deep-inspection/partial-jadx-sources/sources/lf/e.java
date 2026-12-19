package lf;

import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16915e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f16916h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(f fVar, int i6) {
        super(0);
        this.f16915e = i6;
        this.f16916h = fVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f16915e;
        f fVar = this.f16916h;
        switch (i6) {
            case 0:
                return Integer.valueOf(fVar.P(R.fraction.default_page_icon_size_sw_ratio_fold_front, fVar.f17006c));
            case 1:
                return Integer.valueOf(fVar.P(R.fraction.default_page_icon_page_gap_ratio_fold_front, fVar.f17006c));
            case 2:
                return Integer.valueOf(fVar.v(fVar.P(R.fraction.page_edit_scaled_page_top_padding_ratio_fold_front, fVar.f17006c)));
            case 3:
                return Integer.valueOf(fVar.v(fVar.P(R.fraction.delete_page_bar_icon_size_sw_ratio_fold_front, fVar.f17006c)));
            case 4:
                return Integer.valueOf(fVar.P(R.fraction.cell_gap_x_ratio_fold_front, fVar.f17004b) / 2);
            case 5:
                return Integer.valueOf(fVar.P(R.fraction.cell_gap_y_ratio_fold_front, fVar.f17006c) / 2);
            case 6:
                return Integer.valueOf(fVar.P(R.fraction.page_edit_scale_x_width_ratio_fold_front, fVar.f17004b));
            case 7:
                return Integer.valueOf(fVar.P(R.fraction.page_indicator_bottom_margin_in_screen_grid_fold_front, fVar.f17006c));
            case 8:
                return Integer.valueOf(fVar.P(R.fraction.hotseat_bar_height_ratio_fold_front, fVar.f17006c));
            case 9:
                return Integer.valueOf(fVar.P(R.fraction.page_indicator_height_ratio_in_screen_grid_fold_front, fVar.f17006c));
            case 10:
                return Integer.valueOf(fVar.P(R.fraction.screen_grid_panel_scale_y_height_ratio_fold_front, fVar.f17006c));
            case 11:
                return Integer.valueOf(fVar.P(R.fraction.screen_grid_panel_scale_x_width_ratio_fold_front, fVar.f17004b));
            case 12:
                return Integer.valueOf(fVar.P(R.fraction.page_spacing_in_screen_grid_fold_front, fVar.f17004b));
            case 13:
                return Integer.valueOf(fVar.P(R.fraction.screen_grid_top_padding_height_ratio_fold_front, fVar.f17006c));
            case 14:
                return Integer.valueOf(fVar.P(R.fraction.page_spacing_in_select_fold_front, fVar.f17004b));
            default:
                return Integer.valueOf(fVar.P(R.fraction.workspace_margin_bottom_fold_front, fVar.f17006c));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f16915e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            case 3:
                break;
            case 4:
                break;
            case 5:
                break;
            case 6:
                break;
            case 7:
                break;
            case 8:
                break;
            case 9:
                break;
            case 10:
                break;
            case 11:
                break;
            case 12:
                break;
            case 13:
                break;
            case 14:
                break;
            default:
                break;
        }
        return mo181invoke();
    }
}
