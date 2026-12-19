package androidx.recyclerview.widget;

import android.content.Context;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.PathInterpolator;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends u0 {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ int f3453q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ Object f3454r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ t0(Object obj, Context context, int i6) {
        super(context);
        this.f3453q = i6;
        this.f3454r = obj;
    }

    @Override // androidx.recyclerview.widget.u0
    public final float d(DisplayMetrics displayMetrics) {
        int i6;
        switch (this.f3453q) {
            case 1:
                i6 = displayMetrics.densityDpi;
                break;
            case 2:
                i6 = displayMetrics.densityDpi;
                break;
            default:
                return 25.0f / displayMetrics.densityDpi;
        }
        return 100.0f / i6;
    }

    @Override // androidx.recyclerview.widget.u0
    public final int f(int i6) {
        switch (this.f3453q) {
            case 1:
                return Math.min(100, super.f(i6));
            default:
                return super.f(i6);
        }
    }

    @Override // androidx.recyclerview.widget.u0
    public final void k(View view, p2 p2Var, n2 n2Var) {
        int i6 = this.f3453q;
        Object obj = this.f3454r;
        switch (i6) {
            case 0:
                int iB = b(h(), view);
                int iC = c(i(), view);
                int iSqrt = (int) Math.sqrt((iC * iC) + (iB * iB));
                if (e(iSqrt) > 0) {
                    int i10 = (int) (((((double) iSqrt) * 2.0E-4d) + 0.44999998807907104d) * 1000.0d);
                    if (i10 > 800) {
                        i10 = 800;
                    }
                    PathInterpolator pathInterpolator = ((LinearLayoutManager) obj).F;
                    n2Var.f3329a = -iB;
                    n2Var.f3330b = -iC;
                    n2Var.f3331c = i10;
                    n2Var.f3333e = pathInterpolator;
                    n2Var.f3334f = true;
                }
                break;
            case 1:
                b1 b1Var = (b1) obj;
                int[] iArrB = b1Var.b(b1Var.f3123a.getLayoutManager(), view);
                int i11 = iArrB[0];
                int i12 = iArrB[1];
                int iE = e(Math.max(Math.abs(i11), Math.abs(i12)));
                if (iE > 0) {
                    DecelerateInterpolator decelerateInterpolator = this.f3470j;
                    n2Var.f3329a = i11;
                    n2Var.f3330b = i12;
                    n2Var.f3331c = iE;
                    n2Var.f3333e = decelerateInterpolator;
                    n2Var.f3334f = true;
                }
                break;
            default:
                super.k(view, p2Var, n2Var);
                break;
        }
    }
}
