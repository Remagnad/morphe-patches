package androidx.recyclerview.widget;

import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.widget.OverScroller;
import android.widget.Scroller;

/* JADX INFO: loaded from: classes.dex */
public class b1 extends a2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public RecyclerView f3123a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final z2 f3124b = new z2(this);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public z0 f3125c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public z0 f3126d;

    public static int c(View view, a1 a1Var) {
        return ((a1Var.e(view) / 2) + a1Var.f(view)) - ((a1Var.k() / 2) + a1Var.j());
    }

    public static View d(x1 x1Var, a1 a1Var) {
        int iA = x1Var.A();
        View view = null;
        if (iA == 0) {
            return null;
        }
        int iK = (a1Var.k() / 2) + a1Var.j();
        int i6 = Integer.MAX_VALUE;
        for (int i10 = 0; i10 < iA; i10++) {
            View viewZ = x1Var.z(i10);
            int iAbs = Math.abs(((a1Var.e(viewZ) / 2) + a1Var.f(viewZ)) - iK);
            if (iAbs < i6) {
                view = viewZ;
                i6 = iAbs;
            }
        }
        return view;
    }

    public final void a(RecyclerView recyclerView) {
        RecyclerView recyclerView2 = this.f3123a;
        if (recyclerView2 == recyclerView) {
            return;
        }
        z2 z2Var = this.f3124b;
        if (recyclerView2 != null) {
            recyclerView2.removeOnScrollListener(z2Var);
            this.f3123a.setOnFlingListener(null);
        }
        this.f3123a = recyclerView;
        if (recyclerView != null) {
            if (recyclerView.getOnFlingListener() != null) {
                throw new IllegalStateException("An instance of OnFlingListener already set.");
            }
            this.f3123a.addOnScrollListener(z2Var);
            this.f3123a.setOnFlingListener(this);
            new Scroller(this.f3123a.getContext(), new DecelerateInterpolator());
            new OverScroller(this.f3123a.getContext());
            h();
        }
    }

    public final int[] b(x1 x1Var, View view) {
        int[] iArr = new int[2];
        if (x1Var.h()) {
            iArr[0] = c(view, f(x1Var));
        } else {
            iArr[0] = 0;
        }
        if (x1Var.i()) {
            iArr[1] = c(view, g(x1Var));
        } else {
            iArr[1] = 0;
        }
        return iArr;
    }

    public View e(x1 x1Var) {
        if (x1Var.i()) {
            return d(x1Var, g(x1Var));
        }
        if (x1Var.h()) {
            return d(x1Var, f(x1Var));
        }
        return null;
    }

    public final a1 f(x1 x1Var) {
        z0 z0Var = this.f3126d;
        if (z0Var == null || z0Var.f3105a != x1Var) {
            this.f3126d = a1.a(x1Var);
        }
        return this.f3126d;
    }

    public final a1 g(x1 x1Var) {
        z0 z0Var = this.f3125c;
        if (z0Var == null || z0Var.f3105a != x1Var) {
            this.f3125c = a1.c(x1Var);
        }
        return this.f3125c;
    }

    public final void h() {
        x1 layoutManager;
        View viewE;
        RecyclerView recyclerView = this.f3123a;
        if (recyclerView == null || (layoutManager = recyclerView.getLayoutManager()) == null || (viewE = e(layoutManager)) == null) {
            return;
        }
        int[] iArrB = b(layoutManager, viewE);
        int i6 = iArrB[0];
        if (i6 == 0 && iArrB[1] == 0) {
            return;
        }
        this.f3123a.smoothScrollBy(i6, iArrB[1]);
    }
}
