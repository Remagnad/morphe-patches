package eb;

import android.animation.ValueAnimator;
import android.view.animation.LinearInterpolator;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class k1 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9425e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f9426h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f9427i;

    public /* synthetic */ k1(StackedWidgetViewModel stackedWidgetViewModel, boolean z2) {
        this.f9425e = 2;
        this.f9426h = z2;
        this.f9427i = stackedWidgetViewModel;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float fComp;
        int i6 = this.f9425e;
        boolean z2 = this.f9426h;
        Object obj = this.f9427i;
        switch (i6) {
            case 0:
                n1 n1Var = (n1) obj;
                gi.k.m(n1Var, "this$0");
                gi.k.m(valueAnimator, "anim");
                n1Var.f9488i.u1(valueAnimator.getAnimatedFraction(), z2);
                if (z2) {
                    fComp = valueAnimator.getAnimatedFraction() * 1;
                } else {
                    fComp = ExtensionFloat.INSTANCE.comp(valueAnimator.getAnimatedFraction());
                }
                n1Var.f9487h.setAlpha(fComp);
                break;
            case 1:
                oc.e eVar = (oc.e) obj;
                LinearInterpolator linearInterpolator = oc.e.f18873h;
                gi.k.m(eVar, "this$0");
                gi.k.m(valueAnimator, "valueAnimator");
                BuildersKt__Builders_commonKt.launch$default(eVar.f18879d, null, null, new oc.b(eVar, z2, valueAnimator, null), 3, null);
                break;
            default:
                StackedWidgetViewModel stackedWidgetViewModel = (StackedWidgetViewModel) obj;
                gi.k.m(stackedWidgetViewModel, "this$0");
                gi.k.m(valueAnimator, "it");
                float animatedFraction = z2 ? valueAnimator.getAnimatedFraction() : ExtensionFloat.INSTANCE.comp(valueAnimator.getAnimatedFraction());
                stackedWidgetViewModel.I.setValue(Float.valueOf(animatedFraction));
                stackedWidgetViewModel.K.setValue(Float.valueOf(animatedFraction));
                break;
        }
    }

    public /* synthetic */ k1(boolean z2, int i6, Object obj) {
        this.f9425e = i6;
        this.f9427i = obj;
        this.f9426h = z2;
    }
}
