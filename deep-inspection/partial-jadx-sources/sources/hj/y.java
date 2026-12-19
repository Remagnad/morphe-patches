package hj;

import android.animation.Animator;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes2.dex */
public final class y implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13821e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13822h;

    public /* synthetic */ y(z zVar, int i6) {
        this.f13821e = i6;
        this.f13822h = zVar;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f13821e) {
            case 0:
                gi.k.m(animator, "animator");
                z zVar = this.f13822h;
                if (!zVar.f13826j) {
                    z.c(zVar, true);
                } else {
                    gi.m mVar = zVar.f13824h.f7771k;
                    mVar.getClass();
                    LogTagBuildersKt.info(mVar, "stopResizePanelViewDown");
                    mVar.a("stopResizePanelViewDown");
                }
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
        switch (this.f13821e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                z zVar = this.f13822h;
                if (!zVar.f13826j) {
                    z.c(zVar, true);
                } else {
                    gi.m mVar = zVar.f13824h.f7771k;
                    mVar.getClass();
                    LogTagBuildersKt.info(mVar, "stopResizePanelViewDown");
                    mVar.a("stopResizePanelViewDown");
                }
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f13821e) {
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
        switch (this.f13821e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                z zVar = this.f13822h;
                if (!zVar.f13826j) {
                    z.c(zVar, false);
                } else {
                    gi.m mVar = zVar.f13824h.f7771k;
                    mVar.getClass();
                    LogTagBuildersKt.info(mVar, "startResizePanelViewDown");
                    mVar.a("startResizePanelViewDown");
                }
                break;
        }
    }
}
