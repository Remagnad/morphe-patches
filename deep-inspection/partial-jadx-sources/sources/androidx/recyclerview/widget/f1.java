package androidx.recyclerview.widget;

import android.animation.Animator;

/* JADX INFO: loaded from: classes.dex */
public final class f1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3211e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3212h;

    public /* synthetic */ f1(RecyclerView recyclerView, int i6) {
        this.f3211e = i6;
        this.f3212h = recyclerView;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f3211e;
        RecyclerView recyclerView = this.f3212h;
        switch (i6) {
            case 0:
                try {
                    recyclerView.mShowFadeOutGTP = 2;
                    recyclerView.setupGoToTop(0);
                } catch (Exception unused) {
                    return;
                }
                break;
            default:
                recyclerView.mLastItemAddRemoveAnim = null;
                recyclerView.mIsSetOnlyAddAnim = false;
                recyclerView.mIsSetOnlyRemoveAnim = false;
                t1 itemAnimator = recyclerView.getItemAnimator();
                if (itemAnimator instanceof r) {
                    ((r) itemAnimator).f3418v = 0;
                }
                recyclerView.invalidate();
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f3211e) {
            case 0:
                try {
                    this.f3212h.mShowFadeOutGTP = 1;
                } catch (Exception unused) {
                    return;
                }
                break;
        }
    }
}
