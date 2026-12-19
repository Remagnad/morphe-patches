package androidx.picker.widget;

/* JADX INFO: loaded from: classes.dex */
public final class p1 implements androidx.dynamicanimation.animation.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2690a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f2691b;

    public /* synthetic */ p1(int i6, Object obj) {
        this.f2690a = i6;
        this.f2691b = obj;
    }

    @Override // androidx.dynamicanimation.animation.i
    public final void a(androidx.dynamicanimation.animation.k kVar, float f10, float f11) {
        int i6 = this.f2690a;
        Object obj = this.f2691b;
        switch (i6) {
            case 0:
                t1 t1Var = (t1) obj;
                float f12 = f10 - t1Var.A;
                if (!t1Var.G0 && Math.round(f12) == 0) {
                    kVar.c();
                    t1Var.j(0);
                } else {
                    if (Math.round(f12) == 0) {
                        t1Var.G0 = false;
                    }
                    t1Var.J(Math.round(f12));
                    t1Var.A = f10;
                    ((SeslSpinningDatePickerSpinner) t1Var.f2662b).invalidate();
                }
                break;
            default:
                e1 e1Var = (e1) obj;
                if (f11 <= 0.0f) {
                    f11 = -f11;
                }
                e1Var.T0 = f11;
                float f13 = f10 - e1Var.G;
                if (!e1Var.S0 && Math.round(f13) == 0) {
                    kVar.c();
                    if (!e1Var.l(0)) {
                        e1Var.r0();
                    }
                } else {
                    if (Math.round(f13) == 0) {
                        e1Var.S0 = false;
                    }
                    e1Var.Q(Math.round(f13));
                    e1Var.G = f10;
                    ((SeslNumberPicker) e1Var.f2662b).invalidate();
                }
                break;
        }
    }
}
