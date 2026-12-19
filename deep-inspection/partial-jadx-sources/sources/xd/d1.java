package xd;

import android.animation.Animator;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25469e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f25470h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f1 f25471i;

    public /* synthetic */ d1(View view, f1 f1Var, int i6) {
        this.f25469e = i6;
        this.f25470h = view;
        this.f25471i = f1Var;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        int i6 = this.f25469e;
        View view = this.f25470h;
        f1 f1Var = this.f25471i;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                view.setTranslationY(f1Var.b() ? 0.0f : f1Var.f25490m);
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                view.setVisibility(f1Var.b() ? 0 : 8);
                view.setAlpha(f1Var.b() ? 1.0f : 0.0f);
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f25469e;
        View view = this.f25470h;
        f1 f1Var = this.f25471i;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                view.setTranslationY(f1Var.b() ? 0.0f : f1Var.f25490m);
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                view.setVisibility(f1Var.b() ? 0 : 8);
                view.setAlpha(f1Var.b() ? 1.0f : 0.0f);
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f25469e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f25469e;
        View view = this.f25470h;
        f1 f1Var = this.f25471i;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                view.setTranslationY(f1Var.b() ? f1Var.f25490m : 0.0f);
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                view.setVisibility(0);
                view.setAlpha(f1Var.b() ? 0.0f : 1.0f);
                break;
        }
    }
}
