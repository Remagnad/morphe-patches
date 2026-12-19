package p3;

import android.animation.Animator;
import android.graphics.drawable.AnimatedVectorDrawable;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19599e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ e f19600h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f f19601i;

    public /* synthetic */ c(f fVar, e eVar, int i6) {
        this.f19599e = i6;
        this.f19601i = fVar;
        this.f19600h = eVar;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f19599e;
        e eVar = this.f19600h;
        switch (i6) {
            case 0:
                eVar.f19606c = 0.0f;
                break;
            default:
                eVar.f19606c = 0.0f;
                eVar.f19614k = true;
                f fVar = this.f19601i;
                fVar.f19622l.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
                eVar.f19613j = 0;
                AnimatedVectorDrawable animatedVectorDrawable = (AnimatedVectorDrawable) fVar.f19622l;
                animatedVectorDrawable.start();
                animatedVectorDrawable.registerAnimationCallback(new d(0, fVar));
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f19599e) {
            case 0:
                break;
            default:
                this.f19601i.getClass();
                break;
        }
    }
}
