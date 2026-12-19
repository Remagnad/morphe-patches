package wa;

import android.content.Context;
import android.graphics.Insets;
import android.view.WindowInsets;
import android.view.WindowManager;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24985b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24986c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24987d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f24988e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f24989f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f24990g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f24991h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f24992i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f24993j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f24994k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f24995l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(Context context, int i6, int i10, boolean z2) {
        super(context);
        k.m(context, "context");
        j jVarN = i4.e.n(context, 13);
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        Insets insetsIgnoringVisibility = ((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.captionBar() | WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        k.l(insetsIgnoringVisibility, "context.getSystemService…displayCutout()\n        )");
        boolean z3 = (context.getResources().getConfiguration().screenLayout & 15) <= 2;
        this.f24985b = l(R.fraction.header_top_margin_tablet, i10);
        l(R.fraction.navi_bar_bottom_margin, i10);
        this.f24986c = k(R.dimen.done_button_height);
        this.f24987d = l(R.fraction.done_left_margin_tablet, i6);
        this.f24988e = k(R.dimen.voice_margin_right_tablet);
        l(R.fraction.done_button_width_tablet, i6);
        this.f24989f = ((WindowBounds) jVarN.getValue()).getInsetsIgnoreCutout(context).bottom;
        this.f24990g = ((WindowBounds) jVarN.getValue()).getInsetsIgnoreCutout(context).top + insetsIgnoringVisibility.top;
        this.f24991h = n(R.dimen.weight_done_button_tablet);
        this.f24992i = n(R.dimen.weight_app_picker_view_tablet);
        this.f24993j = (!z2 || z3) ? l(R.fraction.picker_view_width_tablet, i6) : k(R.dimen.landscape_tablet_picker_view_width);
        this.f24994k = n(R.dimen.weight_search_view_tablet);
        this.f24995l = insetsIgnoringVisibility.top;
    }

    @Override // wa.c
    public final float a() {
        return this.f24992i;
    }

    @Override // wa.c
    public final int b() {
        return this.f24995l;
    }

    @Override // wa.c
    public final int c() {
        return this.f24986c;
    }

    @Override // wa.c
    public final float d() {
        return this.f24991h;
    }

    @Override // wa.c
    public final int e() {
        return this.f24987d;
    }

    @Override // wa.c
    public final int f() {
        return this.f24985b;
    }

    @Override // wa.c
    public final int g() {
        return this.f24989f;
    }

    @Override // wa.c
    public final int h() {
        return this.f24990g;
    }

    @Override // wa.c
    public final int i() {
        return this.f24993j;
    }

    @Override // wa.c
    public final Float j() {
        return Float.valueOf(this.f24994k);
    }

    @Override // wa.c
    public final int m() {
        return this.f24988e;
    }
}
