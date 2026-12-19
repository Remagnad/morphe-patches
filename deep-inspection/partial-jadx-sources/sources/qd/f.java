package qd;

import android.animation.Animator;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20857e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f20858h;

    public /* synthetic */ f(h hVar, int i6) {
        this.f20857e = i6;
        this.f20858h = hVar;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f20857e) {
            case 0:
                k.m(animator, "animator");
                break;
            default:
                k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f20857e) {
            case 0:
                k.m(animator, "animator");
                h hVar = this.f20858h;
                hVar.b().f7172z = false;
                hVar.f20869m = false;
                break;
            default:
                k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f20857e) {
            case 0:
                k.m(animator, "animator");
                break;
            default:
                k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f20857e) {
            case 0:
                k.m(animator, "animator");
                break;
            default:
                k.m(animator, "animator");
                SuggestedAppsViewModel suggestedAppsViewModelB = this.f20858h.b();
                suggestedAppsViewModelB.f7168u.setValue(Float.valueOf(1.0f));
                suggestedAppsViewModelB.f7172z = true;
                break;
        }
    }
}
