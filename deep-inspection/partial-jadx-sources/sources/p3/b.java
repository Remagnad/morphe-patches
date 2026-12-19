package p3;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class b implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19596e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ e f19597h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f f19598i;

    public /* synthetic */ b(f fVar, e eVar, int i6) {
        this.f19596e = i6;
        this.f19598i = fVar;
        this.f19597h = eVar;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f19596e;
        e eVar = this.f19597h;
        f fVar = this.f19598i;
        switch (i6) {
            case 0:
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                float f10 = fVar.f19619i;
                eVar.f19608e = fFloatValue * f10;
                float f11 = (((fFloatValue * 0.75f) * f10) / 10.0f) + (11.0f * f10);
                if (f11 != eVar.f19610g) {
                    eVar.f19610g = f11;
                }
                fVar.invalidateSelf();
                break;
            default:
                eVar.f19606c = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                fVar.invalidateSelf();
                break;
        }
    }
}
