package m6;

import android.animation.ValueAnimator;
import android.view.View;
import com.google.android.material.chip.SeslChipGroup;
import com.honeyspace.transition.utils.TaskLaunchTransition;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17516e;

    public /* synthetic */ j(int i6) {
        this.f17516e = i6;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        switch (this.f17516e) {
            case 0:
                int i6 = SeslChipGroup.f5103u;
                View view = (View) ((p) valueAnimator).f17522e.get();
                if (view != null) {
                    view.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                    break;
                }
                break;
            case 1:
                int i10 = SeslChipGroup.f5103u;
                View view2 = (View) ((p) valueAnimator).f17522e.get();
                if (view2 != null) {
                    view2.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                    break;
                }
                break;
            default:
                TaskLaunchTransition.createTaskLeashAnimator$lambda$1(valueAnimator);
                break;
        }
    }
}
