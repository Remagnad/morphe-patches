package ic;

import android.animation.ValueAnimator;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14212e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f14213h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f14214i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ float f14215j;

    public /* synthetic */ b(View view, float f10, float f11, int i6) {
        this.f14212e = i6;
        this.f14213h = view;
        this.f14214i = f10;
        this.f14215j = f11;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f14212e;
        float f10 = this.f14215j;
        float f11 = this.f14214i;
        View view = this.f14213h;
        switch (i6) {
            case 0:
                gi.k.m(view, "$it");
                gi.k.m(valueAnimator, "animation");
                Object animatedValue = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                float fFloatValue = ((Float) animatedValue).floatValue();
                view.setTranslationX(f11 * fFloatValue);
                view.setTranslationY(f10 * fFloatValue);
                break;
            default:
                Object animatedValue2 = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
                float fFloatValue2 = ((Float) animatedValue2).floatValue();
                view.setTranslationX(f11 * fFloatValue2);
                view.setTranslationY(f10 * fFloatValue2);
                break;
        }
    }
}
