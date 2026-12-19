package x6;

import android.animation.ValueAnimator;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class e implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m f25178e;

    public e(m mVar) {
        this.f25178e = mVar;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int iIntValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
        Handler handler = m.f25196q;
        this.f25178e.f25201c.setTranslationY(iIntValue);
    }
}
