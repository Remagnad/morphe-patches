package x6;

import android.animation.ValueAnimator;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class d implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m f25177e;

    public d(m mVar, int i6) {
        this.f25177e = mVar;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int iIntValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
        Handler handler = m.f25196q;
        this.f25177e.f25201c.setTranslationY(iIntValue);
    }
}
