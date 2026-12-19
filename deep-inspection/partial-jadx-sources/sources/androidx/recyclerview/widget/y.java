package androidx.recyclerview.widget;

import android.animation.ValueAnimator;
import android.graphics.Rect;
import android.view.animation.LinearInterpolator;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class y implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3549e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3550h;

    public /* synthetic */ y(int i6, Object obj) {
        this.f3549e = i6;
        this.f3550h = obj;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x008d  */
    /* JADX WARN: Code duplicated, block: B:39:0x00d5  */
    @Override // java.lang.Runnable
    public final void run() {
        int iE;
        int iE2;
        int i6 = this.f3549e;
        boolean z2 = true;
        Object obj = this.f3550h;
        switch (i6) {
            case 0:
                c0 c0Var = (c0) obj;
                int i10 = c0Var.A;
                ValueAnimator valueAnimator = c0Var.f3156z;
                if (i10 == 1) {
                    valueAnimator.cancel();
                } else if (i10 != 2) {
                }
                c0Var.A = 3;
                valueAnimator.setFloatValues(((Float) valueAnimator.getAnimatedValue()).floatValue(), 0.0f);
                valueAnimator.setDuration(500);
                valueAnimator.start();
                break;
            case 1:
                n0 n0Var = (n0) obj;
                if (n0Var.f3306c != null) {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    long j10 = n0Var.C;
                    long j11 = j10 == Long.MIN_VALUE ? 0L : jCurrentTimeMillis - j10;
                    x1 layoutManager = n0Var.f3321r.getLayoutManager();
                    if (n0Var.B == null) {
                        n0Var.B = new Rect();
                    }
                    layoutManager.g(n0Var.B, n0Var.f3306c.itemView);
                    if (layoutManager.h()) {
                        int i11 = (int) (n0Var.f3313j + n0Var.f3311h);
                        int paddingLeft = (i11 - n0Var.B.left) - n0Var.f3321r.getPaddingLeft();
                        float f10 = n0Var.f3311h;
                        if ((f10 >= 0.0f || paddingLeft >= 0) && (f10 <= 0.0f || (paddingLeft = ((n0Var.f3306c.itemView.getWidth() + i11) + n0Var.B.right) - (n0Var.f3321r.getWidth() - n0Var.f3321r.getPaddingRight())) <= 0)) {
                            iE = 0;
                        } else {
                            iE = paddingLeft;
                        }
                    } else {
                        iE = 0;
                    }
                    if (layoutManager.i()) {
                        int i12 = (int) (n0Var.f3314k + n0Var.f3312i);
                        int paddingTop = (i12 - n0Var.B.top) - n0Var.f3321r.getPaddingTop();
                        float f11 = n0Var.f3312i;
                        if ((f11 >= 0.0f || paddingTop >= 0) && (f11 <= 0.0f || (paddingTop = ((n0Var.f3306c.itemView.getHeight() + i12) + n0Var.B.bottom) - (n0Var.f3321r.getHeight() - n0Var.f3321r.getPaddingBottom())) <= 0)) {
                            iE2 = 0;
                        } else {
                            iE2 = paddingTop;
                        }
                    } else {
                        iE2 = 0;
                    }
                    if (iE != 0) {
                        l0 l0Var = n0Var.f3316m;
                        RecyclerView recyclerView = n0Var.f3321r;
                        int width = n0Var.f3306c.itemView.getWidth();
                        n0Var.f3321r.getWidth();
                        iE = l0Var.e(recyclerView, width, iE, j11);
                    }
                    int i13 = iE;
                    if (iE2 != 0) {
                        l0 l0Var2 = n0Var.f3316m;
                        RecyclerView recyclerView2 = n0Var.f3321r;
                        int height = n0Var.f3306c.itemView.getHeight();
                        n0Var.f3321r.getHeight();
                        iE2 = l0Var2.e(recyclerView2, height, iE2, j11);
                    }
                    if (i13 == 0 && iE2 == 0) {
                        n0Var.C = Long.MIN_VALUE;
                        z2 = false;
                    } else {
                        if (n0Var.C == Long.MIN_VALUE) {
                            n0Var.C = jCurrentTimeMillis;
                        }
                        n0Var.f3321r.scrollBy(i13, iE2);
                    }
                    if (z2) {
                        t2 t2Var = n0Var.f3306c;
                        if (t2Var != null) {
                            n0Var.r(t2Var);
                        }
                        n0Var.f3321r.removeCallbacks(n0Var.f3322s);
                        RecyclerView recyclerView3 = n0Var.f3321r;
                        WeakHashMap weakHashMap = y0.y0.f25901a;
                        y0.k0.m(recyclerView3, this);
                    }
                }
                break;
            case 2:
                LinearInterpolator linearInterpolator = x2.f3518c0;
                ((x2) obj).t(0);
                break;
            default:
                ((StaggeredGridLayoutManager) obj).K0();
                break;
        }
    }
}
