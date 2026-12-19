package a4;

import android.animation.ValueAnimator;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.google.android.material.tabs.TabLayout;
import com.google.android.material.textfield.TextInputLayout;

/* JADX INFO: loaded from: classes.dex */
public final class v implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f131e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f132h;

    public /* synthetic */ v(int i6, Object obj) {
        this.f131e = i6;
        this.f132h = obj;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float f10;
        int i6 = this.f131e;
        Object obj = this.f132h;
        switch (i6) {
            case 0:
                x xVar = (x) obj;
                i4.c cVar = xVar.f145s;
                if (cVar != null) {
                    m4.c cVar2 = xVar.f134h;
                    j jVar = cVar2.f17425p;
                    if (jVar == null) {
                        f10 = 0.0f;
                    } else {
                        float f11 = cVar2.f17421l;
                        float f12 = jVar.f94k;
                        f10 = (f11 - f12) / (jVar.f95l - f12);
                    }
                    cVar.s(f10);
                }
                break;
            case 1:
                ((i5.d) obj).invalidateSelf();
                break;
            case 2:
                ((CollapsingToolbarLayout) obj).setScrimAlpha(((Integer) valueAnimator.getAnimatedValue()).intValue());
                break;
            case 3:
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                w6.h hVar = ((BottomSheetBehavior) obj).f5038h;
                if (hVar != null) {
                    w6.g gVar = hVar.f24705e;
                    if (gVar.f24693j != fFloatValue) {
                        gVar.f24693j = fFloatValue;
                        hVar.f24709k = true;
                        hVar.invalidateSelf();
                    }
                }
                break;
            case 4:
                ((TabLayout) obj).scrollTo(((Integer) valueAnimator.getAnimatedValue()).intValue(), 0);
                break;
            default:
                ((TextInputLayout) obj).f5323y0.p(((Float) valueAnimator.getAnimatedValue()).floatValue());
                break;
        }
    }
}
