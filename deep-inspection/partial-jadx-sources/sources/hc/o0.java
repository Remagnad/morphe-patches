package hc;

import android.animation.Animator;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13418e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatCellLayout f13419h;

    public /* synthetic */ o0(HotseatCellLayout hotseatCellLayout, int i6) {
        this.f13418e = i6;
        this.f13419h = hotseatCellLayout;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f13418e) {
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
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f13418e;
        HotseatCellLayout hotseatCellLayout = this.f13419h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                int i10 = HotseatCellLayout.w;
                hotseatCellLayout.u(true);
                return;
            case 1:
                gi.k.m(animator, "animator");
                int i11 = HotseatCellLayout.w;
                hotseatCellLayout.z();
                return;
            default:
                gi.k.m(animator, "animator");
                TaskbarController taskbarController = hotseatCellLayout.f6961k;
                if (taskbarController != null) {
                    TaskbarController.DefaultImpls.extendTaskbarHeight$default(taskbarController, false, 0, 2, null);
                    return;
                } else {
                    gi.k.Z("taskbarController");
                    throw null;
                }
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f13418e) {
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
        switch (this.f13418e) {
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
}
