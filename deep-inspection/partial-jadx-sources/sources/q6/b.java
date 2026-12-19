package q6;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.transformation.FabTransformationBehavior;
import ie.u0;

/* JADX INFO: loaded from: classes.dex */
public final class b extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f20640l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20641e = 2;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f20642h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f20643i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f20644j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f20645k;

    public b(RecyclerView recyclerView, View view, qe.k kVar) {
        this.f20643i = recyclerView;
        this.f20644j = view;
        this.f20645k = kVar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f20641e) {
            case 2:
                gi.k.m(animator, "animation");
                this.f20642h = true;
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f20641e;
        Object obj = this.f20644j;
        Object obj2 = this.f20643i;
        switch (i6) {
            case 1:
                if (!this.f20642h) {
                    ((View) obj2).setVisibility(4);
                    View view = (View) obj;
                    view.setAlpha(1.0f);
                    view.setVisibility(0);
                }
                break;
            default:
                gi.k.m(animator, "animation");
                RecyclerView recyclerView = (RecyclerView) obj2;
                int childAdapterPosition = recyclerView.getChildAdapterPosition((View) obj);
                Object adapter = recyclerView.getAdapter();
                gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.ItemTouchHelperListener");
                qe.k kVar = (qe.k) this.f20645k;
                ((u0) ((qe.a) adapter)).f(childAdapterPosition, kVar.f20903t, true);
                kVar.f20894k = false;
                if (kVar.c().c()) {
                    int i10 = kVar.f20903t;
                    if (childAdapterPosition < i10) {
                        i10--;
                    }
                    recyclerView.scrollToPosition(i10);
                }
                kVar.f();
                kVar.K = false;
                if (!this.f20642h) {
                    recyclerView.post(new com.honeyspace.ui.common.widget.a(16, recyclerView));
                }
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f20641e) {
            case 1:
                if (this.f20642h) {
                    ((View) this.f20643i).setVisibility(0);
                    View view = (View) this.f20644j;
                    view.setAlpha(0.0f);
                    view.setVisibility(4);
                }
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }

    public b(FabTransformationBehavior fabTransformationBehavior, boolean z2, View view, View view2) {
        this.f20645k = fabTransformationBehavior;
        this.f20642h = z2;
        this.f20643i = view;
        this.f20644j = view2;
    }
}
