package sb;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.FontScaleMapper;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f22374a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final WindowBounds f22375b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22376c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f22377d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f22378e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f22379f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f22380g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f22381h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f22382i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f22383j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f22384k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final mm.j f22385l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f22386m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f22387n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f22388o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f22389p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f22390q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f22391r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final mm.j f22392s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final mm.j f22393t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final mm.j f22394u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final mm.j f22395v;

    public f(Context context, WindowBounds windowBounds) {
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        this.f22374a = context;
        this.f22375b = windowBounds;
        this.f22376c = windowBounds.getBaseScreenSize().x;
        this.f22377d = windowBounds.getBaseScreenSize().y;
        this.f22378e = k.G(new e(this, 1));
        this.f22379f = k.G(new e(this, 0));
        this.f22380g = k.G(new e(this, 10));
        this.f22381h = k.G(new e(this, 6));
        this.f22382i = m(R.fraction.page_edit_button_gap, n()) / 2;
        this.f22383j = m(R.fraction.page_edit_panel_height_ratio, b());
        this.f22384k = k.G(new e(this, 2));
        this.f22385l = k.G(new e(this, 3));
        this.f22386m = k.G(new e(this, 4));
        this.f22387n = m(R.fraction.panel_side_margin_width_ratio, n()) - d();
        this.f22388o = m(R.fraction.page_edit_button_icon_spacing, b());
        this.f22389p = m(R.fraction.page_edit_button_padding_top_ratio, b());
        this.f22390q = (int) (FontScaleMapper.INSTANCE.getScaleValue(context) * context.getResources().getDimensionPixelSize(R.dimen.page_edit_button_text_size));
        this.f22391r = m(R.fraction.page_edit_button_icon_size, b());
        this.f22392s = k.G(new e(this, 8));
        this.f22393t = k.G(new e(this, 7));
        this.f22394u = k.G(new e(this, 9));
        this.f22395v = k.G(new e(this, 5));
    }

    public static final Drawable a(f fVar, int i6, int i10) {
        Context context = fVar.f22374a;
        Drawable drawableE = k9.c.E(context, i6);
        return drawableE != null ? new BitmapDrawable(context.getResources(), Bitmap.createScaledBitmap(k9.a.v0(drawableE, 0, 0, 7), i10, i10, true)) : context.getDrawable(i6);
    }

    public int b() {
        return this.f22377d;
    }

    public int c() {
        return ((Number) this.f22379f.getValue()).intValue();
    }

    public int d() {
        return this.f22382i;
    }

    public int e() {
        return this.f22391r;
    }

    public int f() {
        return this.f22388o;
    }

    public int g() {
        return this.f22389p;
    }

    public int h() {
        return this.f22390q;
    }

    public int i() {
        return ((Number) this.f22384k.getValue()).intValue();
    }

    public int j() {
        return this.f22383j;
    }

    public int k() {
        return this.f22387n;
    }

    public int l() {
        return ((Number) this.f22380g.getValue()).intValue();
    }

    public final int m(int i6, int i10) {
        return (int) this.f22374a.getResources().getFraction(i6, i10, 1);
    }

    public int n() {
        return this.f22376c;
    }
}
