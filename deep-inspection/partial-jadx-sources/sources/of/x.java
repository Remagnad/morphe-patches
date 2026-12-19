package of;

import android.animation.ValueAnimator;
import com.honeyspace.common.utils.ExtensionFloat;

/* JADX INFO: loaded from: classes2.dex */
public final class x implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f19341e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f19342h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f19343i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float f19344j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y f19345k;

    public x(y yVar, float f10, float f11, float f12, float f13) {
        this.f19345k = yVar;
        this.f19341e = f10;
        this.f19342h = f11;
        this.f19343i = f12;
        this.f19344j = f13;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        gi.k.m(valueAnimator, "animation");
        float animatedFraction = valueAnimator.getAnimatedFraction() * this.f19342h;
        ExtensionFloat extensionFloat = ExtensionFloat.INSTANCE;
        float fComp = (extensionFloat.comp(valueAnimator.getAnimatedFraction()) * this.f19341e) + animatedFraction;
        y yVar = this.f19345k;
        yVar.f19383i = fComp;
        yVar.f19384j = (extensionFloat.comp(valueAnimator.getAnimatedFraction()) * this.f19343i) + (valueAnimator.getAnimatedFraction() * this.f19344j);
        yVar.f19377c.mo181invoke();
    }
}
