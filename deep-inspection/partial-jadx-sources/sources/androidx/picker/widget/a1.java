package androidx.picker.widget;

/* JADX INFO: loaded from: classes.dex */
public final class a1 implements androidx.dynamicanimation.animation.h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2496e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2497h;

    public /* synthetic */ a1(int i6, Object obj) {
        this.f2496e = i6;
        this.f2497h = obj;
    }

    @Override // androidx.dynamicanimation.animation.h
    public final void onAnimationEnd(androidx.dynamicanimation.animation.k kVar, boolean z2, float f10, float f11) {
        int i6 = this.f2496e;
        Object obj = this.f2497h;
        switch (i6) {
            case 0:
                e1 e1Var = (e1) obj;
                e1Var.S0 = false;
                e1Var.D.forceFinished(true);
                e1Var.o0(true);
                break;
            default:
                t1 t1Var = (t1) obj;
                t1Var.G0 = false;
                t1Var.f2762x.forceFinished(true);
                t1Var.N(true);
                break;
        }
    }
}
