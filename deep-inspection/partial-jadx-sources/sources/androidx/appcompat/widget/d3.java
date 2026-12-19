package androidx.appcompat.widget;

import android.R;
import android.animation.ValueAnimator;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;

/* JADX INFO: loaded from: classes.dex */
public final class d3 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1014e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j3 f1015h;

    public /* synthetic */ d3(j3 j3Var, int i6) {
        this.f1014e = i6;
        this.f1015h = j3Var;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f1014e;
        j3 j3Var = this.f1015h;
        switch (i6) {
            case 0:
                j3.v(j3Var, ((Integer) valueAnimator.getAnimatedValue()).intValue());
                break;
            default:
                int iIntValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                j3Var.getClass();
                Drawable drawable = j3Var.K;
                if (drawable != null) {
                    Drawable drawableFindDrawableByLayerId = drawable instanceof LayerDrawable ? ((LayerDrawable) drawable).findDrawableByLayerId(R.id.progress) : null;
                    if (drawableFindDrawableByLayerId != null) {
                        drawableFindDrawableByLayerId.setLevel(iIntValue);
                    }
                }
                float f10 = iIntValue / 10000.0f;
                Drawable drawable2 = j3Var.f1099i0;
                if (drawable2 != null) {
                    j3Var.D(j3Var.getWidth(), drawable2, f10, Integer.MIN_VALUE);
                    j3Var.invalidate();
                }
                break;
        }
    }
}
