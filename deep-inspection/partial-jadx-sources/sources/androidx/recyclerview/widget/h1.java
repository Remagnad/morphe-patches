package androidx.recyclerview.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class h1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3243e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3244h;

    public /* synthetic */ h1(RecyclerView recyclerView, int i6) {
        this.f3243e = i6;
        this.f3244h = recyclerView;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f3243e;
        RecyclerView recyclerView = this.f3244h;
        switch (i6) {
            case 0:
                if (recyclerView.mFirstLayoutComplete && !recyclerView.isLayoutRequested()) {
                    if (!recyclerView.mIsAttached) {
                        recyclerView.requestLayout();
                    } else if (!recyclerView.mLayoutSuppressed) {
                        recyclerView.consumePendingUpdateOperations();
                    } else {
                        recyclerView.mLayoutWasDefered = true;
                    }
                    break;
                }
                break;
            case 1:
                t1 t1Var = recyclerView.mItemAnimator;
                if (t1Var != null) {
                    t1Var.k();
                }
                recyclerView.mPostedAnimatorRunner = false;
                break;
            case 2:
                recyclerView.ensureTopGlow();
                recyclerView.mTopGlow.onAbsorb(10000);
                recyclerView.invalidate();
                break;
            case 3:
                View childAt = recyclerView.getChildAt(0);
                if (childAt != null) {
                    childAt.requestFocus();
                }
                break;
            case 4:
                recyclerView.playGotoToFadeOut();
                break;
            case 5:
                recyclerView.playGotoToFadeIn();
                break;
            default:
                recyclerView.setupGoToTop(0);
                break;
        }
    }
}
