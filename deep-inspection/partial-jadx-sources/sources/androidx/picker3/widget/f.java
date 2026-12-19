package androidx.picker3.widget;

import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class f implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2899e;

    public f(SeslColorPicker seslColorPicker) {
        this.f2899e = seslColorPicker;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        SeslColorPicker seslColorPicker = this.f2899e;
        seslColorPicker.W = true;
        int size = seslColorPicker.G.size();
        EditText editText = seslColorPicker.P;
        if (editText != null) {
            editText.clearFocus();
        }
        try {
            ((InputMethodManager) seslColorPicker.f2829h.getSystemService("input_method")).hideSoftInputFromWindow(seslColorPicker.getWindowToken(), 0);
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        for (int i6 = 0; i6 < size && i6 < SeslColorPicker.f2825c0; i6++) {
            if (seslColorPicker.E.getChildAt(i6).equals(view)) {
                seslColorPicker.f2832k = true;
                int iIntValue = ((Integer) seslColorPicker.G.get(i6)).intValue();
                seslColorPicker.f2831j.c(iIntValue);
                seslColorPicker.c(iIntValue);
                seslColorPicker.g(iIntValue);
                SeslGradientColorSeekBar seslGradientColorSeekBar = seslColorPicker.B;
                if (seslGradientColorSeekBar != null) {
                    int progress = seslGradientColorSeekBar.getProgress();
                    seslColorPicker.J.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(progress)));
                    seslColorPicker.J.setSelection(String.valueOf(progress).length());
                }
                k kVar = seslColorPicker.f2836o;
                if (kVar != null) {
                    ((n0.f) kVar).e(iIntValue);
                }
            }
        }
        seslColorPicker.W = false;
    }
}
