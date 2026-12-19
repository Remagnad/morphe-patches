package androidx.picker.widget;

import android.os.Handler;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class m1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2673e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2674h;

    public /* synthetic */ m1(int i6, Object obj) {
        this.f2673e = i6;
        this.f2674h = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2673e;
        int i10 = 0;
        Object obj = this.f2674h;
        switch (i6) {
            case 0:
                m1 m1Var = (m1) obj;
                Object obj2 = ((n1) m1Var.f2674h).f2678i;
                ((t1) ((n1) obj2).f2678i).r(((t1) ((n1) obj2).f2678i).w);
                Object obj3 = m1Var.f2674h;
                ((t1) ((n1) ((n1) obj3).f2678i).f2678i).w.abortAnimation();
                ((t1) ((n1) ((n1) obj3).f2678i).f2678i).f2764y.abortAnimation();
                ((t1) ((n1) ((n1) obj3).f2678i).f2678i).j(0);
                Object obj4 = ((n1) obj3).f2678i;
                ((t1) ((n1) obj4).f2678i).w = ((t1) ((n1) obj4).f2678i).f2734i0;
                ((t1) ((n1) obj4).f2678i).f0 = false;
                ((SeslSpinningDatePickerSpinner) ((t1) ((n1) obj4).f2678i).f2662b).invalidate();
                ((t1) ((n1) ((n1) obj3).f2678i).f2678i).N(true);
                ((t1) ((n1) ((n1) obj3).f2678i).f2678i).getClass();
                break;
            case 1:
                n1 n1Var = (n1) obj;
                Object obj5 = ((n1) n1Var.f2678i).f2678i;
                boolean zR = ((t1) obj5).r(((t1) obj5).w);
                Object obj6 = n1Var.f2678i;
                if (!zR) {
                    Object obj7 = ((n1) obj6).f2678i;
                    ((t1) obj7).r(((t1) obj7).f2764y);
                }
                Object obj8 = ((n1) obj6).f2678i;
                ((t1) obj8).f2766z = 0;
                ((t1) obj8).w.startScroll(0, 0, 0, -n1Var.f2677h, 557);
                ((SeslSpinningDatePickerSpinner) ((t1) ((n1) obj6).f2678i).f2662b).invalidate();
                new Handler().postDelayed(new m1(i10, this), 857L);
                break;
            case 2:
                SeslDatePicker seslDatePicker = (SeslDatePicker) obj;
                seslDatePicker.U.v(seslDatePicker.O, false);
                break;
            case 3:
                y0 y0Var = (y0) obj;
                InputMethodManager inputMethodManager = (InputMethodManager) y0Var.f2806h.f2661a.getSystemService("input_method");
                if (inputMethodManager != null) {
                    e1 e1Var = y0Var.f2806h;
                    if (e1Var.f2559g0 && e1Var.f2555e.isFocused()) {
                        inputMethodManager.showSoftInput(e1Var.f2555e, 0);
                        break;
                    }
                }
                break;
            case 4:
                m1 m1Var2 = (m1) obj;
                Object obj9 = ((n1) m1Var2.f2674h).f2678i;
                ((e1) ((n1) obj9).f2678i).w(((e1) ((n1) obj9).f2678i).C);
                Object obj10 = m1Var2.f2674h;
                ((e1) ((n1) ((n1) obj10).f2678i).f2678i).C.abortAnimation();
                ((e1) ((n1) ((n1) obj10).f2678i).f2678i).E.abortAnimation();
                ((e1) ((n1) ((n1) obj10).f2678i).f2678i).l(0);
                Object obj11 = ((n1) obj10).f2678i;
                ((e1) ((n1) obj11).f2678i).C = ((e1) ((n1) obj11).f2678i).f2577p0;
                ((e1) ((n1) obj11).f2678i).f2571m0 = false;
                ((SeslNumberPicker) ((e1) ((n1) obj11).f2678i).f2662b).invalidate();
                ((e1) ((n1) ((n1) obj10).f2678i).f2678i).o0(true);
                ((e1) ((n1) ((n1) obj10).f2678i).f2678i).getClass();
                break;
            case 5:
                n1 n1Var2 = (n1) obj;
                Object obj12 = ((n1) n1Var2.f2678i).f2678i;
                boolean zW = ((e1) obj12).w(((e1) obj12).C);
                Object obj13 = n1Var2.f2678i;
                if (!zW) {
                    Object obj14 = ((n1) obj13).f2678i;
                    ((e1) obj14).w(((e1) obj14).E);
                }
                ((e1) ((n1) obj13).f2678i).o0(false);
                Object obj15 = ((n1) obj13).f2678i;
                ((e1) obj15).F = 0;
                ((e1) obj15).C.startScroll(0, 0, 0, -n1Var2.f2677h, ((e1) obj15).f2556e0 ? 857 : 557);
                ((SeslNumberPicker) ((e1) ((n1) obj13).f2678i).f2662b).invalidate();
                new Handler().postDelayed(new m1(4, this), 857L);
                break;
            case 6:
                a2 a2Var = ((x1) obj).f2803b;
                a2Var.f2518y = false;
                SeslNumberPicker seslNumberPicker = a2Var.f2504j;
                if (seslNumberPicker != null) {
                    seslNumberPicker.setEnabled(true);
                }
                break;
            default:
                a2 a2Var2 = (a2) obj;
                InputMethodManager inputMethodManager2 = (InputMethodManager) a2Var2.f2783b.getSystemService("input_method");
                if (a2Var2.f2517x && inputMethodManager2 != null) {
                    EditText editText = a2Var2.f2506l;
                    if (!editText.hasFocus()) {
                        editText = a2Var2.f2505k;
                    }
                    inputMethodManager2.showSoftInput(editText, 0);
                    break;
                }
                break;
        }
    }
}
