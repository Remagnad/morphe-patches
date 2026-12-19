package k0;

import android.graphics.Rect;
import android.os.Parcelable;
import android.view.MotionEvent;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {
    public c() {
    }

    public void a(MotionEvent motionEvent) {
    }

    public boolean b(View view, Rect rect) {
        return false;
    }

    public boolean c(View view, View view2) {
        return false;
    }

    public void d(f fVar) {
    }

    public boolean e(CoordinatorLayout coordinatorLayout, View view, View view2) {
        return false;
    }

    public void f(CoordinatorLayout coordinatorLayout, View view) {
    }

    public void g() {
    }

    public boolean h(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        return false;
    }

    public abstract boolean i(CoordinatorLayout coordinatorLayout, View view, int i6);

    public boolean j(CoordinatorLayout coordinatorLayout, View view, int i6, int i10, int i11) {
        return false;
    }

    public boolean k(View view, View view2, float f10) {
        return false;
    }

    public void l(CoordinatorLayout coordinatorLayout, View view, View view2, int i6, int i10, int[] iArr, int i11) {
    }

    public void m(CoordinatorLayout coordinatorLayout, View view, View view2, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
        iArr[0] = iArr[0] + i11;
        iArr[1] = iArr[1] + i12;
    }

    public boolean n(CoordinatorLayout coordinatorLayout, View view, Rect rect, boolean z2) {
        return false;
    }

    public void o(View view, Parcelable parcelable) {
    }

    public Parcelable p(View view) {
        return View.BaseSavedState.EMPTY_STATE;
    }

    public boolean q(CoordinatorLayout coordinatorLayout, View view, View view2, View view3, int i6, int i10) {
        return false;
    }

    public void r(CoordinatorLayout coordinatorLayout, View view, View view2, int i6) {
    }

    public boolean s(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        return false;
    }

    public c(int i6) {
    }
}
