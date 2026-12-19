package al;

import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewGroup;
import com.samsung.app.honeyspace.edge.ui.view.CocktailBarIndicatorView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f524e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f525h;

    public /* synthetic */ c(ViewGroup viewGroup, int i6) {
        this.f524e = i6;
        this.f525h = viewGroup;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f524e;
        View view = this.f525h;
        switch (i6) {
            case 0:
                view.setTranslationX(((Float) valueAnimator.getAnimatedValue()).floatValue());
                break;
            default:
                int i10 = CocktailBarIndicatorView.f8089j;
                view.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                break;
        }
    }
}
