package ha;

import android.content.Context;
import android.graphics.Point;
import android.util.TypedValue;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public abstract class n {
    public final mm.j A;
    public final mm.j B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f12956a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f12957b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12958c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final WindowBounds f12959d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f12960e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f12961f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f12962g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f12963h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mm.j f12964i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final mm.j f12965j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f12966k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f12967l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f12968m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f12969n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f12970o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f12971p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f12972q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f12973r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final mm.j f12974s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final mm.j f12975t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final mm.j f12976u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final mm.j f12977v;
    public final mm.j w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final mm.j f12978x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final mm.j f12979y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f12980z;

    public /* synthetic */ n(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point) {
        this(context, i6, i10, windowBounds, j4Var, point, 1);
    }

    public int A() {
        return ((Number) this.f12964i.getValue()).intValue();
    }

    public abstract int B();

    public final int C() {
        return ((Number) this.f12976u.getValue()).intValue();
    }

    public int D() {
        return ((Number) this.f12965j.getValue()).intValue();
    }

    public int E() {
        return this.f12956a.getResources().getDimensionPixelSize(R.dimen.search_bar_container_height);
    }

    public int F() {
        return ((Number) this.f12975t.getValue()).intValue();
    }

    public int G() {
        return 0;
    }

    public final TypedValue H(int i6) {
        TypedValue typedValue = new TypedValue();
        this.f12956a.getResources().getValue(i6, typedValue, true);
        return typedValue;
    }

    public final int I(int i6) {
        return (int) this.f12956a.getResources().getDimension(i6);
    }

    public final int J(int i6, int i10) {
        return (int) this.f12956a.getResources().getFraction(i6, i10, 1);
    }

    public abstract int K();

    public abstract float a();

    public int b() {
        return this.f12970o;
    }

    public abstract int c();

    public int d() {
        return this.f12969n;
    }

    public int e() {
        return ((((this.f12958c + 0) - h()) - this.f12959d.getInsets().top) - d()) - b();
    }

    public final int f() {
        int i6 = (this.f12957b - i()) - j();
        int i10 = i();
        int i11 = this.f12960e;
        return ((i6 - ((i11 - 1) * i10)) / i11) - (c() * 2);
    }

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public abstract int j();

    public int k() {
        return ((Number) this.f12979y.getValue()).intValue();
    }

    public int l() {
        return ((Number) this.f12978x.getValue()).intValue();
    }

    public int m() {
        return this.f12973r;
    }

    public abstract int n();

    public final int o() {
        return ((Number) this.w.getValue()).intValue();
    }

    public int p() {
        return (this.f12958c - this.f12959d.getInsets().top) - q(k());
    }

    public final int q(int i6) {
        return (int) (i6 / u());
    }

    public abstract float r();

    public abstract int s();

    public float t() {
        return ((Number) this.f12980z.getValue()).floatValue();
    }

    public abstract float u();

    public float v() {
        return 0.0f;
    }

    public int w() {
        return this.f12971p;
    }

    public int x() {
        return this.f12972q;
    }

    public abstract int y();

    public abstract int z();

    public n(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point, int i11) {
        int i12;
        int iE;
        float f10;
        float f11;
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        this.f12956a = context;
        this.f12957b = i6;
        this.f12958c = i10;
        this.f12959d = windowBounds;
        this.f12960e = i11;
        int i13 = 0;
        int i14 = 1;
        this.f12961f = android.support.v4.media.e.i(context) == 1;
        int i15 = 2;
        this.f12962g = context.getResources().getConfiguration().orientation == 2;
        this.f12963h = gi.k.G(new m(this, 13));
        this.f12964i = gi.k.G(new m(this, 8));
        this.f12965j = gi.k.G(new m(this, 10));
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.workspace_tab_button_side_margin);
        this.f12966k = dimensionPixelSize;
        int width = windowBounds.getWidth() - (dimensionPixelSize * 2);
        int i16 = 4;
        int i17 = 3;
        this.f12967l = (width / 4) * 3;
        this.f12968m = H(R.dimen.select_cell_layout_scale_ratio).getFloat();
        if (i6 > i10) {
            i12 = (int) (j4Var.c(point).f12926c * i10);
            iE = E();
        } else {
            i12 = (int) (j4Var.c(point).f12924a * i10);
            iE = E();
        }
        this.f12969n = iE + i12;
        if (i6 > i10) {
            j4Var.c(point);
            f11 = i10;
            f10 = 0.0f;
        } else {
            b bVarC = j4Var.c(point);
            f10 = i10;
            f11 = bVarC.f12925b;
        }
        this.f12970o = (int) (f11 * f10);
        this.f12971p = J(R.fraction.cell_gap_x_ratio, i6) / 2;
        this.f12972q = J(R.fraction.cell_gap_y_ratio, i10) / 2;
        this.f12973r = J(R.fraction.screen_grid_page_spacing_ratio, i6);
        this.f12974s = gi.k.G(new m(this, 6));
        this.f12975t = gi.k.G(new m(this, 11));
        this.f12976u = gi.k.G(new m(this, 9));
        this.f12977v = gi.k.G(new m(this, i15));
        this.w = gi.k.G(new m(this, i17));
        this.f12978x = gi.k.G(new m(this, i14));
        this.f12979y = gi.k.G(new m(this, i13));
        this.f12980z = gi.k.G(new m(this, 5));
        gi.k.G(new m(this, i16));
        this.A = gi.k.G(new m(this, 12));
        this.B = gi.k.G(new m(this, 7));
    }
}
