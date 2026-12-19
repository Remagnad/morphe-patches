package hc;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.ViewPropertyAnimator;

/* JADX INFO: loaded from: classes2.dex */
public final class r2 extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13467e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ s2 f13468h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ p2 f13469i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ViewPropertyAnimator f13470j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ View f13471k;

    public /* synthetic */ r2(s2 s2Var, p2 p2Var, ViewPropertyAnimator viewPropertyAnimator, View view, int i6) {
        this.f13467e = i6;
        this.f13468h = s2Var;
        this.f13469i = p2Var;
        this.f13470j = viewPropertyAnimator;
        this.f13471k = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f13467e;
        s2 s2Var = this.f13468h;
        p2 p2Var = this.f13469i;
        View view = this.f13471k;
        ViewPropertyAnimator viewPropertyAnimator = this.f13470j;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                viewPropertyAnimator.setListener(null);
                view.setAlpha(1.0f);
                view.setTranslationX(0.0f);
                view.setTranslationY(0.0f);
                s2Var.d(p2Var.f13429a);
                s2Var.f13488u.remove(p2Var.f13429a);
                if (!s2Var.j()) {
                    s2Var.e();
                }
                int i10 = s2Var.f13489v;
                TimeInterpolator timeInterpolator = s2.f13476y;
                if ((i10 & 4) != 0) {
                    s2Var.f13489v = i10 & (-5);
                }
                break;
            default:
                gi.k.m(animator, "animator");
                viewPropertyAnimator.setListener(null);
                view.setAlpha(1.0f);
                view.setTranslationX(0.0f);
                view.setTranslationY(0.0f);
                s2Var.d(p2Var.f13430b);
                s2Var.f13488u.remove(p2Var.f13430b);
                if (!s2Var.j()) {
                    s2Var.e();
                }
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f13467e;
        s2 s2Var = this.f13468h;
        p2 p2Var = this.f13469i;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                androidx.recyclerview.widget.t2 t2Var = p2Var.f13429a;
                s2Var.getClass();
                break;
            default:
                gi.k.m(animator, "animator");
                androidx.recyclerview.widget.t2 t2Var2 = p2Var.f13430b;
                s2Var.getClass();
                break;
        }
    }
}
