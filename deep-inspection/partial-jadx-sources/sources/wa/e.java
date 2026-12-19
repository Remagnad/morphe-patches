package wa;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.Map;
import mm.j;
import nm.u;

/* JADX INFO: loaded from: classes2.dex */
public class e extends c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f24973b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24974c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24975d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f24976e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f24977f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f24978g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f24979h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f24980i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float f24981j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f24982k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f24983l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Map f24984m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(Context context, int i6, int i10) {
        super(context);
        k.m(context, "context");
        j jVarN = i4.e.n(context, 12);
        this.f24973b = jVarN;
        this.f24974c = l(R.fraction.header_top_margin, i10);
        l(R.fraction.navi_bar_bottom_margin, i10);
        this.f24975d = k(R.dimen.done_button_height);
        this.f24976e = l(R.fraction.done_left_margin, i6);
        this.f24977f = k(R.dimen.voice_margin_right);
        l(R.fraction.done_button_width, i6);
        this.f24978g = ((WindowBounds) jVarN.getValue()).getInsetsIgnoreCutout(context).bottom;
        this.f24979h = ((WindowBounds) jVarN.getValue()).getInsetsIgnoreCutout(context).top;
        this.f24980i = n(R.dimen.weight_done_button);
        this.f24981j = n(R.dimen.weight_app_picker_view);
        this.f24982k = -1;
        this.f24983l = n(R.dimen.weight_search_view);
        Map mapU0 = u.u0(new mm.f(0, new a()), new mm.f(1, new a()), new mm.f(2, new a()), new mm.f(3, new a()), new mm.f(4, new a()));
        this.f24984m = mapU0;
        Object obj = mapU0.get(1);
        k.j(obj);
    }

    @Override // wa.c
    public float a() {
        return this.f24981j;
    }

    @Override // wa.c
    public int b() {
        return 0;
    }

    @Override // wa.c
    public int c() {
        return this.f24975d;
    }

    @Override // wa.c
    public float d() {
        return this.f24980i;
    }

    @Override // wa.c
    public int e() {
        return this.f24976e;
    }

    @Override // wa.c
    public int f() {
        return this.f24974c;
    }

    @Override // wa.c
    public int g() {
        return this.f24978g;
    }

    @Override // wa.c
    public int h() {
        return this.f24979h;
    }

    @Override // wa.c
    public int i() {
        return this.f24982k;
    }

    @Override // wa.c
    public Float j() {
        return Float.valueOf(this.f24983l);
    }

    @Override // wa.c
    public int m() {
        return this.f24977f;
    }
}
