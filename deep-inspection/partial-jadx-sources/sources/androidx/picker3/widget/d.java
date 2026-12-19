package androidx.picker3.widget;

import android.graphics.Color;
import android.text.Editable;
import android.text.TextWatcher;
import android.widget.EditText;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class d implements TextWatcher {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2895e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2896h;

    public /* synthetic */ d(SeslColorPicker seslColorPicker, int i6) {
        this.f2895e = i6;
        this.f2896h = seslColorPicker;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        int i6 = this.f2895e;
        SeslColorPicker seslColorPicker = this.f2896h;
        switch (i6) {
            case 0:
                break;
            case 1:
                try {
                    int i10 = Integer.parseInt(editable.toString());
                    if (seslColorPicker.K.getText().toString().startsWith("0") && seslColorPicker.K.getText().length() > 1) {
                        seslColorPicker.K.setText("" + Integer.parseInt(seslColorPicker.K.getText().toString()));
                    } else if (i10 > 100) {
                        seslColorPicker.K.setText("" + String.format(Locale.getDefault(), "%d", 100));
                    }
                } catch (NumberFormatException e3) {
                    e3.printStackTrace();
                }
                EditText editText = seslColorPicker.K;
                editText.setSelection(editText.getText().length());
                break;
            default:
                if (!seslColorPicker.V) {
                    try {
                        int i11 = Integer.parseInt(editable.toString());
                        if (seslColorPicker.J.getText().toString().startsWith("0") && seslColorPicker.J.getText().length() > 1) {
                            seslColorPicker.J.setText("" + Integer.parseInt(seslColorPicker.J.getText().toString()));
                        } else if (i11 > 100) {
                            seslColorPicker.J.setText("" + String.format(Locale.getDefault(), "%d", 100));
                        }
                    } catch (NumberFormatException e10) {
                        e10.printStackTrace();
                    }
                    EditText editText2 = seslColorPicker.J;
                    editText2.setSelection(editText2.getText().length());
                }
                break;
        }
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        int iIntValue;
        int i12 = this.f2895e;
        SeslColorPicker seslColorPicker = this.f2896h;
        switch (i12) {
            case 0:
                int length = charSequence.toString().trim().length();
                if (length > 0 && length == 6) {
                    int color = Color.parseColor("#" + charSequence.toString());
                    if (!seslColorPicker.M.getText().toString().trim().equalsIgnoreCase("" + Color.red(color))) {
                        seslColorPicker.M.setText("" + Color.red(color));
                    }
                    if (!seslColorPicker.N.getText().toString().trim().equalsIgnoreCase("" + Color.green(color))) {
                        seslColorPicker.N.setText("" + Color.green(color));
                    }
                    if (!seslColorPicker.O.getText().toString().trim().equalsIgnoreCase("" + Color.blue(color))) {
                        seslColorPicker.O.setText("" + Color.blue(color));
                    }
                }
                break;
            case 1:
                if (seslColorPicker.f2846z != null && charSequence.toString().trim().length() > 0 && (iIntValue = Integer.valueOf(charSequence.toString()).intValue()) <= 100 && seslColorPicker.f2832k) {
                    int i13 = (iIntValue * ScoverState.TYPE_NFC_SMART_COVER) / 100;
                    seslColorPicker.K.setTag(0);
                    seslColorPicker.f2846z.setProgress(i13);
                    break;
                }
                break;
            default:
                if (!seslColorPicker.V) {
                    try {
                        if (seslColorPicker.B != null && charSequence.toString().trim().length() > 0) {
                            int iIntValue2 = Integer.valueOf(charSequence.toString()).intValue();
                            seslColorPicker.R = true;
                            seslColorPicker.Q = false;
                            if (iIntValue2 <= 100) {
                                seslColorPicker.J.setTag(0);
                                seslColorPicker.B.setProgress(iIntValue2);
                            }
                            break;
                        }
                    } catch (Exception e3) {
                        e3.printStackTrace();
                        return;
                    }
                }
                break;
        }
    }
}
