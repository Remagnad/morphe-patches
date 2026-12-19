package hc;

import android.animation.Animator;
import android.view.View;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatCellLayout f13464e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ float f13465h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f13466i;

    public r0(HotseatCellLayout hotseatCellLayout, float f10, View view) {
        this.f13464e = hotseatCellLayout;
        this.f13465h = f10;
        this.f13466i = view;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animator");
        TaskbarController taskbarController = this.f13464e.f6961k;
        if (taskbarController == null) {
            gi.k.Z("taskbarController");
            throw null;
        }
        float f10 = this.f13465h;
        taskbarController.extendTaskbarHeight(true, Math.abs((int) f10));
        this.f13466i.setTranslationY(f10);
    }
}
