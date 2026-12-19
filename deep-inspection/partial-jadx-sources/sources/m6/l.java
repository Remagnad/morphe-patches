package m6;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.chip.SeslChipGroup;

/* JADX INFO: loaded from: classes.dex */
public final class l extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17520e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslChipGroup f17521h;

    public /* synthetic */ l(SeslChipGroup seslChipGroup, int i6) {
        this.f17520e = i6;
        this.f17521h = seslChipGroup;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f17520e) {
            case 0:
                super.onAnimationEnd(animator);
                SeslChipGroup seslChipGroup = this.f17521h;
                ViewGroup.LayoutParams layoutParams = seslChipGroup.getLayoutParams();
                layoutParams.height = -2;
                seslChipGroup.f5107t = 0;
                seslChipGroup.setLayoutParams(layoutParams);
                break;
            default:
                View view = (View) ((p) animator).f17522e.get();
                if (view != null) {
                    view.setAlpha(1.0f);
                    break;
                }
                break;
        }
    }
}
