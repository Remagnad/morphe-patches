package q6;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends AnimatorListenerAdapter implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f20668e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f20669h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f20670i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ j f20671j;

    public i(l lVar) {
        this.f20671j = lVar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        float f10 = (int) this.f20670i;
        w6.h hVar = this.f20671j.f20674b;
        if (hVar != null) {
            hVar.j(f10);
        }
        this.f20668e = false;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float f10;
        float f11;
        boolean z2 = this.f20668e;
        j jVar = this.f20671j;
        if (!z2) {
            w6.h hVar = jVar.f20674b;
            float f12 = 0.0f;
            this.f20669h = hVar == null ? 0.0f : hVar.f24705e.f24697n;
            h hVar2 = (h) this;
            int i6 = hVar2.f20666k;
            j jVar2 = hVar2.f20667l;
            switch (i6) {
                case 0:
                    break;
                case 1:
                    f10 = jVar2.f20680h;
                    f11 = jVar2.f20681i;
                    f12 = f10 + f11;
                    break;
                case 2:
                    f10 = jVar2.f20680h;
                    f11 = jVar2.f20682j;
                    f12 = f10 + f11;
                    break;
                default:
                    f12 = jVar2.f20680h;
                    break;
            }
            this.f20670i = f12;
            this.f20668e = true;
        }
        float f13 = this.f20669h;
        float animatedFraction = (int) ((valueAnimator.getAnimatedFraction() * (this.f20670i - f13)) + f13);
        w6.h hVar3 = jVar.f20674b;
        if (hVar3 != null) {
            hVar3.j(animatedFraction);
        }
    }
}
