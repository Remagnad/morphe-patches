package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.view.View;
import android.view.ViewPropertyAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class l extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3283e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t2 f3284h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f3285i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ViewPropertyAnimator f3286j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y2 f3287k;

    public /* synthetic */ l(y2 y2Var, t2 t2Var, ViewPropertyAnimator viewPropertyAnimator, View view, int i6) {
        this.f3283e = i6;
        this.f3287k = y2Var;
        this.f3284h = t2Var;
        this.f3286j = viewPropertyAnimator;
        this.f3285i = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f3283e) {
            case 1:
                this.f3285i.setAlpha(1.0f);
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f3283e;
        View view = this.f3285i;
        t2 t2Var = this.f3284h;
        y2 y2Var = this.f3287k;
        ViewPropertyAnimator viewPropertyAnimator = this.f3286j;
        switch (i6) {
            case 0:
                viewPropertyAnimator.setListener(null);
                view.setAlpha(1.0f);
                r rVar = (r) y2Var;
                rVar.d(t2Var);
                rVar.f3416t.remove(t2Var);
                rVar.r();
                int i10 = rVar.f3418v;
                if ((i10 & 1) != 0) {
                    rVar.f3418v = i10 & (-2);
                }
                break;
            case 1:
                viewPropertyAnimator.setListener(null);
                r rVar2 = (r) y2Var;
                rVar2.d(t2Var);
                rVar2.f3414r.remove(t2Var);
                rVar2.r();
                int i11 = rVar2.f3418v;
                if ((i11 & 8) != 0) {
                    rVar2.f3418v = i11 & (-9);
                }
                int i12 = rVar2.f3418v;
                if ((i12 & 16) != 0) {
                    rVar2.f3418v = i12 & (-17);
                }
                break;
            default:
                gi.k.m(animator, "animator");
                viewPropertyAnimator.setListener(null);
                view.setAlpha(1.0f);
                view.setScaleX(1.0f);
                view.setScaleY(1.0f);
                hc.s2 s2Var = (hc.s2) y2Var;
                s2Var.d(t2Var);
                s2Var.f13487t.remove(t2Var);
                if (!s2Var.j()) {
                    s2Var.e();
                }
                int i13 = s2Var.f13489v;
                TimeInterpolator timeInterpolator = hc.s2.f13476y;
                if ((i13 & 1) != 0) {
                    s2Var.f13489v = i13 & (-2);
                }
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f3283e;
        y2 y2Var = this.f3287k;
        switch (i6) {
            case 0:
                ((r) y2Var).getClass();
                break;
            case 1:
                ((r) y2Var).getClass();
                break;
            default:
                gi.k.m(animator, "animator");
                ((hc.s2) y2Var).getClass();
                break;
        }
    }

    public l(r rVar, t2 t2Var, View view, ViewPropertyAnimator viewPropertyAnimator) {
        this.f3283e = 1;
        this.f3287k = rVar;
        this.f3284h = t2Var;
        this.f3285i = view;
        this.f3286j = viewPropertyAnimator;
    }
}
