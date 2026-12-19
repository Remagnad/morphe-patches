package androidx.picker.widget;

import android.view.KeyEvent;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class p0 implements TextView.OnEditorActionListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2688e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2689h;

    public /* synthetic */ p0(int i6, Object obj) {
        this.f2688e = i6;
        this.f2689h = obj;
    }

    @Override // android.widget.TextView.OnEditorActionListener
    public final boolean onEditorAction(TextView textView, int i6, KeyEvent keyEvent) {
        int i10 = this.f2688e;
        Object obj = this.f2689h;
        switch (i10) {
            case 0:
                if (i6 == 6) {
                    SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = (SeslDatePickerSpinnerLayout) obj;
                    seslDatePickerSpinnerLayout.i();
                    seslDatePickerSpinnerLayout.d(false);
                }
                break;
            default:
                if (i6 == 6) {
                    a2 a2Var = (a2) obj;
                    if (!a2Var.f2501g) {
                        SeslNumberPicker seslNumberPicker = a2Var.f2503i;
                        if (!seslNumberPicker.f2485e.t() && seslNumberPicker.getValue() % 5 != 0) {
                            seslNumberPicker.f2485e.b(false);
                        }
                    }
                    a2.b(a2Var);
                    a2Var.g(false);
                }
                break;
        }
        return false;
    }
}
