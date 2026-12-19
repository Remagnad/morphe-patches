package pa;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f19935e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f19936f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f19937g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f19938h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f19939i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(Context context, int i6, int i10) {
        super(context, i10);
        k.m(context, "context");
        this.f19935e = context.getResources().getConfiguration().orientation == 2 ? (i6 - ((int) this.f19924a.getResources().getDimension(R.dimen.search_bar_width_tablet_landscape))) / 2 : j(R.fraction.search_bar_padding_start_end_ratio, i6);
        this.f19936f = j(R.fraction.clean_up_button_container_height_ratio_tablet, i10);
        this.f19937g = j(R.fraction.clean_up_button_top_padding_ratio_tablet, i10);
        this.f19938h = j(R.fraction.drag_guide_view_top_panel_height_ratio_tablet, i10);
        this.f19939i = j(R.fraction.drag_guide_view_top_panel_text_top_margin_ratio_tablet, i10);
    }

    @Override // pa.c
    public final int a() {
        return this.f19936f;
    }

    @Override // pa.c
    public final int b() {
        return this.f19937g;
    }

    @Override // pa.c
    public final int c() {
        return this.f19938h;
    }

    @Override // pa.c
    public final int d() {
        return this.f19939i;
    }

    @Override // pa.c
    public final int e() {
        return 0;
    }

    @Override // pa.c
    public final int f() {
        return 0;
    }

    @Override // pa.c
    public final int g() {
        return 0;
    }

    @Override // pa.c
    public final int h() {
        return this.f19935e;
    }

    @Override // pa.c
    public final int i() {
        return 0;
    }
}
