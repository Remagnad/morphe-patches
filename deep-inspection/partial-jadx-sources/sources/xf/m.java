package xf;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p f25690e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f25691h;

    public m(p pVar, View view) {
        this.f25690e = pVar;
        this.f25691h = view;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animation");
        View view = this.f25691h;
        view.setScaleX(1.0f);
        view.setScaleY(1.0f);
        view.setAlpha(1.0f);
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animation");
        LogTagBuildersKt.info(this.f25690e, "start home animation to overview");
        if (Rune.Companion.getLOW_END_OPTIMIZATION()) {
            float f10 = p.f25695n;
            float f11 = p.f25695n;
            View view = this.f25691h;
            view.setScaleX(f11);
            view.setScaleY(f11);
            view.setAlpha(f11);
        }
    }
}
