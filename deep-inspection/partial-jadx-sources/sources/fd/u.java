package fd;

import android.animation.Animator;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import androidx.viewpager2.widget.ViewPager2;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11135e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ViewPager2 f11136h;

    public /* synthetic */ u(ViewPager2 viewPager2, int i6) {
        this.f11135e = i6;
        this.f11136h = viewPager2;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f11135e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int[] iArrB;
        int i6;
        switch (this.f11135e) {
            case 0:
                gi.k.m(animator, "animator");
                ViewPager2 viewPager2 = this.f11136h;
                w3.b bVar = viewPager2.f3611t;
                w3.e eVar = bVar.f24624b;
                boolean z2 = eVar.f24649m;
                if (z2) {
                    if (!(eVar.f24642f == 1) || z2) {
                        eVar.f24649m = false;
                        eVar.g();
                        w3.d dVar = eVar.f24643g;
                        if (dVar.f24636c == 0) {
                            int i10 = dVar.f24634a;
                            if (i10 != eVar.f24644h) {
                                eVar.c(i10);
                            }
                            eVar.d(0);
                            eVar.e();
                        } else {
                            eVar.d(2);
                        }
                    }
                    VelocityTracker velocityTracker = bVar.f24626d;
                    velocityTracker.computeCurrentVelocity(1000, bVar.f24627e);
                    if (!bVar.f24625c.fling((int) velocityTracker.getXVelocity(), (int) velocityTracker.getYVelocity())) {
                        ViewPager2 viewPager3 = bVar.f24623a;
                        View viewE = viewPager3.f3608q.e(viewPager3.f3604m);
                        if (viewE != null && ((i6 = (iArrB = viewPager3.f3608q.b(viewPager3.f3604m, viewE))[0]) != 0 || iArrB[1] != 0)) {
                            viewPager3.f3607p.smoothScrollBy(i6, iArrB[1]);
                        }
                    }
                }
                viewPager2.setUserInputEnabled(true);
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f11135e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f11135e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                ViewPager2 viewPager2 = this.f11136h;
                w3.b bVar = viewPager2.f3611t;
                w3.e eVar = bVar.f24624b;
                if (!(eVar.f24642f == 1)) {
                    bVar.f24629g = 0;
                    bVar.f24628f = 0;
                    bVar.f24630h = SystemClock.uptimeMillis();
                    VelocityTracker velocityTracker = bVar.f24626d;
                    if (velocityTracker == null) {
                        bVar.f24626d = VelocityTracker.obtain();
                        bVar.f24627e = ViewConfiguration.get(bVar.f24623a.getContext()).getScaledMaximumFlingVelocity();
                    } else {
                        velocityTracker.clear();
                    }
                    eVar.f24641e = 4;
                    eVar.f(true);
                    if (!(eVar.f24642f == 0)) {
                        bVar.f24625c.stopScroll();
                    }
                    long j10 = bVar.f24630h;
                    MotionEvent motionEventObtain = MotionEvent.obtain(j10, j10, 0, 0.0f, 0.0f, 0);
                    bVar.f24626d.addMovement(motionEventObtain);
                    motionEventObtain.recycle();
                }
                viewPager2.setUserInputEnabled(false);
                break;
        }
    }
}
