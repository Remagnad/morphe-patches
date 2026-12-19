package androidx.picker.widget;

/* JADX INFO: loaded from: classes.dex */
public final class r1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2711e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f2712h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2713i;

    public /* synthetic */ r1(int i6, Object obj) {
        this.f2711e = i6;
        this.f2713i = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2711e;
        Object obj = this.f2713i;
        switch (i6) {
            case 0:
                t1 t1Var = (t1) obj;
                t1Var.a(this.f2712h);
                ((SeslSpinningDatePickerSpinner) t1Var.f2662b).postDelayed(this, t1Var.f2745o);
                break;
            default:
                if (this.f2712h) {
                    SeslDatePicker seslDatePicker = (SeslDatePicker) obj;
                    seslDatePicker.U.setCurrentItem(seslDatePicker.O + 1);
                } else {
                    SeslDatePicker seslDatePicker2 = (SeslDatePicker) obj;
                    seslDatePicker2.U.setCurrentItem(seslDatePicker2.O - 1);
                }
                ((SeslDatePicker) obj).postDelayed(this, 300L);
                break;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r1(SeslDatePicker seslDatePicker) {
        this(1, seslDatePicker);
        this.f2711e = 1;
    }
}
