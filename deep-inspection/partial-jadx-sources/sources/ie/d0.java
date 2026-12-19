package ie;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14331e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f14332h;

    public /* synthetic */ d0(View view, int i6) {
        this.f14331e = i6;
        this.f14332h = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f14331e;
        View view = this.f14332h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animation");
                view.setTranslationX(0.0f);
                view.setAlpha(1.0f);
                break;
            default:
                gi.k.m(animator, "animation");
                view.setTranslationX(0.0f);
                break;
        }
    }
}
