package lf;

import com.honeyspace.ui.common.FontScaleMapper;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16995e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r f16996h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(r rVar, int i6) {
        super(0);
        this.f16995e = i6;
        this.f16996h = rVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f16995e) {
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
                return mo181invoke();
            case 23:
                return mo181invoke();
            case 24:
                return mo181invoke();
            case 25:
                return mo181invoke();
            case 26:
                return mo181invoke();
            case 27:
                return mo181invoke();
            case 28:
                return mo181invoke();
            default:
                return mo181invoke();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f16995e;
        r rVar = this.f16996h;
        switch (i6) {
            case 0:
                return Integer.valueOf(rVar.P(R.fraction.default_page_icon_size_sw_ratio, rVar.j()));
            case 1:
                return Integer.valueOf((rVar.y() - rVar.a()) - rVar.c());
            case 2:
                return Integer.valueOf(rVar.a());
            case 3:
                return Integer.valueOf(rVar.P(R.fraction.default_page_icon_page_gap_ratio, rVar.j()));
            case 4:
                return Integer.valueOf(rVar.v(rVar.P(R.fraction.page_edit_scaled_page_top_padding_ratio, rVar.j())));
            case 5:
                return Integer.valueOf(rVar.v(rVar.P(R.fraction.delete_page_bar_icon_size_sw_ratio, rVar.j())));
            case 6:
                return Integer.valueOf(rVar.v(rVar.P(R.fraction.delete_page_divider_side_padding_ratio, rVar.r())) - rVar.s());
            case 7:
                return Integer.valueOf((rVar.j() - rVar.i()) - rVar.f());
            case 8:
                return Integer.valueOf(rVar.C());
            case 9:
                return Integer.valueOf(rVar.g());
            case 10:
                return Integer.valueOf(rVar.P(R.fraction.cell_gap_x_ratio, rVar.Q()) / 2);
            case 11:
                return Integer.valueOf(rVar.P(R.fraction.cell_gap_y_ratio, rVar.j()) / 2);
            case 12:
                return Integer.valueOf((rVar.n() - rVar.G()) / 2);
            case 13:
                return Integer.valueOf(rVar.v(rVar.O(R.dimen.minus_one_content_background_radius)));
            case 14:
                return Integer.valueOf(rVar.v(rVar.O(R.dimen.minus_one_content_spacing)));
            case 15:
                return Integer.valueOf((int) (FontScaleMapper.INSTANCE.getScaleValueForZoom(rVar.f17002a) * rVar.v(rVar.O(R.dimen.minus_one_content_title_text_size))));
            case 16:
                return Integer.valueOf((int) (FontScaleMapper.INSTANCE.getScaleValueForZoom(rVar.f17002a) * rVar.v(rVar.O(R.dimen.minus_one_disable_message_text_size))));
            case 17:
            case 27:
            default:
                return Integer.valueOf(rVar.P(R.fraction.page_edit_top_padding_height_ratio, rVar.j()));
            case 18:
                return Integer.valueOf(rVar.v(rVar.P(R.fraction.minus_one_switch_side_margin_ratio, rVar.Q())));
            case 19:
                return Integer.valueOf((int) (FontScaleMapper.INSTANCE.getScaleValue(rVar.f17002a) * rVar.O(R.dimen.minus_one_switch_text_size)));
            case 20:
                return Integer.valueOf(rVar.v(rVar.O(R.dimen.settings_contained_button_side_padding)));
            case 21:
                return Integer.valueOf(rVar.v(rVar.O(R.dimen.settings_contained_button_top_padding)));
            case 22:
                return Integer.valueOf((int) (FontScaleMapper.INSTANCE.getScaleValueForZoom(rVar.f17002a) * rVar.v(rVar.O(R.dimen.minus_one_disable_message_text_size))));
            case 23:
                return Integer.valueOf(rVar.P(R.fraction.page_edit_scale_y_height_ratio, rVar.j()));
            case 24:
                return Integer.valueOf(rVar.P(R.fraction.page_edit_scale_x_width_ratio, rVar.Q()));
            case 25:
                return Integer.valueOf((rVar.v(rVar.r()) - rVar.R().x) / 2);
            case 26:
                return Integer.valueOf((rVar.d() + (rVar.v(rVar.q()) - rVar.R().y)) / 2);
            case 28:
                return Integer.valueOf(rVar.P(R.fraction.page_spacing_in_page_edit, rVar.Q()));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        int i6 = this.f16995e;
        r rVar = this.f16996h;
        switch (i6) {
            case 17:
                return Float.valueOf(1 / rVar.t());
            default:
                return Float.valueOf((rVar.t() * rVar.s()) + rVar.w());
        }
    }
}
