package androidx.picker.widget;

import android.text.TextUtils;
import android.view.View;
import android.view.animation.PathInterpolator;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements View.OnFocusChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2544e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2545h;

    public /* synthetic */ e0(int i6, Object obj) {
        this.f2544e = i6;
        this.f2545h = obj;
    }

    @Override // android.view.View.OnFocusChangeListener
    public final void onFocusChange(View view, boolean z2) {
        int i6 = this.f2544e;
        Object obj = this.f2545h;
        switch (i6) {
            case 0:
                if (!z2) {
                    PathInterpolator pathInterpolator = SeslDatePicker.f2423x0;
                    ((SeslDatePicker) obj).l();
                }
                break;
            case 1:
                if (z2) {
                    SeslDatePicker seslDatePicker = (SeslDatePicker) obj;
                    if (seslDatePicker.f2462x == 1) {
                        seslDatePicker.setEditTextMode(false);
                    }
                }
                break;
            default:
                if (!z2) {
                    e1 e1Var = (e1) obj;
                    e1Var.f2555e.setSelection(0, 0);
                    String strValueOf = String.valueOf(((TextView) view).getText());
                    int iP = e1Var.p(strValueOf);
                    if (TextUtils.isEmpty(strValueOf) || e1Var.f2574o == iP) {
                        int i10 = e1Var.f2576p;
                        if (i10 != 1 && e1Var.f2578q && e1Var.f2580r) {
                            e1Var.b(iP % i10 == 0);
                        } else {
                            e1Var.r0();
                        }
                    } else {
                        int i11 = e1Var.f2576p;
                        if (i11 != 1 && e1Var.f2578q) {
                            e1Var.b(iP % i11 == 0);
                        }
                        e1Var.k0(iP, true);
                    }
                } else {
                    e1 e1Var2 = (e1) obj;
                    e1Var2.W(true);
                    e1Var2.f2555e.selectAll();
                }
                break;
        }
    }
}
