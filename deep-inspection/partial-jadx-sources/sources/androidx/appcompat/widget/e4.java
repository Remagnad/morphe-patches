package androidx.appcompat.widget;

import android.view.animation.Animation;

/* JADX INFO: loaded from: classes.dex */
public final class e4 implements Animation.AnimationListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f1023a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ SwitchCompat f1024b;

    public e4(SwitchCompat switchCompat, boolean z2) {
        this.f1024b = switchCompat;
        this.f1023a = z2;
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationEnd(Animation animation) {
        SwitchCompat switchCompat = this.f1024b;
        if (switchCompat.R == animation) {
            switchCompat.setThumbPosition(this.f1023a ? 1.0f : 0.0f);
            switchCompat.R = null;
        }
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationRepeat(Animation animation) {
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationStart(Animation animation) {
    }
}
