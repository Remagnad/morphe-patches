package androidx.picker.widget;

import android.text.Editable;
import android.text.TextWatcher;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class z1 implements TextWatcher {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2813e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2814h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2815i = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f2816j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ a2 f2817k;

    public z1(a2 a2Var, int i6) {
        this.f2817k = a2Var;
        this.f2813e = i6;
        int i10 = i6 + 1;
        this.f2814h = i10 >= 2 ? -1 : i10;
    }

    public static int b(String str) {
        char[] cArr = a2.G;
        int i6 = 0;
        for (int i10 = 0; i10 < 70; i10++) {
            if (str.equals(Character.toString(cArr[i10]))) {
                return i6 % 10;
            }
            i6++;
        }
        return -1;
    }

    public final void a() {
        a2 a2Var = this.f2817k;
        boolean zIsTouchExplorationEnabled = ((AccessibilityManager) a2Var.f2783b.getSystemService("accessibility")).isTouchExplorationEnabled();
        EditText[] editTextArr = a2Var.D;
        int i6 = this.f2813e;
        if (zIsTouchExplorationEnabled) {
            if (i6 == 0) {
                a2Var.f(Integer.parseInt(String.valueOf(editTextArr[i6].getText())));
                editTextArr[i6].selectAll();
                return;
            } else {
                if (i6 == 1) {
                    a2Var.h(Integer.parseInt(String.valueOf(editTextArr[i6].getText())));
                    editTextArr[i6].selectAll();
                    return;
                }
                return;
            }
        }
        int i10 = this.f2814h;
        if (i10 >= 0) {
            editTextArr[i10].requestFocus();
            if (editTextArr[i6].isFocused()) {
                editTextArr[i6].clearFocus();
                return;
            }
            return;
        }
        if (i6 == 1) {
            a2Var.h(Integer.parseInt(String.valueOf(editTextArr[i6].getText())));
            editTextArr[i6].selectAll();
        }
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        this.f2816j = charSequence.toString();
        this.f2815i = i11;
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        a2 a2Var = this.f2817k;
        EditText[] editTextArr = a2Var.D;
        int i12 = this.f2813e;
        String str = (String) editTextArr[i12].getTag();
        EditText[] editTextArr2 = a2Var.D;
        if (str != null && (str.equals("onClick") || str.equals("onLongClick"))) {
            editTextArr2[i12].setTag("");
            return;
        }
        if (i12 == 0) {
            if (this.f2815i == 1) {
                if (charSequence.length() == 2) {
                    if (editTextArr2[i12].isFocused()) {
                        a();
                        return;
                    }
                    return;
                } else {
                    if (charSequence.length() > 0) {
                        int iB = b(charSequence.toString());
                        if ((iB > 2 || (iB > 1 && !a2Var.f2498d)) && editTextArr2[i12].isFocused()) {
                            a();
                            return;
                        }
                        return;
                    }
                    return;
                }
            }
            return;
        }
        if (i12 != 1) {
            if (this.f2816j.length() < charSequence.length() && charSequence.length() == 2 && editTextArr2[i12].isFocused()) {
                a();
                return;
            }
            return;
        }
        if (this.f2815i == 1) {
            if (charSequence.length() == 2) {
                if (editTextArr2[i12].isFocused()) {
                    a();
                    return;
                }
                return;
            }
            if (charSequence.length() > 0) {
                int iB2 = b(charSequence.toString());
                if (iB2 >= 6 && iB2 <= 9) {
                    if (editTextArr2[i12].isFocused()) {
                        a2Var.f2500f = true;
                        a();
                        return;
                    }
                    return;
                }
                if (a2Var.f2500f && (iB2 == 5 || iB2 == 0)) {
                    a2Var.f2500f = false;
                    a2Var.f2501g = true;
                } else {
                    a2Var.f2500f = false;
                    a2Var.f2501g = false;
                }
            }
        }
    }
}
