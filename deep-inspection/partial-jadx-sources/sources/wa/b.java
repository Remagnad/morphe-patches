package wa;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends e {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f24960n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f24961o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f24962p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f24963q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f24964r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final float f24965s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final float f24966t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f24967u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final float f24968v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, int i6, int i10) {
        super(context, i6, i10);
        k.m(context, "context");
        this.f24960n = l(R.fraction.header_top_margin, i10);
        l(R.fraction.navi_bar_bottom_margin, i10);
        this.f24961o = k(R.dimen.done_button_height);
        this.f24962p = l(R.fraction.done_left_margin_fold, i6);
        l(R.fraction.done_button_width_fold, i6);
        this.f24963q = ((WindowBounds) this.f24973b.getValue()).getInsetsIgnoreCutout(context).bottom;
        this.f24964r = ((WindowBounds) this.f24973b.getValue()).getInsetsIgnoreCutout(context).top;
        this.f24965s = n(R.dimen.weight_done_button_fold);
        this.f24966t = n(R.dimen.weight_app_picker_view_fold);
        this.f24967u = l(R.fraction.picker_view_width_fold, i6);
        this.f24968v = n(R.dimen.weight_search_view_fold);
    }

    @Override // wa.e, wa.c
    public final float a() {
        return this.f24966t;
    }

    @Override // wa.e, wa.c
    public final int b() {
        return 0;
    }

    @Override // wa.e, wa.c
    public final int c() {
        return this.f24961o;
    }

    @Override // wa.e, wa.c
    public final float d() {
        return this.f24965s;
    }

    @Override // wa.e, wa.c
    public final int e() {
        return this.f24962p;
    }

    @Override // wa.e, wa.c
    public final int f() {
        return this.f24960n;
    }

    @Override // wa.e, wa.c
    public final int g() {
        return this.f24963q;
    }

    @Override // wa.e, wa.c
    public final int h() {
        return this.f24964r;
    }

    @Override // wa.e, wa.c
    public final int i() {
        return this.f24967u;
    }

    @Override // wa.e, wa.c
    public final Float j() {
        return Float.valueOf(this.f24968v);
    }

    @Override // wa.e, wa.c
    public final int m() {
        return 0;
    }
}
