package f6;

import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.OverScroller;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.appbar.AppBarLayout;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public abstract class g extends m {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public android.support.v4.media.i f10346c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public OverScroller f10347d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f10348e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10349f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f10350g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10351h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public VelocityTracker f10352i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f10353j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10354k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f10355l;

    public g() {
        this.f10349f = -1;
        this.f10351h = -1;
    }

    @Override // k0.c
    public boolean h(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        View view2;
        int iFindPointerIndex;
        if (this.f10351h < 0) {
            this.f10351h = ViewConfiguration.get(coordinatorLayout.getContext()).getScaledTouchSlop();
        }
        this.f10353j = motionEvent.getAction();
        if (motionEvent.getActionMasked() == 2 && this.f10348e) {
            int i6 = this.f10349f;
            if (i6 == -1 || (iFindPointerIndex = motionEvent.findPointerIndex(i6)) == -1) {
                return false;
            }
            int y2 = (int) motionEvent.getY(iFindPointerIndex);
            if (Math.abs(y2 - this.f10350g) > this.f10351h) {
                this.f10350g = y2;
                return true;
            }
        }
        if (motionEvent.getActionMasked() == 0) {
            this.f10349f = -1;
            int x2 = (int) motionEvent.getX();
            int y10 = (int) motionEvent.getY();
            WeakReference weakReference = ((AppBarLayout.BaseBehavior) this).f4964q;
            boolean z2 = (weakReference == null || ((view2 = (View) weakReference.get()) != null && view2.isShown() && !view2.canScrollVertically(-1))) && coordinatorLayout.p(x2, view, y10);
            this.f10348e = z2;
            if (z2) {
                this.f10350g = y10;
                this.f10349f = motionEvent.getPointerId(0);
                if (this.f10352i == null) {
                    this.f10352i = VelocityTracker.obtain();
                }
                OverScroller overScroller = this.f10347d;
                if (overScroller != null && !overScroller.isFinished()) {
                    this.f10347d.abortAnimation();
                    return true;
                }
            }
        }
        VelocityTracker velocityTracker = this.f10352i;
        if (velocityTracker != null) {
            velocityTracker.addMovement(motionEvent);
        }
        return false;
    }

    public abstract int v();

    public final int w(CoordinatorLayout coordinatorLayout, View view, int i6, int i10, int i11) {
        return x(coordinatorLayout, view, v() - i6, i10, i11);
    }

    public abstract int x(CoordinatorLayout coordinatorLayout, View view, int i6, int i10, int i11);

    public final void y(CoordinatorLayout coordinatorLayout, View view, int i6) {
        x(coordinatorLayout, view, i6, Integer.MIN_VALUE, Integer.MAX_VALUE);
    }

    public g(int i6) {
        super(0);
        this.f10349f = -1;
        this.f10351h = -1;
    }
}
