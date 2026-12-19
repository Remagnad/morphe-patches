package mc;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f17726b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f17727c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f17728d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f17729e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f17730f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f17731g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f17732h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(int i6, Context context, int i10, int i11) {
        super(context);
        if (i11 != 2) {
            k.m(context, "context");
            this.f17726b = b(R.fraction.overlay_apps_width_ratio_fold_cover, i6);
            this.f17727c = b(R.fraction.overlay_apps_height_ratio_fold_cover, i10);
            this.f17728d = b(R.fraction.overlay_apps_top_margin_fold_cover, i10);
            this.f17730f = a(R.dimen.search_bar_height_phone);
            this.f17731g = b(R.fraction.overlay_apps_search_bar_top_margin_ratio_fold_cover, i10);
            this.f17732h = b(R.fraction.overlay_apps_search_bar_horizontal_margin_ratio_fold_cover, i6);
            return;
        }
        k.m(context, "context");
        super(context);
        this.f17726b = b(R.fraction.overlay_apps_width_ratio, i6);
        this.f17727c = b(R.fraction.overlay_apps_height_ratio, i10);
        this.f17728d = b(R.fraction.overlay_apps_top_margin_phone, i10);
        this.f17730f = a(R.dimen.search_bar_height_phone);
        this.f17731g = b(R.fraction.overlay_apps_search_bar_top_margin_ratio_phone, i10);
        this.f17732h = b(R.fraction.overlay_apps_search_bar_horizontal_margin_ratio, i6);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, int i6, int i10, boolean z2, int i11) {
        super(context);
        if (i11 != 3) {
            k.m(context, "context");
            this.f17726b = b(R.fraction.overlay_apps_width_ratio_fold_main, i6);
            this.f17727c = b(R.fraction.overlay_apps_height_ratio_fold_main, i10);
            this.f17729e = z2 ? a(R.dimen.overlay_apps_bottom_margin) : 0;
            this.f17730f = a(R.dimen.search_bar_height_tablet);
            this.f17731g = b(R.fraction.overlay_apps_search_bar_top_margin_ratio_fold_main, i10);
            this.f17732h = b(R.fraction.overlay_apps_search_bar_horizontal_margin_ratio_fold_main, i6);
            return;
        }
        k.m(context, "context");
        super(context);
        this.f17726b = b(R.fraction.overlay_apps_width_ratio_tablet, i6);
        this.f17727c = b(R.fraction.overlay_apps_height_ratio_tablet, i10);
        this.f17729e = z2 ? a(R.dimen.overlay_apps_bottom_margin) : 0;
        this.f17730f = a(R.dimen.search_bar_height_tablet);
        this.f17731g = b(R.fraction.overlay_apps_search_bar_top_margin_ratio_tablet, i10);
        this.f17732h = b(R.fraction.overlay_apps_search_bar_horizontal_margin_ratio_tablet, i6);
    }
}
