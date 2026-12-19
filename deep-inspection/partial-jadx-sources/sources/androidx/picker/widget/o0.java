package androidx.picker.widget;

import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class o0 implements t0, v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SeslDatePickerSpinnerLayout f2683a;

    public /* synthetic */ o0(SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout) {
        this.f2683a = seslDatePickerSpinnerLayout;
    }

    @Override // androidx.picker.widget.t0
    public final void a(boolean z2) {
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2683a;
        seslDatePickerSpinnerLayout.d(z2);
        if (seslDatePickerSpinnerLayout.f2465e == z2 || z2) {
            return;
        }
        SeslNumberPicker seslNumberPicker = seslDatePickerSpinnerLayout.f2474p;
        if (seslNumberPicker.f2485e.f2559g0) {
            seslNumberPicker.setEditTextMode(false);
        }
        SeslNumberPicker seslNumberPicker2 = seslDatePickerSpinnerLayout.f2475q;
        if (seslNumberPicker2.f2485e.f2559g0) {
            seslNumberPicker2.setEditTextMode(false);
        }
        SeslNumberPicker seslNumberPicker3 = seslDatePickerSpinnerLayout.f2476r;
        if (seslNumberPicker3.f2485e.f2559g0) {
            seslNumberPicker3.setEditTextMode(false);
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x007f  */
    /* JADX WARN: Code duplicated, block: B:32:0x0086  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:36:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:38:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:40:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:44:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:54:? A[RETURN, SYNTHETIC] */
    @Override // androidx.picker.widget.v0
    public final void b(SeslNumberPicker seslNumberPicker, int i6, int i10) {
        boolean z2;
        boolean z3;
        f0 f0Var;
        int i11;
        int i12;
        int i13;
        SeslDatePicker seslDatePicker;
        Calendar calendar;
        int i14;
        Calendar calendar2;
        Calendar calendar3;
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2683a;
        seslDatePickerSpinnerLayout.f2467i.setTimeInMillis(seslDatePickerSpinnerLayout.f2470l.getTimeInMillis());
        if (!seslNumberPicker.equals(seslDatePickerSpinnerLayout.f2474p)) {
            if (seslNumberPicker.equals(seslDatePickerSpinnerLayout.f2475q)) {
                if ((i6 == 11 && i10 == 0) || (i6 == 0 && i10 == 11)) {
                    seslDatePickerSpinnerLayout.f2467i.set(2, i10);
                } else {
                    seslDatePickerSpinnerLayout.f2467i.add(2, i10 - i6);
                }
                z2 = false;
                z3 = true;
            } else {
                if (!seslNumberPicker.equals(seslDatePickerSpinnerLayout.f2476r)) {
                    throw new IllegalArgumentException();
                }
                seslDatePickerSpinnerLayout.f2467i.add(1, i10 - i6);
                z2 = true;
            }
            seslDatePickerSpinnerLayout.c(seslDatePickerSpinnerLayout.f2467i.get(1), seslDatePickerSpinnerLayout.f2467i.get(2), seslDatePickerSpinnerLayout.f2467i.get(5));
            if (z2 || z3) {
                seslDatePickerSpinnerLayout.j(false, false, z2, z3);
            }
            f0Var = seslDatePickerSpinnerLayout.A;
            if (f0Var != null) {
                i11 = seslDatePickerSpinnerLayout.f2470l.get(1);
                i12 = seslDatePickerSpinnerLayout.f2470l.get(2);
                i13 = seslDatePickerSpinnerLayout.f2470l.get(5);
                seslDatePicker = (SeslDatePicker) f0Var.f2600e;
                seslDatePicker.f2449q.set(1, i11);
                calendar = seslDatePicker.f2449q;
                calendar.set(2, i12);
                calendar.set(5, i13);
                i14 = seslDatePicker.Q;
                calendar2 = seslDatePicker.f2451r;
                calendar3 = seslDatePicker.f2453s;
                if (i14 != 1) {
                    if (calendar2.compareTo(calendar3) != 0 || calendar.compareTo(calendar3) > 0) {
                        SeslDatePicker.e(calendar3, i11, i12, i13);
                    }
                    SeslDatePicker.e(calendar2, i11, i12, i13);
                } else if (i14 != 2) {
                    SeslDatePicker.e(calendar2, i11, i12, i13);
                    SeslDatePicker.e(calendar3, i11, i12, i13);
                } else {
                    if (calendar.compareTo(calendar2) < 0) {
                        SeslDatePicker.e(calendar2, i11, i12, i13);
                    }
                    SeslDatePicker.e(calendar3, i11, i12, i13);
                }
                calendar2.after(calendar3);
                seslDatePicker.n(false);
                if (seslDatePicker.Q == 3 || !seslDatePicker.f2447p) {
                }
                int dayOffset = seslDatePicker.getDayOffset();
                SeslDatePicker.e(calendar2, i11, i12, (i13 - dayOffset) + 1);
                SeslDatePicker.e(calendar3, i11, i12, (7 - dayOffset) + i13);
                return;
            }
        }
        int actualMaximum = seslDatePickerSpinnerLayout.f2467i.getActualMaximum(5);
        if ((i6 == actualMaximum && i10 == 1) || (i6 == 1 && i10 == actualMaximum)) {
            seslDatePickerSpinnerLayout.f2467i.set(5, i10);
        } else {
            seslDatePickerSpinnerLayout.f2467i.add(5, i10 - i6);
        }
        z2 = false;
        z3 = z2;
        seslDatePickerSpinnerLayout.c(seslDatePickerSpinnerLayout.f2467i.get(1), seslDatePickerSpinnerLayout.f2467i.get(2), seslDatePickerSpinnerLayout.f2467i.get(5));
        if (z2) {
            seslDatePickerSpinnerLayout.j(false, false, z2, z3);
        } else {
            seslDatePickerSpinnerLayout.j(false, false, z2, z3);
        }
        f0Var = seslDatePickerSpinnerLayout.A;
        if (f0Var != null) {
            i11 = seslDatePickerSpinnerLayout.f2470l.get(1);
            i12 = seslDatePickerSpinnerLayout.f2470l.get(2);
            i13 = seslDatePickerSpinnerLayout.f2470l.get(5);
            seslDatePicker = (SeslDatePicker) f0Var.f2600e;
            seslDatePicker.f2449q.set(1, i11);
            calendar = seslDatePicker.f2449q;
            calendar.set(2, i12);
            calendar.set(5, i13);
            i14 = seslDatePicker.Q;
            calendar2 = seslDatePicker.f2451r;
            calendar3 = seslDatePicker.f2453s;
            if (i14 != 1) {
                if (calendar2.compareTo(calendar3) != 0) {
                    SeslDatePicker.e(calendar3, i11, i12, i13);
                } else {
                    SeslDatePicker.e(calendar3, i11, i12, i13);
                }
                SeslDatePicker.e(calendar2, i11, i12, i13);
            } else if (i14 != 2) {
                SeslDatePicker.e(calendar2, i11, i12, i13);
                SeslDatePicker.e(calendar3, i11, i12, i13);
            } else {
                if (calendar.compareTo(calendar2) < 0) {
                    SeslDatePicker.e(calendar2, i11, i12, i13);
                }
                SeslDatePicker.e(calendar3, i11, i12, i13);
            }
            calendar2.after(calendar3);
            seslDatePicker.n(false);
            if (seslDatePicker.Q == 3) {
            }
        }
    }
}
