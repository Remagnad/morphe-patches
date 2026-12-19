package xd;

import android.animation.Animator;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25431e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f25432h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f1 f25433i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f25434j;

    public /* synthetic */ a1(View view, f1 f1Var, boolean z2, int i6) {
        this.f25431e = i6;
        this.f25432h = view;
        this.f25433i = f1Var;
        this.f25434j = z2;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f25431e) {
            case 0:
                gi.k.m(animator, "animator");
                boolean zB = this.f25433i.b();
                boolean z2 = this.f25434j;
                int i6 = (!zB || z2) ? 8 : 0;
                View view = this.f25432h;
                view.setVisibility(i6);
                view.setAlpha(z2 ? 0.0f : 1.0f);
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f25431e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                boolean zB = this.f25433i.b();
                boolean z2 = this.f25434j;
                int i6 = (!zB || z2) ? 8 : 0;
                View view = this.f25432h;
                view.setVisibility(i6);
                view.setAlpha(z2 ? 0.0f : 1.0f);
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f25431e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f25431e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                int i6 = this.f25433i.b() ? 0 : 8;
                View view = this.f25432h;
                view.setVisibility(i6);
                view.setAlpha(this.f25434j ? 1.0f : 0.0f);
                break;
        }
    }
}
