package eb;

import android.animation.ValueAnimator;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a3 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9273e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f9274h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ValueAnimator f9275i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ LogTag f9276j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f9277k;

    public /* synthetic */ a3(u1 u1Var, ViewDataBinding viewDataBinding, boolean z2, ValueAnimator valueAnimator, int i6) {
        this.f9273e = i6;
        this.f9276j = u1Var;
        this.f9277k = viewDataBinding;
        this.f9274h = z2;
        this.f9275i = valueAnimator;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f9273e;
        ValueAnimator valueAnimator2 = this.f9275i;
        boolean z2 = this.f9274h;
        Object obj = this.f9277k;
        LogTag logTag = this.f9276j;
        switch (i6) {
            case 0:
                OpenFullFolderContainer openFullFolderContainer = (OpenFullFolderContainer) logTag;
                bb.q qVar = (bb.q) obj;
                int i10 = OpenFullFolderContainer.w;
                gi.k.m(openFullFolderContainer, "this$0");
                gi.k.m(qVar, "$binding");
                gi.k.m(valueAnimator, "it");
                if (openFullFolderContainer.f9577i) {
                    ViewDataBinding binding = qVar.f3722o.getBinding();
                    if (binding != null) {
                        bb.k kVar = (bb.k) binding;
                        float animatedFraction = valueAnimator2.getAnimatedFraction();
                        if (z2) {
                            animatedFraction = 1.0f - (animatedFraction * 1.0f);
                        }
                        kVar.f3702l.setAlpha(animatedFraction);
                    }
                    ViewDataBinding binding2 = qVar.f3723p.getBinding();
                    if (binding2 != null) {
                        bb.m mVar = (bb.m) binding2;
                        float animatedFraction2 = valueAnimator2.getAnimatedFraction();
                        if (z2) {
                            animatedFraction2 = 1.0f - (animatedFraction2 * 1.0f);
                        }
                        mVar.f3707e.setAlpha(animatedFraction2);
                    }
                } else {
                    OpenFolderTitle openFolderTitle = qVar.f3721n.f3711e;
                    float animatedFraction3 = valueAnimator2.getAnimatedFraction();
                    if (z2) {
                        animatedFraction3 = 1.0f - (animatedFraction3 * 1.0f);
                    }
                    openFolderTitle.setAlpha(animatedFraction3);
                    float animatedFraction4 = valueAnimator2.getAnimatedFraction();
                    if (z2) {
                        animatedFraction4 = 1.0f - (animatedFraction4 * 1.0f);
                    }
                    qVar.f3714e.setAlpha(animatedFraction4);
                    float animatedFraction5 = valueAnimator2.getAnimatedFraction();
                    if (z2) {
                        animatedFraction5 = 1.0f - (animatedFraction5 * 1.0f);
                    }
                    qVar.f3717j.setAlpha(animatedFraction5);
                }
                hb.i0 i0Var = qVar.f3724q;
                if (i0Var != null) {
                    float animatedFraction6 = valueAnimator2.getAnimatedFraction();
                    if (!z2) {
                        animatedFraction6 = 1.0f - (animatedFraction6 * 1.0f);
                    }
                    i0Var.w.setValue(Float.valueOf(animatedFraction6));
                }
                break;
            case 1:
                OpenPopupFolderContainer openPopupFolderContainer = (OpenPopupFolderContainer) logTag;
                bb.s sVar = (bb.s) obj;
                int i11 = OpenPopupFolderContainer.f6819u;
                gi.k.m(openPopupFolderContainer, "this$0");
                gi.k.m(sVar, "$binding");
                gi.k.m(valueAnimator, "it");
                if (openPopupFolderContainer.f9577i) {
                    ViewDataBinding binding3 = sVar.f3738o.getBinding();
                    bb.k kVar2 = binding3 instanceof bb.k ? (bb.k) binding3 : null;
                    if (kVar2 != null) {
                        kVar2.f3702l.setAlpha(z2 ? 1.0f - (valueAnimator2.getAnimatedFraction() * 1.0f) : valueAnimator2.getAnimatedFraction());
                    }
                    break;
                } else {
                    OpenFolderTitle title = openPopupFolderContainer.getTitle();
                    if (title != null) {
                        float animatedFraction7 = valueAnimator2.getAnimatedFraction();
                        if (z2) {
                            animatedFraction7 = 1.0f - (animatedFraction7 * 1.0f);
                        }
                        title.setAlpha(animatedFraction7);
                    }
                    ImageView addAppsButton = openPopupFolderContainer.getAddAppsButton();
                    if (addAppsButton != null) {
                        float animatedFraction8 = valueAnimator2.getAnimatedFraction();
                        if (z2) {
                            animatedFraction8 = 1.0f - (animatedFraction8 * 1.0f);
                        }
                        addAppsButton.setAlpha(animatedFraction8);
                    }
                    ImageView colorButton = openPopupFolderContainer.getColorButton();
                    if (colorButton != null) {
                        colorButton.setAlpha(z2 ? 1.0f - (valueAnimator2.getAnimatedFraction() * 1.0f) : valueAnimator2.getAnimatedFraction());
                        break;
                    }
                }
                break;
            default:
                fd.k kVar3 = (fd.k) logTag;
                fd.j jVar = (fd.j) obj;
                gi.k.m(kVar3, "this$0");
                gi.k.m(jVar, "$animInfo");
                gi.k.m(valueAnimator, "it");
                valueAnimator2.getAnimatedFraction();
                kVar3.f11082e.getClass();
                kVar3.b(z2 ? valueAnimator2.getAnimatedFraction() : ExtensionFloat.INSTANCE.comp(valueAnimator2.getAnimatedFraction()), jVar);
                break;
        }
    }

    public /* synthetic */ a3(fd.k kVar, ValueAnimator valueAnimator, boolean z2, fd.j jVar) {
        this.f9273e = 2;
        this.f9276j = kVar;
        this.f9275i = valueAnimator;
        this.f9274h = z2;
        this.f9277k = jVar;
    }
}
