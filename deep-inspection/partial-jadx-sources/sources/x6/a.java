package x6;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.ViewPropertyAnimator;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;

/* JADX INFO: loaded from: classes.dex */
public final class a extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25170e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f25171h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ m f25172i;

    public /* synthetic */ a(m mVar, int i6, int i10) {
        this.f25170e = i10;
        this.f25172i = mVar;
        this.f25171h = i6;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f25170e;
        int i10 = this.f25171h;
        m mVar = this.f25172i;
        switch (i6) {
            case 0:
                mVar.c(i10);
                break;
            default:
                mVar.c(i10);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f25170e) {
            case 1:
                SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) this.f25172i.f25202d;
                snackbarContentLayout.f5226e.setAlpha(1.0f);
                ViewPropertyAnimator viewPropertyAnimatorAlpha = snackbarContentLayout.f5226e.animate().alpha(0.0f);
                long j10 = GestureMotionDetector.DEGREE_180;
                long j11 = 0;
                viewPropertyAnimatorAlpha.setDuration(j10).setStartDelay(j11).start();
                if (snackbarContentLayout.f5227h.getVisibility() == 0) {
                    snackbarContentLayout.f5227h.setAlpha(1.0f);
                    snackbarContentLayout.f5227h.animate().alpha(0.0f).setDuration(j10).setStartDelay(j11).start();
                }
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }
}
