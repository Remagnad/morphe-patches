package d7;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import com.google.android.material.transformation.FabTransformationScrimBehavior;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import gi.k;
import ie.f;
import ie.x;
import ie.y1;

/* JADX INFO: loaded from: classes.dex */
public final class b extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f8364e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f8365h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f8366i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f8367j;

    public /* synthetic */ b(f fVar, um.a aVar, boolean z2, int i6) {
        this.f8364e = i6;
        this.f8366i = fVar;
        this.f8367j = aVar;
        this.f8365h = z2;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f8364e;
        Object obj = this.f8367j;
        View view = this.f8366i;
        boolean z2 = this.f8365h;
        switch (i6) {
            case 0:
                if (!z2) {
                    view.setVisibility(4);
                }
                break;
            case 1:
                k.m(animator, "animation");
                x xVar = (x) view;
                xVar.setTranslationX(0.0f);
                xVar.setAlpha(1.0f);
                ((um.a) obj).mo181invoke();
                if (z2) {
                    TaskView nextTaskView = xVar.getNextTaskView();
                    if (nextTaskView != null) {
                        nextTaskView.requestFocus();
                    }
                    if (xVar.isInTouchMode()) {
                        xVar.requestFocusFromTouch();
                    }
                }
                break;
            default:
                k.m(animator, "animation");
                y1 y1Var = (y1) view;
                y1Var.setTranslationY(0.0f);
                y1Var.setAlpha(1.0f);
                ((um.a) obj).mo181invoke();
                if (z2 && y1Var.isInTouchMode()) {
                    y1Var.requestFocusFromTouch();
                    break;
                }
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f8364e) {
            case 0:
                if (this.f8365h) {
                    this.f8366i.setVisibility(0);
                }
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }

    public b(FabTransformationScrimBehavior fabTransformationScrimBehavior, boolean z2, View view) {
        this.f8364e = 0;
        this.f8367j = fabTransformationScrimBehavior;
        this.f8365h = z2;
        this.f8366i = view;
    }
}
