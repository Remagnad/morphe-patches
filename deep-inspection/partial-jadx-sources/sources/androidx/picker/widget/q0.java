package androidx.picker.widget;

import android.view.FocusFinder;
import android.view.KeyEvent;
import android.view.View;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class q0 implements View.OnKeyListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2694e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2695h;

    public /* synthetic */ q0(int i6, Object obj) {
        this.f2694e = i6;
        this.f2695h = obj;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        int i10 = this.f2694e;
        Object obj = this.f2695h;
        switch (i10) {
            case 0:
                SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = (SeslDatePickerSpinnerLayout) obj;
                keyEvent.toString();
                int i11 = SeslDatePickerSpinnerLayout.D;
                seslDatePickerSpinnerLayout.getClass();
                if (keyEvent.getAction() == 1) {
                    if (i6 == 23) {
                        int i12 = seslDatePickerSpinnerLayout.getResources().getConfiguration().keyboard;
                    } else {
                        if (i6 == 61) {
                            return true;
                        }
                        if (i6 == 66 || i6 == 160) {
                            if (!seslDatePickerSpinnerLayout.f2465e) {
                                return true;
                            }
                            EditText editText = (EditText) view;
                            if ((editText.getImeOptions() & 5) == 5) {
                                View viewFindNextFocus = FocusFinder.getInstance().findNextFocus(seslDatePickerSpinnerLayout.f2473o, view, 2);
                                if (viewFindNextFocus == null) {
                                    return true;
                                }
                                viewFindNextFocus.requestFocus();
                                return true;
                            }
                            if ((editText.getImeOptions() & 6) != 6) {
                                return true;
                            }
                            seslDatePickerSpinnerLayout.i();
                            seslDatePickerSpinnerLayout.d(false);
                            return true;
                        }
                    }
                }
                return false;
            case 1:
                SeslDatePicker seslDatePicker = (SeslDatePicker) obj;
                if (seslDatePicker.f2443n) {
                    seslDatePicker.f2437k = false;
                }
                if (keyEvent.getAction() == 1 || keyEvent.getAction() == 3) {
                    seslDatePicker.l();
                }
                return false;
            default:
                if (keyEvent.getAction() == 1) {
                    if (i6 != 23) {
                        if (i6 == 61) {
                            return true;
                        }
                        if (i6 == 66 || i6 == 160) {
                            a2 a2Var = (a2) obj;
                            if (!a2Var.f2517x) {
                                return true;
                            }
                            EditText editText2 = (EditText) view;
                            if ((editText2.getImeOptions() & 5) == 5) {
                                View viewFindNextFocus2 = FocusFinder.getInstance().findNextFocus(a2Var.f2782a, view, 2);
                                if (viewFindNextFocus2 == null) {
                                    return true;
                                }
                                viewFindNextFocus2.requestFocus();
                                return true;
                            }
                            if ((editText2.getImeOptions() & 6) != 6) {
                                return true;
                            }
                            a2.b(a2Var);
                            a2Var.g(false);
                            return true;
                        }
                    } else if (((a2) obj).f2782a.getResources().getConfiguration().keyboard != 3) {
                        return true;
                    }
                }
                return false;
        }
    }
}
