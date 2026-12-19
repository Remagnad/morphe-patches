package fd;

import android.animation.Animator;
import android.animation.ValueAnimator;
import com.honeyspace.common.Rune;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11035e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ValueAnimator f11036h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetFastRecyclerView f11037i;

    public /* synthetic */ b0(ValueAnimator valueAnimator, StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView, int i6) {
        this.f11035e = i6;
        this.f11036h = valueAnimator;
        this.f11037i = stackedWidgetFastRecyclerView;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f11035e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f11035e;
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = this.f11037i;
        ValueAnimator valueAnimator = this.f11036h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                Object animatedValue = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                if (((Float) animatedValue).floatValue() == 0.0f) {
                    int i10 = StackedWidgetFastRecyclerView.f7104u;
                    stackedWidgetFastRecyclerView.g();
                }
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                Object animatedValue2 = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
                if (((Float) animatedValue2).floatValue() == 0.0f) {
                    stackedWidgetFastRecyclerView.getFrViewModel().updateIndicatorAlpha(0.0f);
                }
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f11035e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f11035e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                if (!Rune.Companion.getSUPPORT_REALTIME_BLUR()) {
                    Object animatedValue = this.f11036h.getAnimatedValue();
                    gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                    if (((Float) animatedValue).floatValue() == 0.0f) {
                        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = this.f11037i;
                        if (stackedWidgetFastRecyclerView.getBackground() == null) {
                            stackedWidgetFastRecyclerView.setBackground(stackedWidgetFastRecyclerView.getResources().getDrawable(R.drawable.stacked_widget_content_background, null));
                        }
                    }
                }
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }
}
