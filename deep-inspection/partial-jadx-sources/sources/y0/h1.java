package y0;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import eb.d2;
import eb.m2;

/* JADX INFO: loaded from: classes.dex */
public final class h1 extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25859e = 2;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f25860h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25861i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f25862j;

    public h1(View view, m2 m2Var, d2 d2Var) {
        this.f25861i = view;
        this.f25860h = m2Var;
        this.f25862j = d2Var;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f25859e) {
            case 0:
                ((k1) this.f25860h).a((View) this.f25861i);
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        switch (this.f25859e) {
            case 2:
                gi.k.m(animator, "animation");
                View view = (View) this.f25861i;
                ViewExtensionKt.removeFromParent(view);
                m2 m2Var = (m2) this.f25860h;
                if (!m2Var.f9467p.isEmpty()) {
                    d2 d2Var = (d2) this.f25862j;
                    m2Var.f(d2Var.f9332d, d2Var.f9330b.e() % m2Var.f9473v, view, 0.0f, 0.0f, false);
                }
                view.setTranslationX(0.0f);
                m2Var.f9472u = null;
                break;
            default:
                super.onAnimationEnd(animator, z2);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f25859e) {
            case 0:
                ((k1) this.f25860h).b();
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }

    public /* synthetic */ h1(Object obj, Object obj2, Object obj3) {
        this.f25862j = obj;
        this.f25860h = obj2;
        this.f25861i = obj3;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f25859e) {
            case 0:
                ((k1) this.f25860h).c();
                break;
            default:
                super.onAnimationEnd(animator);
                break;
        }
    }
}
