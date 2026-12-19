package xd;

import android.animation.Animator;
import android.view.View;
import com.honeyspace.common.performance.JankWrapper;

/* JADX INFO: loaded from: classes2.dex */
public final class b1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25438e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f25439h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f25440i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f25441j;

    public /* synthetic */ b1(View view, int i6, int i10, boolean z2) {
        this.f25438e = i10;
        this.f25439h = z2;
        this.f25440i = view;
        this.f25441j = i6;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f25438e) {
            case 0:
                gi.k.m(animator, "animator");
                if (this.f25439h) {
                    this.f25440i.setTranslationY(this.f25441j);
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
        switch (this.f25438e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                JankWrapper jankWrapper = JankWrapper.INSTANCE;
                boolean z2 = this.f25439h;
                jankWrapper.end(z2 ? JankWrapper.CUJ.TASKBAR_COLLAPSE : JankWrapper.CUJ.TASKBAR_EXPAND);
                if (z2) {
                    this.f25440i.setTranslationY(this.f25441j);
                }
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f25438e) {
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
        switch (this.f25438e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                if (this.f25439h) {
                    this.f25440i.setTranslationY(0.0f);
                }
                break;
        }
    }
}
