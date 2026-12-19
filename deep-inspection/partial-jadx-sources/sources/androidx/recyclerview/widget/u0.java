package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes.dex */
public class u0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public RecyclerView f3462b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public x1 f3463c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f3464d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f3465e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View f3466f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f3468h;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PointF f3471k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final DisplayMetrics f3472l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f3474n;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3461a = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final n2 f3467g = new n2();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearInterpolator f3469i = new LinearInterpolator();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final DecelerateInterpolator f3470j = new DecelerateInterpolator();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f3473m = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f3475o = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f3476p = 0;

    public u0(Context context) {
        this.f3472l = context.getResources().getDisplayMetrics();
    }

    public static int a(int i6, int i10, int i11, int i12, int i13) {
        if (i13 == -1) {
            return i11 - i6;
        }
        if (i13 != 0) {
            if (i13 == 1) {
                return i12 - i10;
            }
            throw new IllegalArgumentException("snap preference should be one of the constants defined in SmoothScroller, starting with SNAP_");
        }
        int i14 = i11 - i6;
        if (i14 > 0) {
            return i14;
        }
        int i15 = i12 - i10;
        if (i15 < 0) {
            return i15;
        }
        return 0;
    }

    public final int b(int i6, View view) {
        x1 x1Var = this.f3463c;
        if (x1Var == null || !x1Var.h()) {
            return 0;
        }
        y1 y1Var = (y1) view.getLayoutParams();
        return a((view.getLeft() - x1.F(view)) - ((ViewGroup.MarginLayoutParams) y1Var).leftMargin, x1.M(view) + view.getRight() + ((ViewGroup.MarginLayoutParams) y1Var).rightMargin, x1Var.H(), x1Var.f3516t - x1Var.I(), i6);
    }

    public final int c(int i6, View view) {
        x1 x1Var = this.f3463c;
        if (x1Var == null || !x1Var.i()) {
            return 0;
        }
        y1 y1Var = (y1) view.getLayoutParams();
        return a((view.getTop() - x1.O(view)) - ((ViewGroup.MarginLayoutParams) y1Var).topMargin, x1.y(view) + view.getBottom() + ((ViewGroup.MarginLayoutParams) y1Var).bottomMargin, x1Var.J(), x1Var.f3517u - x1Var.G(), i6);
    }

    public float d(DisplayMetrics displayMetrics) {
        return 25.0f / displayMetrics.densityDpi;
    }

    public final int e(int i6) {
        return (int) Math.ceil(((double) f(i6)) / 0.3356d);
    }

    public int f(int i6) {
        float fAbs = Math.abs(i6);
        if (!this.f3473m) {
            this.f3474n = d(this.f3472l);
            this.f3473m = true;
        }
        return (int) Math.ceil(fAbs * this.f3474n);
    }

    public final PointF g(int i6) {
        Object obj = this.f3463c;
        if (obj instanceof o2) {
            return ((o2) obj).a(i6);
        }
        Log.w("SeslRecyclerView", "You should override computeScrollVectorForPosition when the LayoutManager does not implement " + o2.class.getCanonicalName());
        return null;
    }

    public int h() {
        PointF pointF = this.f3471k;
        if (pointF != null) {
            float f10 = pointF.x;
            if (f10 != 0.0f) {
                return f10 > 0.0f ? 1 : -1;
            }
        }
        return 0;
    }

    public int i() {
        PointF pointF = this.f3471k;
        if (pointF != null) {
            float f10 = pointF.y;
            if (f10 != 0.0f) {
                return f10 > 0.0f ? 1 : -1;
            }
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:47:0x00ef  */
    public final void j(int i6, int i10) {
        PointF pointFG;
        RecyclerView recyclerView = this.f3462b;
        if (this.f3461a == -1 || recyclerView == null) {
            l();
        }
        if (this.f3464d && this.f3466f == null && this.f3463c != null && (pointFG = g(this.f3461a)) != null) {
            float f10 = pointFG.x;
            if (f10 != 0.0f || pointFG.y != 0.0f) {
                recyclerView.scrollStep((int) Math.signum(f10), (int) Math.signum(pointFG.y), null);
            }
        }
        this.f3464d = false;
        View view = this.f3466f;
        n2 n2Var = this.f3467g;
        if (view != null) {
            if (this.f3462b.getChildLayoutPosition(view) == this.f3461a) {
                k(this.f3466f, recyclerView.mState, n2Var);
                n2Var.a(recyclerView);
                l();
            } else {
                Log.e("SeslRecyclerView", "Passed over target position while smooth scrolling.");
                this.f3466f = null;
            }
        }
        if (this.f3465e) {
            p2 p2Var = recyclerView.mState;
            if (this.f3462b.mLayout.A() == 0) {
                l();
            } else {
                int i11 = this.f3475o;
                int i12 = i11 - i6;
                if (i11 * i12 <= 0) {
                    i12 = 0;
                }
                this.f3475o = i12;
                int i13 = this.f3476p;
                int i14 = i13 - i10;
                if (i13 * i14 <= 0) {
                    i14 = 0;
                }
                this.f3476p = i14;
                if (i12 == 0 && i14 == 0) {
                    PointF pointFG2 = g(this.f3461a);
                    if (pointFG2 != null) {
                        float f11 = pointFG2.x;
                        if (f11 == 0.0f && pointFG2.y == 0.0f) {
                            n2Var.f3332d = this.f3461a;
                            l();
                        } else {
                            float f12 = pointFG2.y;
                            float fSqrt = (float) Math.sqrt((f12 * f12) + (f11 * f11));
                            float f13 = pointFG2.x / fSqrt;
                            pointFG2.x = f13;
                            float f14 = pointFG2.y / fSqrt;
                            pointFG2.y = f14;
                            this.f3471k = pointFG2;
                            this.f3475o = (int) (f13 * 10000.0f);
                            this.f3476p = (int) (f14 * 10000.0f);
                            int iF = f(10000);
                            int i15 = (int) (this.f3475o * 1.2f);
                            int i16 = (int) (this.f3476p * 1.2f);
                            LinearInterpolator linearInterpolator = this.f3469i;
                            n2Var.f3329a = i15;
                            n2Var.f3330b = i16;
                            n2Var.f3331c = (int) (iF * 1.2f);
                            n2Var.f3333e = linearInterpolator;
                            n2Var.f3334f = true;
                        }
                    } else {
                        n2Var.f3332d = this.f3461a;
                        l();
                    }
                }
            }
            boolean z2 = n2Var.f3332d >= 0;
            n2Var.a(recyclerView);
            if (z2 && this.f3465e) {
                this.f3464d = true;
                recyclerView.mViewFlinger.b();
            }
        }
    }

    public void k(View view, p2 p2Var, n2 n2Var) {
        int iB = b(h(), view);
        int iC = c(i(), view);
        int iE = e((int) Math.sqrt((iC * iC) + (iB * iB)));
        if (iE > 0) {
            DecelerateInterpolator decelerateInterpolator = this.f3470j;
            n2Var.f3329a = -iB;
            n2Var.f3330b = -iC;
            n2Var.f3331c = iE;
            n2Var.f3333e = decelerateInterpolator;
            n2Var.f3334f = true;
        }
    }

    public final void l() {
        if (this.f3465e) {
            this.f3465e = false;
            this.f3476p = 0;
            this.f3475o = 0;
            this.f3471k = null;
            this.f3462b.mState.f3363a = -1;
            this.f3466f = null;
            this.f3461a = -1;
            this.f3464d = false;
            x1 x1Var = this.f3463c;
            if (x1Var.f3507k == this) {
                x1Var.f3507k = null;
            }
            this.f3463c = null;
            this.f3462b = null;
        }
    }
}
