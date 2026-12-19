package lf;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import f9.y1;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends h {
    public final int V0;
    public final int W0;
    public final int X0;
    public final mm.j Y0;
    public final mm.j Z0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public final mm.j f16970a1;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public final mm.j f16971b1;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public final mm.j f16972c1;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public final mm.j f16973d1;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public final mm.j f16974e1;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public final mm.j f16975f1;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public final mm.j f16976g1;
    public final mm.j h1;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public final mm.j f16977i1;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public final mm.j f16978j1;

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    public final mm.j f16979k1;

    /* JADX INFO: renamed from: l1, reason: collision with root package name */
    public final mm.j f16980l1;

    /* JADX INFO: renamed from: m1, reason: collision with root package name */
    public final mm.j f16981m1;

    /* JADX INFO: renamed from: n1, reason: collision with root package name */
    public final mm.j f16982n1;

    /* JADX INFO: renamed from: o1, reason: collision with root package name */
    public final mm.j f16983o1;

    /* JADX INFO: renamed from: p1, reason: collision with root package name */
    public final mm.j f16984p1;

    /* JADX INFO: renamed from: q1, reason: collision with root package name */
    public final mm.j f16985q1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.V0 = P(R.fraction.indicator_area_height_ratio_fold_sync, this.f17006c);
        this.W0 = P(R.fraction.page_top_padding_height_ratio_fold_sync, this.f17006c);
        this.X0 = P(R.fraction.page_side_padding_width_ratio_fold_sync, this.f17004b);
        this.Y0 = gi.k.G(new j(this, 2));
        this.Z0 = gi.k.G(new j(this, 3));
        this.f16970a1 = gi.k.G(new j(this, 17));
        this.f16971b1 = gi.k.G(new j(this, 0));
        this.f16972c1 = gi.k.G(new j(this, 4));
        this.f16973d1 = gi.k.G(new j(this, 5));
        this.f16974e1 = gi.k.G(new j(this, 11));
        this.f16975f1 = gi.k.G(new j(this, 12));
        this.f16976g1 = gi.k.G(new j(this, 13));
        this.h1 = gi.k.G(new j(this, 16));
        this.f16977i1 = gi.k.G(new j(this, 7));
        this.f16978j1 = gi.k.G(new j(this, 15));
        this.f16979k1 = gi.k.G(new j(this, 6));
        this.f16980l1 = gi.k.G(new j(this, 14));
        this.f16981m1 = gi.k.G(new j(this, 1));
        this.f16982n1 = gi.k.G(new j(this, 10));
        this.f16983o1 = gi.k.G(new j(this, 9));
        this.f16984p1 = gi.k.G(new j(this, 8));
        this.f16985q1 = gi.k.G(y1.E);
    }

    @Override // lf.h, lf.r
    public final int B() {
        return ((Number) this.f16983o1.getValue()).intValue();
    }

    @Override // lf.h, lf.w, lf.r
    public final int C() {
        return this.V0;
    }

    @Override // lf.h, lf.r
    public final int E() {
        return ((Number) this.f16982n1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int H() {
        return ((Number) this.f16974e1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int I() {
        return ((Number) this.f16975f1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int J() {
        return ((Number) this.f16976g1.getValue()).intValue();
    }

    @Override // lf.r
    public final int K() {
        return ((Number) this.f16980l1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int L() {
        return ((Number) this.f16978j1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int M() {
        return ((Number) this.h1.getValue()).intValue();
    }

    @Override // lf.r
    public final Point R() {
        return (Point) this.f16970a1.getValue();
    }

    @Override // lf.r
    public final int b() {
        return ((Number) this.f16971b1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int d() {
        return ((Number) this.f16981m1.getValue()).intValue();
    }

    @Override // lf.h, lf.w, lf.r
    public final int g() {
        return this.X0;
    }

    @Override // lf.h, lf.w, lf.r
    public final int i() {
        return this.W0;
    }

    @Override // lf.h, lf.r
    public final int l() {
        return ((Number) this.Y0.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int m() {
        return ((Number) this.Z0.getValue()).intValue();
    }

    @Override // lf.r
    public final int o() {
        return ((Number) this.f16985q1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int q() {
        return ((Number) this.f16972c1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int r() {
        return ((Number) this.f16973d1.getValue()).intValue();
    }

    @Override // lf.r
    public final int x() {
        return ((Number) this.f16979k1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int y() {
        return ((Number) this.f16977i1.getValue()).intValue();
    }

    @Override // lf.h, lf.r
    public final int z() {
        return ((Number) this.f16984p1.getValue()).intValue();
    }
}
