package androidx.picker.widget;

import android.view.ViewConfiguration;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes.dex */
public final class s1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2716e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f2717h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2718i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f2719j;

    public /* synthetic */ s1(int i6, Object obj) {
        this.f2716e = i6;
        this.f2719j = obj;
    }

    public final void a(int i6) {
        int i10 = this.f2716e;
        Object obj = this.f2719j;
        switch (i10) {
            case 0:
                c();
                this.f2718i = 1;
                this.f2717h = i6;
                ((SeslSpinningDatePickerSpinner) ((t1) obj).f2662b).postDelayed(this, ViewConfiguration.getTapTimeout());
                break;
            default:
                c();
                this.f2718i = 1;
                this.f2717h = i6;
                ((SeslNumberPicker) ((e1) obj).f2662b).postDelayed(this, ViewConfiguration.getTapTimeout());
                break;
        }
    }

    public final void b(int i6) {
        int i10 = this.f2716e;
        Object obj = this.f2719j;
        switch (i10) {
            case 0:
                c();
                this.f2718i = 2;
                this.f2717h = i6;
                ((SeslSpinningDatePickerSpinner) ((t1) obj).f2662b).post(this);
                break;
            default:
                c();
                this.f2718i = 2;
                this.f2717h = i6;
                ((SeslNumberPicker) ((e1) obj).f2662b).post(this);
                break;
        }
    }

    public final void c() {
        int i6 = this.f2716e;
        Object obj = this.f2719j;
        switch (i6) {
            case 0:
                t1 t1Var = (t1) obj;
                int right = ((SeslSpinningDatePickerSpinner) t1Var.f2662b).getRight();
                LinearLayout linearLayout = t1Var.f2662b;
                int bottom = ((SeslSpinningDatePickerSpinner) linearLayout).getBottom();
                this.f2718i = 0;
                this.f2717h = 0;
                ((SeslSpinningDatePickerSpinner) linearLayout).removeCallbacks(this);
                if (t1Var.R) {
                    t1Var.R = false;
                    ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, t1Var.O, right, bottom);
                }
                if (t1Var.S) {
                    t1Var.S = false;
                    ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, 0, right, t1Var.N);
                }
                break;
            default:
                e1 e1Var = (e1) obj;
                int right2 = ((SeslNumberPicker) e1Var.f2662b).getRight();
                LinearLayout linearLayout2 = e1Var.f2662b;
                int bottom2 = ((SeslNumberPicker) linearLayout2).getBottom();
                this.f2718i = 0;
                this.f2717h = 0;
                ((SeslNumberPicker) linearLayout2).removeCallbacks(this);
                if (e1Var.Z) {
                    e1Var.Z = false;
                    ((SeslNumberPicker) linearLayout2).invalidate(0, e1Var.X, right2, bottom2);
                }
                if (e1Var.f2547a0) {
                    e1Var.f2547a0 = false;
                    ((SeslNumberPicker) linearLayout2).invalidate(0, 0, right2, e1Var.W);
                }
                break;
        }
    }

    /* JADX WARN: Type inference failed for: r9v10, types: [boolean, byte] */
    /* JADX WARN: Type inference failed for: r9v17, types: [boolean, byte] */
    /* JADX WARN: Type inference failed for: r9v21, types: [boolean, byte] */
    /* JADX WARN: Type inference failed for: r9v6, types: [boolean, byte] */
    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2716e;
        Object obj = this.f2719j;
        switch (i6) {
            case 0:
                t1 t1Var = (t1) obj;
                int right = ((SeslSpinningDatePickerSpinner) t1Var.f2662b).getRight();
                LinearLayout linearLayout = t1Var.f2662b;
                int bottom = ((SeslSpinningDatePickerSpinner) linearLayout).getBottom();
                int i10 = this.f2718i;
                if (i10 == 1) {
                    int i11 = this.f2717h;
                    if (i11 == 1) {
                        t1Var.R = true;
                        ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, t1Var.O, right, bottom);
                        break;
                    } else if (i11 == 2) {
                        t1Var.S = true;
                        ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, 0, right, t1Var.N);
                        break;
                    }
                } else if (i10 == 2) {
                    int i12 = this.f2717h;
                    if (i12 == 1) {
                        if (!t1Var.R) {
                            ((SeslSpinningDatePickerSpinner) linearLayout).postDelayed(this, ViewConfiguration.getPressedStateDuration());
                        }
                        t1Var.R = (byte) (!t1Var.R ? 1 : 0);
                        ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, t1Var.O, right, bottom);
                        break;
                    } else if (i12 == 2) {
                        if (!t1Var.S) {
                            ((SeslSpinningDatePickerSpinner) linearLayout).postDelayed(this, ViewConfiguration.getPressedStateDuration());
                        }
                        t1Var.S = (byte) (!t1Var.S ? 1 : 0);
                        ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, 0, right, t1Var.N);
                        break;
                    }
                }
                break;
            default:
                e1 e1Var = (e1) obj;
                int right2 = ((SeslNumberPicker) e1Var.f2662b).getRight();
                LinearLayout linearLayout2 = e1Var.f2662b;
                int bottom2 = ((SeslNumberPicker) linearLayout2).getBottom();
                int i13 = this.f2718i;
                if (i13 == 1) {
                    int i14 = this.f2717h;
                    if (i14 == 1) {
                        e1Var.Z = true;
                        ((SeslNumberPicker) linearLayout2).invalidate(0, e1Var.X, right2, bottom2);
                        break;
                    } else if (i14 == 2) {
                        e1Var.f2547a0 = true;
                        ((SeslNumberPicker) linearLayout2).invalidate(0, 0, right2, e1Var.W);
                        break;
                    }
                } else if (i13 == 2) {
                    int i15 = this.f2717h;
                    if (i15 == 1) {
                        if (!e1Var.Z) {
                            ((SeslNumberPicker) linearLayout2).postDelayed(this, ViewConfiguration.getPressedStateDuration());
                        }
                        e1Var.Z = (byte) (!e1Var.Z ? 1 : 0);
                        ((SeslNumberPicker) linearLayout2).invalidate(0, e1Var.X, right2, bottom2);
                        break;
                    } else if (i15 == 2) {
                        if (!e1Var.f2547a0) {
                            ((SeslNumberPicker) linearLayout2).postDelayed(this, ViewConfiguration.getPressedStateDuration());
                        }
                        e1Var.f2547a0 = (byte) (!e1Var.f2547a0 ? 1 : 0);
                        ((SeslNumberPicker) linearLayout2).invalidate(0, 0, right2, e1Var.W);
                        break;
                    }
                }
                break;
        }
    }
}
