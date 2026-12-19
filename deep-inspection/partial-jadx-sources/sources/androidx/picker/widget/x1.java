package androidx.picker.widget;

import android.os.Handler;
import android.text.TextUtils;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class x1 implements v0, t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2802a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a2 f2803b;

    public /* synthetic */ x1(a2 a2Var, int i6) {
        this.f2802a = i6;
        this.f2803b = a2Var;
    }

    @Override // androidx.picker.widget.t0
    public final void a(boolean z2) {
        a2 a2Var = this.f2803b;
        a2Var.g(z2);
        if (a2Var.f2517x == z2 || z2) {
            return;
        }
        SeslNumberPicker seslNumberPicker = a2Var.f2502h;
        if (seslNumberPicker.f2485e.f2559g0) {
            seslNumberPicker.setEditTextMode(false);
        }
        SeslNumberPicker seslNumberPicker2 = a2Var.f2503i;
        if (seslNumberPicker2.f2485e.f2559g0) {
            seslNumberPicker2.setEditTextMode(false);
        }
    }

    /* JADX WARN: Code duplicated, block: B:58:0x00b2  */
    @Override // androidx.picker.widget.v0
    public final void b(SeslNumberPicker seslNumberPicker, int i6, int i10) {
        int i11 = this.f2802a;
        int i12 = 0;
        a2 a2Var = this.f2803b;
        switch (i11) {
            case 0:
                if (!a2Var.f2498d && !a2Var.f2517x) {
                    int i13 = a2Var.w == 'K' ? 0 : 12;
                    if ((i6 == 11 && i10 == i13) || (i6 == i13 && i10 == 11)) {
                        SeslNumberPicker seslNumberPicker2 = a2Var.f2504j;
                        a2Var.f2499e = seslNumberPicker2.getValue() != 0;
                        seslNumberPicker2.setEnabled(false);
                        seslNumberPicker2.f2485e.L();
                        a2Var.f2518y = true;
                        new Handler().postDelayed(new m1(6, this), 500L);
                        break;
                    }
                }
                break;
            case 1:
                a2Var.getClass();
                break;
            default:
                if (!a2Var.f2504j.isEnabled()) {
                    a2Var.f2504j.setEnabled(true);
                }
                if (!a2Var.f2518y) {
                    boolean z2 = a2Var.f2499e;
                    if (!z2 || i10 != 0) {
                        if (z2 || i10 != 1) {
                            a2Var.f2499e = i10 == 0;
                            a2Var.j();
                            if (a2Var.f2517x) {
                                EditText editText = a2Var.f2505k;
                                if (editText != null && editText.hasFocus()) {
                                    if (!TextUtils.isEmpty(editText.getText())) {
                                        int i14 = Integer.parseInt(String.valueOf(editText.getText()));
                                        if (a2Var.f2498d) {
                                            i12 = i14;
                                        } else {
                                            boolean z3 = a2Var.f2499e;
                                            if (!z3 && i14 != 12) {
                                                i12 = i14 + 12;
                                            } else if (!z3 || i14 != 12) {
                                                i12 = i14;
                                            }
                                        }
                                        a2Var.f(i12);
                                        editText.selectAll();
                                    }
                                }
                                EditText editText2 = a2Var.f2506l;
                                if (editText2 != null && editText2.hasFocus() && !TextUtils.isEmpty(editText2.getText())) {
                                    a2Var.h(Integer.parseInt(String.valueOf(editText2.getText())));
                                    editText2.selectAll();
                                    break;
                                }
                            }
                        }
                    }
                } else {
                    a2Var.f2518y = false;
                    break;
                }
                break;
        }
    }
}
