package androidx.picker.widget;

import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class n1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2676e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f2677h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2678i;

    public /* synthetic */ n1(int i6, int i10, Object obj) {
        this.f2676e = i10;
        this.f2678i = obj;
        this.f2677h = i6;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2676e;
        int i10 = this.f2677h;
        Object obj = this.f2678i;
        int i11 = 1;
        switch (i6) {
            case 0:
                t1 t1Var = (t1) obj;
                int i12 = t1Var.f2755t;
                if (i12 != 0) {
                    t1Var.f0 = true;
                    t1Var.w = t1Var.f2732h0;
                    t1Var.J(i12 * 5);
                    ((SeslSpinningDatePickerSpinner) t1Var.f2662b).invalidate();
                    new Handler().postDelayed(new n1((int) (((double) i12) * 5.4d), 3, this), i10);
                } else {
                    t1Var.f2730g0 = true;
                }
                break;
            case 1:
                new Handler().postDelayed(new m1(5, this), 100L);
                break;
            case 2:
                e1 e1Var = (e1) obj;
                int i13 = e1Var.f2595z;
                if (i13 != 0) {
                    e1Var.f2571m0 = true;
                    e1Var.C = e1Var.f2575o0;
                    int i14 = e1Var.f2574o;
                    int i15 = e1Var.f2570m;
                    int i16 = i14 != i15 ? i13 : -i13;
                    int i17 = i14 - i15;
                    boolean z2 = e1Var.P;
                    int i18 = (z2 || i17 >= 5) ? 5 : i17;
                    float f10 = (z2 || i17 >= 5) ? 5.4f : i17 + 0.4f;
                    boolean z3 = e1Var.f2556e0;
                    int i19 = z3 ? i16 : i18 * i13;
                    if (!z3) {
                        i16 = (int) (i13 * f10);
                    }
                    e1Var.Q(i19);
                    ((SeslNumberPicker) e1Var.f2662b).invalidate();
                    new Handler().postDelayed(new n1(i16, i11, this), i10);
                } else {
                    e1Var.f2573n0 = true;
                }
                break;
            default:
                new Handler().postDelayed(new m1(1, this), 100L);
                break;
        }
    }
}
