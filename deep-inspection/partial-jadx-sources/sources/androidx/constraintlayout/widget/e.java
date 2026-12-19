package androidx.constraintlayout.widget;

import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ConstraintLayout f1520a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1521b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1522c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f1523d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1524e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f1525f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f1526g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ConstraintLayout f1527h;

    public e(ConstraintLayout constraintLayout, ConstraintLayout constraintLayout2) {
        this.f1527h = constraintLayout;
        this.f1520a = constraintLayout2;
    }

    public static boolean a(int i6, int i10, int i11) {
        if (i6 == i10) {
            return true;
        }
        int mode = View.MeasureSpec.getMode(i6);
        View.MeasureSpec.getSize(i6);
        int mode2 = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        if (mode2 == 1073741824) {
            return (mode == Integer.MIN_VALUE || mode == 0) && i11 == size;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0072  */
    /* JADX WARN: Code duplicated, block: B:74:0x00f3  */
    public final void b(g0.e eVar, h0.b bVar) {
        int iMakeMeasureSpec;
        int iMakeMeasureSpec2;
        int baseline;
        int iMax;
        int iMax2;
        int i6;
        boolean z2;
        int i10;
        if (eVar == null) {
            return;
        }
        if (eVar.f0 == 8) {
            bVar.f12582e = 0;
            bVar.f12583f = 0;
            bVar.f12584g = 0;
            return;
        }
        if (eVar.S == null) {
            return;
        }
        int i11 = bVar.f12578a;
        int i12 = bVar.f12579b;
        int i13 = bVar.f12580c;
        int i14 = bVar.f12581d;
        int i15 = this.f1521b + this.f1522c;
        int i16 = this.f1523d;
        View view = (View) eVar.f11373e0;
        int iG = b3.g(i11);
        g0.d dVar = eVar.J;
        g0.d dVar2 = eVar.H;
        if (iG == 0) {
            iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i13, 1073741824);
        } else if (iG == 1) {
            iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(this.f1525f, i16, -2);
        } else if (iG == 2) {
            iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(this.f1525f, i16, -2);
            boolean z3 = eVar.f11395r == 1;
            int i17 = bVar.f12587j;
            if (i17 == 1 || i17 == 2) {
                if (bVar.f12587j == 2 || !z3 || (z3 && (view.getMeasuredHeight() == eVar.i())) || eVar.y()) {
                    iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(eVar.o(), 1073741824);
                }
            }
        } else if (iG != 3) {
            iMakeMeasureSpec = 0;
        } else {
            int i18 = this.f1525f;
            int i19 = dVar2 != null ? dVar2.f11361g + 0 : 0;
            if (dVar != null) {
                i19 += dVar.f11361g;
            }
            iMakeMeasureSpec = ViewGroup.getChildMeasureSpec(i18, i16 + i19, -1);
        }
        int iG2 = b3.g(i12);
        if (iG2 == 0) {
            iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i14, 1073741824);
        } else if (iG2 == 1) {
            iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(this.f1526g, i15, -2);
        } else if (iG2 == 2) {
            iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(this.f1526g, i15, -2);
            boolean z9 = eVar.f11396s == 1;
            int i20 = bVar.f12587j;
            if (i20 == 1 || i20 == 2) {
                if (bVar.f12587j == 2 || !z9 || (z9 && (view.getMeasuredWidth() == eVar.o())) || eVar.z()) {
                    iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(eVar.i(), 1073741824);
                }
            }
        } else if (iG2 != 3) {
            iMakeMeasureSpec2 = 0;
        } else {
            int i21 = this.f1526g;
            int i22 = dVar2 != null ? eVar.I.f11361g + 0 : 0;
            if (dVar != null) {
                i22 += eVar.K.f11361g;
            }
            iMakeMeasureSpec2 = ViewGroup.getChildMeasureSpec(i21, i15 + i22, -1);
        }
        g0.f fVar = (g0.f) eVar.S;
        ConstraintLayout constraintLayout = this.f1527h;
        if (fVar != null && zn.a.o(constraintLayout.mOptimizationLevel, 256) && view.getMeasuredWidth() == eVar.o() && view.getMeasuredWidth() < fVar.o() && view.getMeasuredHeight() == eVar.i() && view.getMeasuredHeight() < fVar.i() && view.getBaseline() == eVar.Z && !eVar.x()) {
            if (a(eVar.F, iMakeMeasureSpec, eVar.o()) && a(eVar.G, iMakeMeasureSpec2, eVar.i())) {
                bVar.f12582e = eVar.o();
                bVar.f12583f = eVar.i();
                bVar.f12584g = eVar.Z;
                return;
            }
        }
        boolean z10 = i11 == 3;
        boolean z11 = i12 == 3;
        boolean z12 = i12 == 4 || i12 == 1;
        boolean z13 = i11 == 4 || i11 == 1;
        boolean z14 = z10 && eVar.V > 0.0f;
        boolean z15 = z11 && eVar.V > 0.0f;
        if (view == null) {
            return;
        }
        d dVar3 = (d) view.getLayoutParams();
        int i23 = bVar.f12587j;
        if (i23 != 1 && i23 != 2 && z10 && eVar.f11395r == 0 && z11 && eVar.f11396s == 0) {
            z2 = false;
            i10 = -1;
            baseline = 0;
            iMax = 0;
            iMax2 = 0;
        } else {
            view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
            eVar.F = iMakeMeasureSpec;
            eVar.G = iMakeMeasureSpec2;
            eVar.f11375g = false;
            int measuredWidth = view.getMeasuredWidth();
            int measuredHeight = view.getMeasuredHeight();
            baseline = view.getBaseline();
            int i24 = eVar.f11398u;
            iMax = i24 > 0 ? Math.max(i24, measuredWidth) : measuredWidth;
            int i25 = eVar.f11399v;
            if (i25 > 0) {
                iMax = Math.min(i25, iMax);
            }
            int i26 = eVar.f11400x;
            iMax2 = i26 > 0 ? Math.max(i26, measuredHeight) : measuredHeight;
            int i27 = eVar.f11401y;
            if (i27 > 0) {
                iMax2 = Math.min(i27, iMax2);
            }
            if (!zn.a.o(constraintLayout.mOptimizationLevel, 1)) {
                if (z14 && z12) {
                    iMax = (int) ((iMax2 * eVar.V) + 0.5f);
                } else if (z15 && z13) {
                    iMax2 = (int) ((iMax / eVar.V) + 0.5f);
                }
            }
            if (measuredWidth == iMax && measuredHeight == iMax2) {
                z2 = false;
            } else {
                if (measuredWidth != iMax) {
                    i6 = 1073741824;
                    iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMax, 1073741824);
                } else {
                    i6 = 1073741824;
                }
                int iMakeMeasureSpec3 = measuredHeight != iMax2 ? View.MeasureSpec.makeMeasureSpec(iMax2, i6) : iMakeMeasureSpec2;
                view.measure(iMakeMeasureSpec, iMakeMeasureSpec3);
                eVar.F = iMakeMeasureSpec;
                eVar.G = iMakeMeasureSpec3;
                z2 = false;
                eVar.f11375g = false;
                int measuredWidth2 = view.getMeasuredWidth();
                iMax2 = view.getMeasuredHeight();
                baseline = view.getBaseline();
                iMax = measuredWidth2;
            }
            i10 = -1;
        }
        boolean z16 = baseline != i10 ? true : z2;
        bVar.f12586i = (iMax == bVar.f12580c && iMax2 == bVar.f12581d) ? z2 : true;
        boolean z17 = dVar3.f1485c0 ? true : z16;
        if (z17 && baseline != -1 && eVar.Z != baseline) {
            bVar.f12586i = true;
        }
        bVar.f12582e = iMax;
        bVar.f12583f = iMax2;
        bVar.f12585h = z17;
        bVar.f12584g = baseline;
    }
}
