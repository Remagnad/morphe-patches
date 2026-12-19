package ff;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends b {
    public final int A;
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

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11188e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f11189f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f11190g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f11191h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f11192i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f11193j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f11194k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f11195l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f11196m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f11197n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f11198o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f11199p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f11200q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f11201r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f11202s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f11203t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f11204u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f11205v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f11206x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f11207y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f11208z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(int i6, Context context, int i10, int i11) {
        super(context, i6, i10);
        this.f11188e = i11;
        if (i11 == 1) {
            k.m(context, "context");
            super(context, i6, i10);
            this.f11189f = a(R.fraction.list_header_height, i10);
            this.f11190g = a(R.fraction.list_header_top_margin, i10);
            this.f11192i = a(R.fraction.header_icon_size, i10);
            this.f11193j = a(R.fraction.header_icon_start_margin, i6);
            this.f11194k = a(R.fraction.header_label_start_margin, i6);
            this.f11195l = a(R.fraction.header_count_end_margin, i6);
            this.f11196m = a(R.fraction.header_toggle_end_margin, i6);
            this.f11197n = a(R.fraction.expand_cell_top_margin_fold, i10);
            this.f11198o = a(R.fraction.expand_cell_top_margin_fold, i10);
            this.f11199p = a(R.fraction.expand_container_horizontal_padding, i6);
            this.f11200q = a(R.fraction.expand_cell_horizontal_padding, i6);
            this.f11201r = b(R.dimen.expand_cell_vertical_padding);
            this.f11202s = a(R.fraction.list_expand_horizontal_padding, i6);
            this.f11203t = a(R.fraction.list_expand_top_padding, i10);
            this.f11204u = a(R.fraction.add_widget_height, i10);
            this.f11205v = a(R.fraction.add_widget_width, i6);
            this.w = a(R.fraction.add_widget_handle_height, i10);
            this.f11206x = a(R.fraction.add_widget_count_end_margin, i6);
            a(R.fraction.widget_search_top_margin, i10);
            this.A = a(R.fraction.widget_search_horizontal_margin, i6);
            this.B = a(R.fraction.widget_search_horizontal_padding, i6);
            this.C = a(R.fraction.widget_search_padding_end, i6);
            this.D = a(R.fraction.header_label_width, i6);
            b(R.dimen.badge_icon_size);
            this.G = a(R.fraction.page_side_padding_width_ratio, i6);
            this.H = a(R.fraction.page_top_padding_height_ratio, i10);
            this.I = a(R.fraction.indicator_area_height_ratio, i10);
            this.J = a(R.fraction.page_top_padding_height_ratio_for_grid, i10);
            this.K = a(R.fraction.page_bottom_padding_height_ratio_for_grid, i10);
            return;
        }
        if (i11 != 2) {
            k.m(context, "context");
            this.f11189f = a(R.fraction.list_header_height_fold, i10);
            this.f11190g = a(R.fraction.list_header_top_margin, i10);
            this.f11192i = a(R.fraction.header_icon_size_fold, i10);
            this.f11193j = a(R.fraction.header_icon_start_margin_fold, i6);
            this.f11194k = a(R.fraction.header_label_start_margin_fold, i6);
            this.f11195l = a(R.fraction.header_count_end_margin_fold, i6);
            this.f11196m = a(R.fraction.header_toggle_end_margin, i6);
            this.f11197n = a(R.fraction.expand_cell_top_margin_fold, i10);
            this.f11198o = a(R.fraction.expand_cell_top_margin_fold, i10);
            this.f11199p = a(R.fraction.expand_container_horizontal_padding, i6);
            this.f11200q = a(R.fraction.expand_cell_horizontal_padding, i6);
            this.f11201r = b(R.dimen.expand_cell_vertical_padding);
            this.f11202s = a(R.fraction.list_expand_horizontal_padding_fold, i6);
            this.f11203t = a(R.fraction.list_expand_top_padding_fold, i10);
            this.f11204u = a(R.fraction.add_widget_height, i10);
            this.f11205v = a(R.fraction.add_widget_width, i6);
            this.w = a(R.fraction.add_widget_handle_height, i10);
            this.f11206x = a(R.fraction.add_widget_count_end_margin, i6);
            a(R.fraction.widget_search_top_margin, i10);
            this.A = a(R.fraction.widget_search_horizontal_margin, i6);
            this.B = a(R.fraction.widget_search_horizontal_padding, i6);
            this.C = a(R.fraction.widget_search_padding_end, i6);
            this.D = a(R.fraction.header_label_width, i6);
            b(R.dimen.badge_icon_size);
            this.G = a(R.fraction.page_side_padding_width_ratio_fold_main, i6);
            this.H = a(R.fraction.page_top_padding_height_ratio_fold_main, i10);
            this.I = a(R.fraction.indicator_area_height_ratio_fold_main, i10);
            this.J = a(R.fraction.page_top_padding_height_ratio_fold_front_for_grid, i10);
            this.K = a(R.fraction.page_bottom_padding_height_ratio_fold_front_for_grid, i10);
            return;
        }
        k.m(context, "context");
        super(context, i6, i10);
        this.f11189f = a(R.fraction.list_header_height_tablet, i10);
        this.f11190g = a(R.fraction.list_header_top_margin_tablet, i10);
        this.f11191h = a(R.fraction.list_header_bottom_margin_tablet, i10);
        this.f11192i = a(R.fraction.header_icon_size_tablet, i10);
        this.f11193j = a(R.fraction.header_icon_start_margin_tablet, i6);
        this.f11194k = a(R.fraction.header_label_start_margin_tablet, i6);
        this.f11195l = a(R.fraction.header_count_end_margin_tablet, i6);
        this.f11196m = a(R.fraction.header_toggle_end_margin_tablet, i6);
        this.f11197n = a(R.fraction.expand_cell_margin_top_tablet, i10);
        this.f11198o = a(R.fraction.expand_cell_margin_top_shortcut_tablet, i10);
        this.f11199p = a(R.fraction.expand_container_horizontal_padding_tablet, i6);
        this.f11200q = a(R.fraction.expand_cell_horizontal_padding_tablet, i6);
        this.f11201r = b(R.dimen.expand_cell_vertical_padding_tablet);
        this.f11202s = a(R.fraction.list_expand_horizontal_padding_tablet, i6);
        this.f11203t = a(R.fraction.list_expand_top_padding_tablet, i10);
        this.f11204u = a(R.fraction.add_widget_height_tablet, i10);
        this.f11205v = a(R.fraction.add_widget_width_tablet, i6);
        this.w = a(R.fraction.add_widget_handle_height, i10);
        this.f11206x = a(R.fraction.add_widget_count_end_margin_tablet, i6);
        this.f11207y = a(R.fraction.header_listView_width_tablet, i6);
        this.f11208z = a(R.fraction.widget_list_view_width_tablet, i6);
        a(R.fraction.widget_search_top_margin, i10);
        this.B = a(R.fraction.widget_search_horizontal_padding_tablet, i6);
        this.C = a(R.fraction.widget_search_padding_tablet_end, i6);
        this.D = a(R.fraction.header_label_width_tablet, i6);
        this.E = a(R.fraction.widget_container_width, i6);
        this.F = a(R.fraction.widget_search_bar_margin_top_tablet, i6);
        b(R.dimen.badge_icon_size);
        this.G = a(R.fraction.page_side_padding_width_ratio_tablet, i6);
        this.H = a(R.fraction.page_top_padding_height_ratio_tablet, i10);
        this.I = a(R.fraction.indicator_area_height_ratio_tablet, i10);
        this.J = a(R.fraction.page_top_padding_height_ratio_for_grid_tablet, i10);
        this.K = a(R.fraction.page_bottom_padding_height_ratio_for_grid_tablet, i10);
    }
}
