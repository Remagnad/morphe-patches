package x6;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.ViewPropertyAnimator;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;

/* JADX INFO: loaded from: classes.dex */
public final class c extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25175e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f25176h;

    public /* synthetic */ c(m mVar, int i6) {
        this.f25175e = i6;
        this.f25176h = mVar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f25175e;
        m mVar = this.f25176h;
        switch (i6) {
            case 0:
                mVar.d();
                break;
            default:
                mVar.d();
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f25175e) {
            case 0:
                SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) this.f25176h.f25202d;
                snackbarContentLayout.f5226e.setAlpha(0.0f);
                ViewPropertyAnimator viewPropertyAnimatorAlpha = snackbarContentLayout.f5226e.animate().alpha(1.0f);
                long j10 = GestureMotionDetector.DEGREE_180;
                long j11 = 70;
                viewPropertyAnimatorAlpha.setDuration(j10).setStartDelay(j11).start();
                if (snackbarContentLayout.f5227h.getVisibility() == 0) {
                    snackbarContentLayout.f5227h.setAlpha(0.0f);
                    snackbarContentLayout.f5227h.animate().alpha(1.0f).setDuration(j10).setStartDelay(j11).start();
                }
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }
}
