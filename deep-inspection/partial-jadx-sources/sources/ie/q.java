package ie;

import android.animation.Animator;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.RecentScreen;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14435e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f14436h;

    public /* synthetic */ q(u uVar, int i6) {
        this.f14435e = i6;
        this.f14436h = uVar;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f14435e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f14435e) {
            case 0:
                gi.k.m(animator, "animator");
                u uVar = this.f14436h;
                LogTagBuildersKt.info(uVar, "doOnEnd RecentEnterAnimator getRecentEnterAnimation");
                uVar.g();
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f14435e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f14435e) {
            case 0:
                gi.k.m(animator, "animator");
                return;
            default:
                gi.k.m(animator, "animator");
                JankWrapper jankWrapper = JankWrapper.INSTANCE;
                u uVar = this.f14436h;
                f fVar = uVar.f14482m;
                if (fVar == null) {
                    gi.k.Z("rv");
                    throw null;
                }
                View rootView = fVar.getRootView();
                gi.k.l(rootView, "rv.rootView");
                jankWrapper.begin(rootView, JankWrapper.CUJ.APP_SWIPE_TO_RECENTS);
                f fVar2 = uVar.f14482m;
                if (fVar2 == null) {
                    gi.k.Z("rv");
                    throw null;
                }
                ViewExtensionKt.setScale(fVar2, 1.0f);
                f fVar3 = uVar.f14482m;
                if (fVar3 == null) {
                    gi.k.Z("rv");
                    throw null;
                }
                fVar3.setAlpha(0.0f);
                if (RoleManagerWrapper.INSTANCE.isDefaultHome(uVar.f14478i)) {
                    return;
                }
                uVar.f14479j.updateBackground(RecentScreen.Normal.INSTANCE, true);
                return;
        }
    }
}
