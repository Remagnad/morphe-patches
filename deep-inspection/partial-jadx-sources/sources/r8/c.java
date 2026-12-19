package r8;

import android.animation.ValueAnimator;
import android.widget.ImageView;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.transition.SplitTaskShellTransitionRunner;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import eb.n1;
import java.util.ArrayList;
import xb.m0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21337e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f21338h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21339i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f21340j;

    public /* synthetic */ c(n1 n1Var, boolean z2, ValueAnimator valueAnimator) {
        this.f21337e = 2;
        this.f21339i = n1Var;
        this.f21338h = z2;
        this.f21340j = valueAnimator;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f21337e;
        boolean z2 = this.f21338h;
        Object obj = this.f21340j;
        Object obj2 = this.f21339i;
        switch (i6) {
            case 0:
                ContentsAnimation.Type type = (ContentsAnimation.Type) obj;
                gi.k.m(type, "$type");
                Object animatedValue = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                ((HoneyScreen) obj2).playContentAnimator(type, ((Float) animatedValue).floatValue(), false, z2);
                break;
            case 1:
                SplitTaskShellTransitionRunner.createSplitAuxiliarySurfacesAnimator$lambda$5$lambda$2((ArrayList) obj2, (SurfaceTransaction) obj, z2, valueAnimator);
                break;
            case 2:
                n1 n1Var = (n1) obj2;
                ValueAnimator valueAnimator2 = (ValueAnimator) obj;
                gi.k.m(n1Var, "this$0");
                gi.k.m(valueAnimator, "it");
                ImageView imageView = n1Var.f9493n;
                if (imageView != null) {
                    imageView.setAlpha(z2 ? 1.0f - (valueAnimator2.getAnimatedFraction() * 1.0f) : 1.0f * valueAnimator2.getAnimatedFraction());
                }
                break;
            case 3:
                m0 m0Var = (m0) obj2;
                ValueAnimator valueAnimator3 = (ValueAnimator) obj;
                if (!gi.k.d(m0Var.f25370z, m0Var.getCurrentChangeState())) {
                    valueAnimator3.cancel();
                }
                m0Var.d().f(valueAnimator3.getAnimatedFraction(), !z2);
                break;
            case 4:
                fd.k kVar = (fd.k) obj2;
                gi.k.m(kVar, "this$0");
                gi.k.m(valueAnimator, "it");
                float animatedFraction = ((ValueAnimator) obj).getAnimatedFraction();
                MutableLiveData mutableLiveData = kVar.f11082e.O;
                if (!z2) {
                    animatedFraction = ExtensionFloat.INSTANCE.comp(animatedFraction);
                }
                mutableLiveData.setValue(Float.valueOf(animatedFraction));
                break;
            default:
                WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = (WorkspaceFastRecyclerViewModel) obj2;
                ValueAnimator valueAnimator4 = (ValueAnimator) obj;
                gi.k.m(workspaceFastRecyclerViewModel, "this$0");
                gi.k.m(valueAnimator, "it");
                MutableLiveData mutableLiveData2 = z2 ? workspaceFastRecyclerViewModel.f7547p : workspaceFastRecyclerViewModel.f7545n;
                Object animatedValue2 = valueAnimator4.getAnimatedValue();
                gi.k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
                mutableLiveData2.setValue((Float) animatedValue2);
                break;
        }
    }

    public /* synthetic */ c(Object obj, Object obj2, boolean z2, int i6) {
        this.f21337e = i6;
        this.f21339i = obj;
        this.f21340j = obj2;
        this.f21338h = z2;
    }

    public /* synthetic */ c(boolean z2, WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, ValueAnimator valueAnimator) {
        this.f21337e = 5;
        this.f21338h = z2;
        this.f21339i = workspaceFastRecyclerViewModel;
        this.f21340j = valueAnimator;
    }
}
