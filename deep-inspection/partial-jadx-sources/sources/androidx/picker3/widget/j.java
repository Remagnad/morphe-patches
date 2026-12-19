package androidx.picker3.widget;

import android.graphics.drawable.GradientDrawable;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.SeekBar;
import androidx.picker.widget.c0;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class j implements SeekBar.OnSeekBarChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2904a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2905b;

    public /* synthetic */ j(SeslColorPicker seslColorPicker, int i6) {
        this.f2904a = i6;
        this.f2905b = seslColorPicker;
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onProgressChanged(SeekBar seekBar, int i6, boolean z2) {
        int i10 = this.f2904a;
        SeslColorPicker seslColorPicker = this.f2905b;
        switch (i10) {
            case 0:
                if (z2) {
                    seslColorPicker.f2832k = true;
                    seslColorPicker.S = true;
                }
                float progress = seekBar.getProgress() / seekBar.getMax();
                seslColorPicker.D.C = seekBar.getProgress();
                if (i6 >= 0 && seslColorPicker.Q) {
                    seslColorPicker.J.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(i6)));
                    seslColorPicker.J.setSelection(String.valueOf(i6).length());
                }
                if (seslColorPicker.U) {
                    seslColorPicker.V = true;
                    seslColorPicker.J.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(i6)));
                    seslColorPicker.J.setSelection(String.valueOf(i6).length());
                    seslColorPicker.V = false;
                }
                boolean z3 = seslColorPicker.W;
                c0 c0Var = seslColorPicker.f2831j;
                if (!z3) {
                    c0Var.d(progress);
                }
                int iIntValue = c0Var.a().intValue();
                if (seslColorPicker.R) {
                    seslColorPicker.g(iIntValue);
                    seslColorPicker.R = false;
                }
                GradientDrawable gradientDrawable = seslColorPicker.w;
                if (gradientDrawable != null) {
                    gradientDrawable.setColor(iIntValue);
                }
                SeslOpacitySeekBar seslOpacitySeekBar = seslColorPicker.f2846z;
                if (seslOpacitySeekBar != null) {
                    seslOpacitySeekBar.a(iIntValue, c0Var.f2530c);
                }
                k kVar = seslColorPicker.f2836o;
                if (kVar != null) {
                    ((n0.f) kVar).e(iIntValue);
                }
                break;
            default:
                if (z2) {
                    seslColorPicker.f2832k = true;
                }
                seslColorPicker.f2831j.b(i6);
                if (i6 >= 0 && Integer.valueOf(seslColorPicker.K.getTag().toString()).intValue() == 1) {
                    int iCeil = (int) Math.ceil((i6 * 100) / 255.0f);
                    seslColorPicker.K.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(iCeil)));
                }
                Integer numA = seslColorPicker.f2831j.a();
                if (numA != null) {
                    GradientDrawable gradientDrawable2 = seslColorPicker.w;
                    if (gradientDrawable2 != null) {
                        gradientDrawable2.setColor(numA.intValue());
                    }
                    k kVar2 = seslColorPicker.f2836o;
                    if (kVar2 != null) {
                        ((n0.f) kVar2).e(numA.intValue());
                    }
                }
                break;
        }
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onStartTrackingTouch(SeekBar seekBar) {
        int i6 = this.f2904a;
        SeslColorPicker seslColorPicker = this.f2905b;
        switch (i6) {
            case 0:
                EditText editText = seslColorPicker.P;
                if (editText != null) {
                    editText.clearFocus();
                }
                try {
                    ((InputMethodManager) seslColorPicker.f2829h.getSystemService("input_method")).hideSoftInputFromWindow(seslColorPicker.getWindowToken(), 0);
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
                break;
            default:
                EditText editText2 = seslColorPicker.P;
                if (editText2 != null) {
                    editText2.clearFocus();
                }
                try {
                    ((InputMethodManager) seslColorPicker.f2829h.getSystemService("input_method")).hideSoftInputFromWindow(seslColorPicker.getWindowToken(), 0);
                } catch (Exception e10) {
                    e10.printStackTrace();
                    return;
                }
                break;
        }
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public final void onStopTrackingTouch(SeekBar seekBar) {
        switch (this.f2904a) {
            case 0:
                this.f2905b.S = false;
                break;
        }
    }
}
