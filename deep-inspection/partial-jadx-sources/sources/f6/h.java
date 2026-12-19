package f6;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.appbar.AppBarLayout;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public abstract class h extends m {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f10356c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f10357d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10358e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10359f;

    public h() {
        this.f10356c = new Rect();
        this.f10357d = new Rect();
        this.f10358e = 0;
    }

    @Override // k0.c
    public final boolean j(CoordinatorLayout coordinatorLayout, View view, int i6, int i10, int i11) {
        AppBarLayout appBarLayoutW;
        y1 lastWindowInsets;
        int i12 = view.getLayoutParams().height;
        if ((i12 != -1 && i12 != -2) || (appBarLayoutW = AppBarLayout.ScrollingViewBehavior.w(coordinatorLayout.k(view))) == null) {
            return false;
        }
        int size = View.MeasureSpec.getSize(i11);
        if (size > 0) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (k0.b(appBarLayoutW) && (lastWindowInsets = coordinatorLayout.getLastWindowInsets()) != null) {
                size += lastWindowInsets.a() + lastWindowInsets.d();
            }
        } else {
            size = coordinatorLayout.getHeight();
        }
        int totalScrollRange = appBarLayoutW.getTotalScrollRange() + size;
        int measuredHeight = appBarLayoutW.getMeasuredHeight();
        view.setTranslationY(0.0f);
        int i13 = totalScrollRange - measuredHeight;
        coordinatorLayout.s(view, i6, i10, View.MeasureSpec.makeMeasureSpec(i13 >= 0 ? i13 : 0, i12 == -1 ? 1073741824 : Integer.MIN_VALUE));
        return true;
    }

    @Override // f6.m
    public final void u(CoordinatorLayout coordinatorLayout, View view, int i6) {
        AppBarLayout appBarLayoutW = AppBarLayout.ScrollingViewBehavior.w(coordinatorLayout.k(view));
        if (appBarLayoutW == null) {
            coordinatorLayout.r(i6, view);
            this.f10358e = 0;
            return;
        }
        k0.f fVar = (k0.f) view.getLayoutParams();
        int paddingLeft = coordinatorLayout.getPaddingLeft() + ((ViewGroup.MarginLayoutParams) fVar).leftMargin;
        int bottom = appBarLayoutW.getBottom() + ((ViewGroup.MarginLayoutParams) fVar).topMargin;
        int width = (coordinatorLayout.getWidth() - coordinatorLayout.getPaddingRight()) - ((ViewGroup.MarginLayoutParams) fVar).rightMargin;
        int bottom2 = ((appBarLayoutW.getBottom() + coordinatorLayout.getHeight()) - coordinatorLayout.getPaddingBottom()) - ((ViewGroup.MarginLayoutParams) fVar).bottomMargin;
        Rect rect = this.f10356c;
        rect.set(paddingLeft, bottom, width, bottom2);
        y1 lastWindowInsets = coordinatorLayout.getLastWindowInsets();
        if (lastWindowInsets != null) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (k0.b(coordinatorLayout) && !k0.b(view)) {
                rect.left = lastWindowInsets.b() + rect.left;
                rect.right -= lastWindowInsets.c();
            }
        }
        Rect rect2 = this.f10357d;
        int i10 = fVar.f16000c;
        if (i10 == 0) {
            i10 = 8388659;
        }
        y0.h.b(i10, view.getMeasuredWidth(), view.getMeasuredHeight(), rect, rect2, i6);
        int iV = v(appBarLayoutW);
        view.layout(rect2.left, rect2.top - iV, rect2.right, rect2.bottom - iV);
        this.f10358e = rect2.top - appBarLayoutW.getBottom();
    }

    public final int v(View view) {
        int i6;
        if (this.f10359f == 0) {
            return 0;
        }
        float f10 = 0.0f;
        if (view instanceof AppBarLayout) {
            AppBarLayout appBarLayout = (AppBarLayout) view;
            int totalScrollRange = appBarLayout.getTotalScrollRange();
            int downNestedPreScrollRange = appBarLayout.getDownNestedPreScrollRange();
            k0.c cVar = ((k0.f) appBarLayout.getLayoutParams()).f15998a;
            int iV = cVar instanceof AppBarLayout.BaseBehavior ? ((AppBarLayout.BaseBehavior) cVar).v() : 0;
            if ((downNestedPreScrollRange == 0 || totalScrollRange + iV > downNestedPreScrollRange) && (i6 = totalScrollRange - downNestedPreScrollRange) != 0) {
                f10 = (iV / i6) + 1.0f;
            }
        }
        int i10 = this.f10359f;
        return k9.c.k((int) (f10 * i10), 0, i10);
    }

    public h(int i6) {
        super(0);
        this.f10356c = new Rect();
        this.f10357d = new Rect();
        this.f10358e = 0;
    }
}
