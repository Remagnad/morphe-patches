package r3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.d4;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends AnimatorListenerAdapter implements q {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f21121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f21122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ViewGroup f21123i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21125k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f21126l = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f21124j = true;

    public f0(View view, int i6) {
        this.f21121e = view;
        this.f21122h = i6;
        this.f21123i = (ViewGroup) view.getParent();
        f(true);
    }

    @Override // r3.q
    public final void a() {
        f(false);
    }

    @Override // r3.q
    public final void b() {
    }

    @Override // r3.q
    public final void c(r rVar) {
        if (!this.f21126l) {
            d4 d4Var = y.f21186a;
            this.f21121e.setTransitionVisibility(this.f21122h);
            ViewGroup viewGroup = this.f21123i;
            if (viewGroup != null) {
                viewGroup.invalidate();
            }
        }
        f(false);
        rVar.w(this);
    }

    @Override // r3.q
    public final void d() {
        f(true);
    }

    @Override // r3.q
    public final void e(r rVar) {
    }

    public final void f(boolean z2) {
        ViewGroup viewGroup;
        if (!this.f21124j || this.f21125k == z2 || (viewGroup = this.f21123i) == null) {
            return;
        }
        this.f21125k = z2;
        viewGroup.suppressLayout(z2);
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        this.f21126l = true;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        if (!this.f21126l) {
            d4 d4Var = y.f21186a;
            this.f21121e.setTransitionVisibility(this.f21122h);
            ViewGroup viewGroup = this.f21123i;
            if (viewGroup != null) {
                viewGroup.invalidate();
            }
        }
        f(false);
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener
    public final void onAnimationPause(Animator animator) {
        if (this.f21126l) {
            return;
        }
        d4 d4Var = y.f21186a;
        this.f21121e.setTransitionVisibility(this.f21122h);
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener
    public final void onAnimationResume(Animator animator) {
        if (this.f21126l) {
            return;
        }
        d4 d4Var = y.f21186a;
        this.f21121e.setTransitionVisibility(0);
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
    }
}
