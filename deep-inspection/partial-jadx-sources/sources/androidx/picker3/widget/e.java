package androidx.picker3.widget;

import android.text.Editable;
import android.text.TextWatcher;
import android.widget.EditText;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class e implements TextWatcher {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ EditText f2897e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2898h;

    public e(SeslColorPicker seslColorPicker, EditText editText) {
        this.f2898h = seslColorPicker;
        this.f2897e = editText;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        EditText editText = this.f2897e;
        SeslColorPicker seslColorPicker = this.f2898h;
        try {
            if (Integer.parseInt(editable.toString()) > 255) {
                if (editText == seslColorPicker.H.get(0)) {
                    seslColorPicker.M.setText("255");
                }
                if (editText == seslColorPicker.H.get(1)) {
                    seslColorPicker.N.setText("255");
                }
                if (editText == seslColorPicker.H.get(2)) {
                    seslColorPicker.O.setText("255");
                }
            }
        } catch (NumberFormatException e3) {
            e3.printStackTrace();
            if (editText == seslColorPicker.H.get(0)) {
                seslColorPicker.M.setText("0");
            }
            if (editText == seslColorPicker.H.get(1)) {
                seslColorPicker.N.setText("0");
            }
            if (editText == seslColorPicker.H.get(2)) {
                seslColorPicker.O.setText("0");
            }
        }
        seslColorPicker.U = true;
        EditText editText2 = seslColorPicker.M;
        editText2.setSelection(editText2.getText().length());
        EditText editText3 = seslColorPicker.N;
        editText3.setSelection(editText3.getText().length());
        EditText editText4 = seslColorPicker.O;
        editText4.setSelection(editText4.getText().length());
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        this.f2898h.f2837p = charSequence.toString().trim();
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        String string = charSequence.toString();
        SeslColorPicker seslColorPicker = this.f2898h;
        if (string.equalsIgnoreCase(seslColorPicker.f2837p) || string.trim().length() <= 0) {
            return;
        }
        int iIntValue = ((Integer.valueOf(seslColorPicker.M.getText().toString().trim().length() > 0 ? seslColorPicker.M.getText().toString().trim() : "0").intValue() & ScoverState.TYPE_NFC_SMART_COVER) << 16) | ((Integer.valueOf(seslColorPicker.f2846z.getProgress()).intValue() & ScoverState.TYPE_NFC_SMART_COVER) << 24) | ((Integer.valueOf(seslColorPicker.N.getText().toString().trim().length() > 0 ? seslColorPicker.N.getText().toString().trim() : "0").intValue() & ScoverState.TYPE_NFC_SMART_COVER) << 8) | (Integer.valueOf(seslColorPicker.O.getText().toString().trim().length() > 0 ? seslColorPicker.O.getText().toString().trim() : "0").intValue() & ScoverState.TYPE_NFC_SMART_COVER);
        String str = String.format("%08x", Integer.valueOf(iIntValue & (-1)));
        String strSubstring = str.substring(2, str.length());
        seslColorPicker.L.setText("" + strSubstring.toUpperCase());
        EditText editText = seslColorPicker.L;
        editText.setSelection(editText.getText().length());
        if (!seslColorPicker.S && !seslColorPicker.T) {
            seslColorPicker.c(iIntValue);
        }
        k kVar = seslColorPicker.f2836o;
        if (kVar != null) {
            ((n0.f) kVar).e(iIntValue);
        }
    }
}
