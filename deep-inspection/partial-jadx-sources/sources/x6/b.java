package x6;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class b implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25173e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f25174h;

    public /* synthetic */ b(m mVar, int i6) {
        this.f25173e = i6;
        this.f25174h = mVar;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f25173e;
        m mVar = this.f25174h;
        switch (i6) {
            case 0:
                mVar.f25201c.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                break;
            default:
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                mVar.f25201c.setScaleX(fFloatValue);
                mVar.f25201c.setScaleY(fFloatValue);
                break;
        }
    }
}
