package androidx.picker.widget;

import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class y0 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2805e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ e1 f2806h;

    public /* synthetic */ y0(e1 e1Var, int i6) {
        this.f2805e = i6;
        this.f2806h = e1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2805e;
        e1 e1Var = this.f2806h;
        switch (i6) {
            case 0:
                InputMethodManager inputMethodManager = (InputMethodManager) e1Var.f2661a.getSystemService("input_method");
                if (inputMethodManager != null && e1Var.f2559g0) {
                    EditText editText = e1Var.f2555e;
                    if (editText.isFocused() && !inputMethodManager.showSoftInput(editText, 0)) {
                        ((SeslNumberPicker) e1Var.f2662b).postDelayed(new m1(3, this), 20L);
                        break;
                    }
                }
                break;
            case 1:
                e1Var.M();
                break;
            default:
                e1Var.T = true;
                e1Var.U = true;
                e1Var.b(true ^ e1Var.f2578q);
                break;
        }
    }
}
