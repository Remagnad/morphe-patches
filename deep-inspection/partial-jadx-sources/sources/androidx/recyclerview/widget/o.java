package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewPropertyAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class o extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3336e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f3337h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ViewPropertyAnimator f3338i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f3339j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ r f3340k;

    public /* synthetic */ o(r rVar, p pVar, ViewPropertyAnimator viewPropertyAnimator, View view, int i6) {
        this.f3336e = i6;
        this.f3340k = rVar;
        this.f3337h = pVar;
        this.f3338i = viewPropertyAnimator;
        this.f3339j = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f3336e;
        r rVar = this.f3340k;
        p pVar = this.f3337h;
        View view = this.f3339j;
        ViewPropertyAnimator viewPropertyAnimator = this.f3338i;
        switch (i6) {
            case 0:
                viewPropertyAnimator.setListener(null);
                view.setAlpha(1.0f);
                view.setTranslationX(0.0f);
                view.setTranslationY(0.0f);
                rVar.d(pVar.f3350a);
                rVar.f3417u.remove(pVar.f3350a);
                rVar.r();
                int i10 = rVar.f3418v;
                if ((i10 & 4) != 0) {
                    rVar.f3418v = i10 & (-5);
                }
                break;
            default:
                viewPropertyAnimator.setListener(null);
                view.setAlpha(1.0f);
                view.setTranslationX(0.0f);
                view.setTranslationY(0.0f);
                rVar.d(pVar.f3351b);
                rVar.f3417u.remove(pVar.f3351b);
                rVar.r();
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f3336e;
        r rVar = this.f3340k;
        p pVar = this.f3337h;
        switch (i6) {
            case 0:
                t2 t2Var = pVar.f3350a;
                rVar.getClass();
                break;
            default:
                t2 t2Var2 = pVar.f3351b;
                rVar.getClass();
                break;
        }
    }
}
