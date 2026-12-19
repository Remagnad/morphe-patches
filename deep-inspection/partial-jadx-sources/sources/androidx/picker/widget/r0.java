package androidx.picker.widget;

import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import com.sec.android.app.launcher.R;
import java.util.Calendar;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class r0 implements TextWatcher {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2703e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2704h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f2705i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f2706j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f2707k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f2708l = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f2709m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ SeslDatePickerSpinnerLayout f2710n;

    public r0(SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout, int i6, int i10, boolean z2) {
        this.f2710n = seslDatePickerSpinnerLayout;
        this.f2703e = i6;
        this.f2704h = i10;
        this.f2709m = z2;
        int i11 = i10 - 1;
        this.f2706j = i11;
        if (i11 < 0) {
            this.f2706j = 2;
        }
        int i12 = i10 + 1;
        this.f2705i = i12 > 2 ? -1 : i12;
    }

    public final void a() {
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2710n;
        AccessibilityManager accessibilityManager = (AccessibilityManager) seslDatePickerSpinnerLayout.f2466h.getSystemService("accessibility");
        if (accessibilityManager == null || !accessibilityManager.isTouchExplorationEnabled()) {
            seslDatePickerSpinnerLayout.getClass();
            int i6 = this.f2705i;
            if (i6 >= 0) {
                if (!seslDatePickerSpinnerLayout.B[this.f2706j].isFocused()) {
                    seslDatePickerSpinnerLayout.B[i6].requestFocus();
                }
                EditText[] editTextArr = seslDatePickerSpinnerLayout.B;
                int i10 = this.f2704h;
                if (editTextArr[i10].isFocused()) {
                    seslDatePickerSpinnerLayout.B[i10].clearFocus();
                }
            }
        }
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        editable.toString();
        int i6 = SeslDatePickerSpinnerLayout.D;
        this.f2710n.getClass();
    }

    public final void b(int i6, String str) {
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2710n;
        EditText[] editTextArr = seslDatePickerSpinnerLayout.B;
        int i10 = this.f2704h;
        editTextArr[i10].setText(str);
        if (i6 != 0) {
            seslDatePickerSpinnerLayout.B[i10].setSelection(i6);
        }
        if (seslDatePickerSpinnerLayout.f2483z == null) {
            seslDatePickerSpinnerLayout.f2483z = Toast.makeText(seslDatePickerSpinnerLayout.f2466h, seslDatePickerSpinnerLayout.f2482y, 0);
            View viewInflate = LayoutInflater.from(seslDatePickerSpinnerLayout.f2466h).inflate(R.layout.sesl_custom_toast_layout, (ViewGroup) null);
            ((TextView) viewInflate.findViewById(R.id.message)).setText(seslDatePickerSpinnerLayout.f2482y);
            seslDatePickerSpinnerLayout.f2483z.setView(viewInflate);
        }
        seslDatePickerSpinnerLayout.f2483z.show();
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        Objects.toString(charSequence);
        int i12 = SeslDatePickerSpinnerLayout.D;
        this.f2710n.getClass();
        this.f2707k = charSequence.toString();
        this.f2708l = i11;
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        Objects.toString(charSequence);
        int i12 = SeslDatePickerSpinnerLayout.D;
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2710n;
        seslDatePickerSpinnerLayout.getClass();
        int length = charSequence.length();
        String string = charSequence.toString();
        EditText[] editTextArr = seslDatePickerSpinnerLayout.B;
        int i13 = this.f2704h;
        String str = (String) editTextArr[i13].getTag();
        if ((str == null || !("onClick".equals(str) || "onLongClick".equals(str))) && editTextArr[i13].isFocused()) {
            boolean z2 = false;
            SeslNumberPicker seslNumberPicker = seslDatePickerSpinnerLayout.f2475q;
            boolean z3 = this.f2709m;
            int i14 = this.f2703e;
            if (z3) {
                if (seslDatePickerSpinnerLayout.k() && this.f2708l == 1) {
                    int minValue = seslNumberPicker.getMinValue();
                    int i15 = Integer.parseInt(string);
                    if (length == i14) {
                        if (i15 >= minValue) {
                            a();
                            return;
                        } else if (Character.getNumericValue(string.charAt(0)) < 2) {
                            b(1, Character.toString(string.charAt(0)));
                            return;
                        } else {
                            b(0, "");
                            return;
                        }
                    }
                    if (length > 0) {
                        if (minValue >= 10 && "0".equals(string)) {
                            b(0, "");
                            return;
                        }
                        if ("1".equals(string) || "0".equals(string)) {
                            return;
                        }
                        if (i15 < minValue) {
                            b(0, "");
                            return;
                        } else {
                            a();
                            return;
                        }
                    }
                    return;
                }
                String str2 = this.f2707k;
                if (!TextUtils.isEmpty(str2) && Character.isDigit(str2.charAt(0))) {
                    return;
                }
                Locale locale = seslDatePickerSpinnerLayout.f2472n;
                if (length < i14) {
                    String language = locale.getLanguage();
                    if ((("hi".equals(language) || "ta".equals(language) || "ml".equals(language) || "te".equals(language) || "or".equals(language) || "ne".equals(language) || "as".equals(language) || "bn".equals(language) || "gu".equals(language) || "si".equals(language) || "pa".equals(language) || "kn".equals(language) || "mr".equals(language)) || "fa".equals(locale.getLanguage())) && length > 0) {
                        if (!TextUtils.isEmpty(string) && Character.isDigit(string.charAt(0))) {
                            z2 = true;
                        }
                        if (z2) {
                            return;
                        }
                        a();
                        return;
                    }
                    return;
                }
                String language2 = locale.getLanguage();
                if (!("ar".equals(language2) || "fa".equals(language2) || "ur".equals(language2))) {
                    a();
                    return;
                }
                if (TextUtils.isEmpty(this.f2707k)) {
                    for (int i16 = 0; i16 < seslDatePickerSpinnerLayout.f2471m; i16++) {
                        if (string.equals(seslDatePickerSpinnerLayout.f2481x[i16])) {
                            z2 = true;
                            break;
                        }
                    }
                    if (z2) {
                        a();
                        return;
                    }
                    return;
                }
                return;
            }
            if (this.f2708l == 1) {
                SeslNumberPicker seslNumberPicker2 = seslDatePickerSpinnerLayout.f2474p;
                if (i14 >= 3) {
                    SeslNumberPicker seslNumberPicker3 = seslDatePickerSpinnerLayout.f2476r;
                    int minValue2 = seslNumberPicker3.getMinValue();
                    int maxValue = seslNumberPicker3.getMaxValue();
                    int i17 = Integer.parseInt(string);
                    if (this.f2707k.length() >= length || length != i14) {
                        int i18 = length - 1;
                        int iPow = (int) (1000.0d / Math.pow(10.0d, i18));
                        String strSubstring = length != 1 ? string.substring(0, i18) : "";
                        if (i17 < minValue2 / iPow || i17 > maxValue / iPow) {
                            b(i18, strSubstring);
                            return;
                        }
                        return;
                    }
                    if (i17 < minValue2 || i17 > maxValue) {
                        b(3, string.substring(0, 3));
                        return;
                    }
                    int value = seslDatePickerSpinnerLayout.k() ? seslNumberPicker.getValue() - 1 : seslNumberPicker.getValue();
                    seslDatePickerSpinnerLayout.f2467i.clear();
                    seslDatePickerSpinnerLayout.f2467i.set(i17, value, seslNumberPicker2.getValue());
                    Calendar calendar = Calendar.getInstance();
                    calendar.clear();
                    calendar.set(seslDatePickerSpinnerLayout.f2468j.get(1), seslDatePickerSpinnerLayout.f2468j.get(2), seslDatePickerSpinnerLayout.f2468j.get(5));
                    if (seslDatePickerSpinnerLayout.f2467i.before(calendar) || seslDatePickerSpinnerLayout.f2467i.after(seslDatePickerSpinnerLayout.f2469k)) {
                        b(3, string.substring(0, 3));
                        return;
                    } else {
                        a();
                        return;
                    }
                }
                int minValue3 = seslNumberPicker2.getMinValue();
                int i19 = Integer.parseInt(string);
                if (this.f2707k.length() < length && length == i14) {
                    if (i19 >= minValue3) {
                        a();
                        return;
                    } else if (Character.getNumericValue(string.charAt(0)) < 4) {
                        b(1, Character.toString(string.charAt(0)));
                        return;
                    } else {
                        b(0, "");
                        return;
                    }
                }
                if ((minValue3 >= 10 && i19 == 0) || ((minValue3 >= 20 && (i19 == 0 || i19 == 1)) || (minValue3 >= 30 && (i19 == 0 || i19 == 1 || i19 == 2)))) {
                    b(0, "");
                    return;
                }
                if (i19 > 3) {
                    if (i19 < minValue3) {
                        b(0, "");
                        return;
                    }
                    a();
                }
                if ((seslDatePickerSpinnerLayout.k() ? seslNumberPicker.getValue() - 1 : seslNumberPicker.getValue()) == 1 && i19 == 3) {
                    if (i19 < minValue3) {
                        b(0, "");
                    } else {
                        a();
                    }
                }
            }
        }
    }
}
