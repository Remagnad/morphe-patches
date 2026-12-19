package androidx.picker.widget;

import android.R;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.os.Build;
import android.text.format.DateFormat;
import android.text.format.DateUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import java.text.DateFormatSymbols;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
class SeslDatePickerSpinnerLayout extends LinearLayout {
    public static final /* synthetic */ int D = 0;
    public f0 A;
    public final EditText[] B;
    public final p0 C;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2465e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f2466h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Calendar f2467i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Calendar f2468j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Calendar f2469k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Calendar f2470l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f2471m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Locale f2472n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public SeslDatePicker f2473o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final SeslNumberPicker f2474p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final SeslNumberPicker f2475q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final SeslNumberPicker f2476r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final EditText f2477s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final EditText f2478t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final EditText f2479u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final View f2480v;
    public final View w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String[] f2481x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final String f2482y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Toast f2483z;

    public SeslDatePickerSpinnerLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.datePickerStyle, 0);
        o0 o0Var = new o0(this);
        this.B = new EditText[3];
        this.C = new p0(0, this);
        this.f2466h = context;
        LayoutInflater.from(context).inflate(com.sec.android.app.launcher.R.layout.sesl_date_picker_spinner, (ViewGroup) this, true);
        Locale locale = Locale.getDefault();
        this.f2472n = locale;
        b(locale);
        o0 o0Var2 = new o0(this);
        LinearLayout linearLayout = (LinearLayout) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_pickers);
        this.f2480v = findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_spinner_day_padding);
        this.w = findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_spinner_year_padding);
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_spinner_day);
        this.f2474p = seslNumberPicker;
        this.f2477s = (EditText) seslNumberPicker.findViewById(com.sec.android.app.launcher.R.id.numberpicker_input);
        seslNumberPicker.setFormatter(SeslNumberPicker.getTwoDigitFormatter());
        seslNumberPicker.setOnValueChangedListener(o0Var2);
        seslNumberPicker.setOnEditTextModeChangedListener(o0Var);
        seslNumberPicker.setMaxInputLength(2);
        seslNumberPicker.f2485e.m0();
        SeslNumberPicker seslNumberPicker2 = (SeslNumberPicker) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_spinner_month);
        this.f2475q = seslNumberPicker2;
        EditText editText = (EditText) seslNumberPicker2.findViewById(com.sec.android.app.launcher.R.id.numberpicker_input);
        this.f2478t = editText;
        boolean zK = k();
        e1 e1Var = seslNumberPicker2.f2485e;
        if (zK) {
            seslNumberPicker2.setMinValue(1);
            seslNumberPicker2.setMaxValue(12);
            e1Var.m0();
            seslNumberPicker2.setMaxInputLength(2);
        } else {
            seslNumberPicker2.setMinValue(0);
            seslNumberPicker2.setMaxValue(this.f2471m - 1);
            seslNumberPicker2.setFormatter(null);
            seslNumberPicker2.setDisplayedValues(this.f2481x);
            editText.setInputType(1);
            e1Var.d0();
        }
        seslNumberPicker2.setOnValueChangedListener(o0Var2);
        seslNumberPicker2.setOnEditTextModeChangedListener(o0Var);
        SeslNumberPicker seslNumberPicker3 = (SeslNumberPicker) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_spinner_year);
        this.f2476r = seslNumberPicker3;
        this.f2479u = (EditText) seslNumberPicker3.findViewById(com.sec.android.app.launcher.R.id.numberpicker_input);
        seslNumberPicker3.setOnValueChangedListener(o0Var2);
        seslNumberPicker3.setOnEditTextModeChangedListener(o0Var);
        seslNumberPicker3.setMaxInputLength(4);
        seslNumberPicker3.f2485e.m0();
        Typeface typefaceCreate = Build.VERSION.SDK_INT >= 34 ? Typeface.create(Typeface.create("sec", 0), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, false) : Typeface.create("sec-roboto-light", 1);
        seslNumberPicker.setTextTypeface(typefaceCreate);
        seslNumberPicker2.setTextTypeface(typefaceCreate);
        seslNumberPicker3.setTextTypeface(typefaceCreate);
        this.f2482y = context.getResources().getString(com.sec.android.app.launcher.R.string.sesl_number_picker_invalid_value_entered);
        f();
        seslNumberPicker.setPickerContentDescription(context.getResources().getString(com.sec.android.app.launcher.R.string.sesl_date_picker_day));
        seslNumberPicker2.setPickerContentDescription(context.getResources().getString(com.sec.android.app.launcher.R.string.sesl_date_picker_month));
        seslNumberPicker3.setPickerContentDescription(context.getResources().getString(com.sec.android.app.launcher.R.string.sesl_date_picker_year));
        this.f2470l.setTimeInMillis(System.currentTimeMillis());
        c(this.f2470l.get(1), this.f2470l.get(2), this.f2470l.get(5));
        j(true, true, true, true);
        linearLayout.removeAllViews();
        char[] dateFormatOrder = DateFormat.getDateFormatOrder(context);
        int length = dateFormatOrder.length;
        for (int i6 = 0; i6 < length; i6++) {
            char c3 = dateFormatOrder[i6];
            if (c3 == 'M') {
                SeslNumberPicker seslNumberPicker4 = this.f2475q;
                linearLayout.addView(seslNumberPicker4);
                e(seslNumberPicker4, length, i6);
            } else if (c3 == 'd') {
                SeslNumberPicker seslNumberPicker5 = this.f2474p;
                linearLayout.addView(seslNumberPicker5);
                e(seslNumberPicker5, length, i6);
            } else {
                if (c3 != 'y') {
                    throw new IllegalArgumentException(Arrays.toString(dateFormatOrder));
                }
                SeslNumberPicker seslNumberPicker6 = this.f2476r;
                linearLayout.addView(seslNumberPicker6);
                e(seslNumberPicker6, length, i6);
            }
        }
        char c7 = dateFormatOrder[0];
        View view = this.w;
        View view2 = this.f2480v;
        if (c7 == 'y') {
            linearLayout.addView(view, 0);
            linearLayout.addView(view2);
        } else {
            linearLayout.addView(view2, 0);
            linearLayout.addView(view);
        }
        char c10 = dateFormatOrder[0];
        char c11 = dateFormatOrder[1];
        if (c10 == 'M') {
            g(0);
            return;
        }
        if (c10 == 'd') {
            g(1);
        } else {
            if (c10 != 'y') {
                return;
            }
            if (c11 == 'd') {
                g(3);
            } else {
                g(2);
            }
        }
    }

    public static Calendar a(Calendar calendar, Locale locale) {
        if (calendar == null) {
            return Calendar.getInstance(locale);
        }
        long timeInMillis = calendar.getTimeInMillis();
        Calendar calendar2 = Calendar.getInstance(locale);
        calendar2.setTimeInMillis(timeInMillis);
        return calendar2;
    }

    public static void e(SeslNumberPicker seslNumberPicker, int i6, int i10) {
        ((TextView) seslNumberPicker.findViewById(com.sec.android.app.launcher.R.id.numberpicker_input)).setImeOptions(i10 < i6 + (-1) ? 33554437 : 33554438);
    }

    public final void b(Locale locale) {
        this.f2467i = a(this.f2467i, locale);
        this.f2468j = a(this.f2468j, locale);
        this.f2469k = a(this.f2469k, locale);
        this.f2470l = a(this.f2470l, locale);
        this.f2471m = this.f2467i.getActualMaximum(2) + 1;
        this.f2481x = new DateFormatSymbols().getShortMonths();
        int i6 = 0;
        while (true) {
            String[] strArr = this.f2481x;
            if (i6 >= strArr.length) {
                break;
            }
            strArr[i6] = strArr[i6].toUpperCase();
            i6++;
        }
        if (k()) {
            this.f2481x = new String[this.f2471m];
            int i10 = 0;
            while (i10 < this.f2471m) {
                int i11 = i10 + 1;
                this.f2481x[i10] = String.format("%d", Integer.valueOf(i11));
                i10 = i11;
            }
        }
    }

    public final void c(int i6, int i10, int i11) {
        this.f2470l.set(i6, i10, i11);
        if (this.f2470l.before(this.f2468j)) {
            this.f2470l.setTimeInMillis(this.f2468j.getTimeInMillis());
        } else if (this.f2470l.after(this.f2469k)) {
            this.f2470l.setTimeInMillis(this.f2469k.getTimeInMillis());
        }
    }

    public final void d(boolean z2) {
        if (this.f2465e == z2) {
            return;
        }
        this.f2465e = z2;
        InputMethodManager inputMethodManager = (InputMethodManager) this.f2466h.getSystemService("input_method");
        SeslNumberPicker seslNumberPicker = this.f2474p;
        seslNumberPicker.setEditTextMode(z2);
        this.f2475q.setEditTextMode(z2);
        this.f2476r.setEditTextMode(z2);
        if (inputMethodManager != null) {
            if (this.f2465e) {
                inputMethodManager.showSoftInput(seslNumberPicker, 0);
            } else {
                inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
            }
        }
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        onPopulateAccessibilityEvent(accessibilityEvent);
        return true;
    }

    public final void f() {
        Resources resources = this.f2466h.getResources();
        int integer = resources.getInteger(com.sec.android.app.launcher.R.integer.sesl_date_picker_spinner_number_text_size);
        int integer2 = resources.getInteger(com.sec.android.app.launcher.R.integer.sesl_date_picker_spinner_number_text_size_with_unit);
        float f10 = integer;
        SeslNumberPicker seslNumberPicker = this.f2474p;
        seslNumberPicker.setTextSize(f10);
        SeslNumberPicker seslNumberPicker2 = this.f2476r;
        seslNumberPicker2.setTextSize(f10);
        String language = this.f2472n.getLanguage();
        if ("my".equals(language) || "ml".equals(language) || "bn".equals(language) || "ar".equals(language) || "fa".equals(language)) {
            integer = resources.getInteger(com.sec.android.app.launcher.R.integer.sesl_date_picker_spinner_long_month_text_size);
        } else if ("ga".equals(language)) {
            integer = resources.getInteger(com.sec.android.app.launcher.R.integer.sesl_date_picker_spinner_long_month_text_size) - 1;
        } else if ("hu".equals(language)) {
            integer -= 4;
        }
        boolean zK = k();
        SeslNumberPicker seslNumberPicker3 = this.f2475q;
        if (zK) {
            seslNumberPicker3.setTextSize(f10);
        } else {
            seslNumberPicker3.setTextSize(integer);
        }
        if ("ko".equals(language) || "zh".equals(language) || "ja".equals(language)) {
            float f11 = integer2;
            seslNumberPicker.setTextSize(f11);
            seslNumberPicker3.setTextSize(f11);
            seslNumberPicker2.setTextSize(f11);
            seslNumberPicker.setDateUnit(997);
            seslNumberPicker3.setDateUnit(998);
            seslNumberPicker2.setDateUnit(999);
        }
    }

    public final void g(int i6) {
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        k();
        if (i6 == 0) {
            i10 = 0;
            i11 = 2;
            i12 = 1;
        } else if (i6 != 1) {
            if (i6 == 2) {
                i13 = 2;
                i14 = 1;
            } else if (i6 != 3) {
                i11 = -1;
                i10 = -1;
                i12 = -1;
            } else {
                i14 = 2;
                i13 = 1;
            }
            i12 = i13;
            i10 = i14;
            i11 = 0;
        } else {
            i12 = 0;
            i11 = 2;
            i10 = 1;
        }
        EditText editText = this.f2476r.getEditText();
        EditText[] editTextArr = this.B;
        editTextArr[i11] = editText;
        editTextArr[i10] = this.f2475q.getEditText();
        editTextArr[i12] = this.f2474p.getEditText();
        editTextArr[i11].addTextChangedListener(new r0(this, 4, i11, false));
        if (k()) {
            editTextArr[i10].addTextChangedListener(new r0(this, 2, i10, true));
        } else {
            editTextArr[i10].addTextChangedListener(new r0(this, 3, i10, true));
        }
        editTextArr[i12].addTextChangedListener(new r0(this, 2, i12, false));
        if (i6 != 3 || k()) {
            editTextArr[editTextArr.length - 1].setOnEditorActionListener(this.C);
        }
        editTextArr[i11].setOnKeyListener(new q0(0, this));
        editTextArr[i10].setOnKeyListener(new q0(0, this));
        editTextArr[i12].setOnKeyListener(new q0(0, this));
    }

    public final void h(int i6, int i10, int i11) {
        if ((this.f2470l.get(1) == i6 && this.f2470l.get(2) == i10 && this.f2470l.get(5) == i11) ? false : true) {
            c(i6, i10, i11);
            j(true, true, true, true);
        }
    }

    public final void i() {
        InputMethodManager inputMethodManager = (InputMethodManager) this.f2466h.getSystemService("input_method");
        if (inputMethodManager != null) {
            EditText editText = this.f2479u;
            if (inputMethodManager.isActive(editText)) {
                inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
                editText.clearFocus();
                return;
            }
            EditText editText2 = this.f2478t;
            if (inputMethodManager.isActive(editText2)) {
                inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
                editText2.clearFocus();
                return;
            }
            EditText editText3 = this.f2477s;
            if (inputMethodManager.isActive(editText3)) {
                inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
                editText3.clearFocus();
            }
        }
    }

    public final void j(boolean z2, boolean z3, boolean z9, boolean z10) {
        EditText[] editTextArr;
        int actualMaximum;
        int i6;
        int i10;
        int i11;
        SeslNumberPicker seslNumberPicker = this.f2476r;
        if (z3) {
            seslNumberPicker.setMinValue(this.f2468j.get(1));
            seslNumberPicker.setMaxValue(this.f2469k.get(1));
            seslNumberPicker.setWrapSelectorWheel(false);
        }
        SeslNumberPicker seslNumberPicker2 = this.f2475q;
        if (z9) {
            if (this.f2469k.get(1) - this.f2468j.get(1) == 0) {
                i10 = this.f2468j.get(2);
                i11 = this.f2469k.get(2);
            } else {
                int i12 = this.f2470l.get(1);
                if (i12 == this.f2468j.get(1)) {
                    i10 = this.f2468j.get(2);
                } else if (i12 == this.f2469k.get(1)) {
                    i11 = this.f2469k.get(2);
                    i10 = 0;
                } else {
                    i10 = 0;
                }
                i11 = 11;
            }
            if (k()) {
                i10++;
                i11++;
            }
            seslNumberPicker2.setDisplayedValues(null);
            seslNumberPicker2.setMinValue(i10);
            seslNumberPicker2.setMaxValue(i11);
            if (!k()) {
                seslNumberPicker2.setDisplayedValues((String[]) Arrays.copyOfRange(this.f2481x, seslNumberPicker2.getMinValue(), seslNumberPicker2.getMaxValue() + 1));
            }
        }
        SeslNumberPicker seslNumberPicker3 = this.f2474p;
        if (z10) {
            int i13 = this.f2469k.get(1) - this.f2468j.get(1);
            int i14 = this.f2469k.get(2) - this.f2468j.get(2);
            if (i13 == 0 && i14 == 0) {
                i6 = this.f2468j.get(5);
                actualMaximum = this.f2469k.get(5);
            } else {
                int i15 = this.f2470l.get(1);
                int i16 = this.f2470l.get(2);
                if (i15 == this.f2468j.get(1) && i16 == this.f2468j.get(2)) {
                    i6 = this.f2468j.get(5);
                    actualMaximum = this.f2470l.getActualMaximum(5);
                } else {
                    actualMaximum = (i15 == this.f2469k.get(1) && i16 == this.f2469k.get(2)) ? this.f2469k.get(5) : this.f2470l.getActualMaximum(5);
                    i6 = 1;
                }
            }
            seslNumberPicker3.setMinValue(i6);
            seslNumberPicker3.setMaxValue(actualMaximum);
        }
        if (z2) {
            seslNumberPicker.setValue(this.f2470l.get(1));
            int i17 = this.f2470l.get(2);
            if (k()) {
                seslNumberPicker2.setValue(i17 + 1);
            } else {
                seslNumberPicker2.setValue(i17);
            }
            seslNumberPicker3.setValue(this.f2470l.get(5));
            if (k()) {
                this.f2478t.setRawInputType(2);
            }
            if (!this.f2465e || (editTextArr = this.B) == null) {
                return;
            }
            for (EditText editText : editTextArr) {
                if (editText.hasFocus()) {
                    editText.setSelection(0, 0);
                    editText.selectAll();
                    return;
                }
            }
        }
    }

    public final boolean k() {
        return Character.isDigit(this.f2481x[0].charAt(0));
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        b(configuration.locale);
        f();
    }

    @Override // android.view.View
    public final void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.getText().add(DateUtils.formatDateTime(this.f2466h, this.f2470l.getTimeInMillis(), 20));
    }

    @Override // android.view.View, android.view.ViewParent
    public final void requestLayout() {
        super.requestLayout();
        SeslNumberPicker seslNumberPicker = this.f2474p;
        if (seslNumberPicker != null) {
            seslNumberPicker.requestLayout();
        }
        SeslNumberPicker seslNumberPicker2 = this.f2476r;
        if (seslNumberPicker2 != null) {
            seslNumberPicker2.requestLayout();
        }
        SeslNumberPicker seslNumberPicker3 = this.f2475q;
        if (seslNumberPicker3 != null) {
            seslNumberPicker3.requestLayout();
        }
    }

    @Override // android.view.View
    public final void setEnabled(boolean z2) {
        this.f2474p.setEnabled(z2);
        this.f2475q.setEnabled(z2);
        this.f2476r.setEnabled(z2);
    }
}
