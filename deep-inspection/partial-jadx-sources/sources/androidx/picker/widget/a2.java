package androidx.picker.widget;

import android.R;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.icu.text.DateFormatSymbols;
import android.icu.util.GregorianCalendar;
import android.os.Build;
import android.provider.Settings;
import android.text.SpannableStringBuilder;
import android.text.format.DateFormat;
import android.text.format.DateUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.io.File;
import java.lang.reflect.Method;
import java.util.Calendar;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class a2 extends u1 {
    public static final char[] G = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 1632, 1633, 1634, 1635, 1636, 1637, 1638, 1639, 1640, 1641, 1776, 1777, 1778, 1779, 1780, 1781, 1782, 1783, 1784, 1785, 2406, 2407, 2408, 2409, 2410, 2411, 2412, 2413, 2414, 2415, 2534, 2535, 2536, 2537, 2538, 2539, 2540, 2541, 2542, 2543, 3302, 3303, 3304, 3305, 3306, 3307, 3308, 3309, 3310, 3311, 4160, 4161, 4162, 4163, 4164, 4165, 4166, 4167, 4168, 4169};
    public final int A;
    public final int B;
    public int C;
    public final EditText[] D;
    public final x1 E;
    public final p0 F;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2498d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2499e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f2500f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2501g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SeslNumberPicker f2502h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SeslNumberPicker f2503i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final SeslNumberPicker f2504j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final EditText f2505k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final EditText f2506l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final TextView f2507m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final View f2508n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final View f2509o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final View f2510p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final View f2511q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final View f2512r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final LinearLayout f2513s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f2514t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Calendar f2515u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f2516v;
    public char w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f2517x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f2518y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final boolean f2519z;

    public a2(SeslTimePicker seslTimePicker, Context context, AttributeSet attributeSet) {
        String[] amPmStrings;
        String string;
        Typeface typefaceCreateFromFile;
        int i6;
        super(seslTimePicker, context);
        int i10 = 0;
        this.f2500f = false;
        this.f2501g = false;
        int i11 = 1;
        this.f2514t = true;
        this.f2518y = false;
        this.C = 1;
        this.D = new EditText[3];
        x1 x1Var = new x1(this, 3);
        this.E = x1Var;
        p0 p0Var = new p0(i11, this);
        this.F = p0Var;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, s1.a.f21850f, R.attr.timePickerStyle, 0);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(0, false);
        this.f2519z = z2;
        int i12 = typedArrayObtainStyledAttributes.getInt(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i13 = 2;
        if (!z2) {
            layoutInflaterFrom.inflate(com.sec.android.app.launcher.R.layout.sesl_time_picker_spinner, (ViewGroup) seslTimePicker, true);
        } else if (i12 == 1) {
            layoutInflaterFrom.inflate(com.sec.android.app.launcher.R.layout.sesl_spinning_datepicker_time_picker_spinner_phone, (ViewGroup) seslTimePicker, true);
        } else if (i12 == 2) {
            layoutInflaterFrom.inflate(com.sec.android.app.launcher.R.layout.sesl_spinning_datepicker_time_picker_spinner_multipane, (ViewGroup) seslTimePicker, true);
        } else {
            layoutInflaterFrom.inflate(com.sec.android.app.launcher.R.layout.sesl_spinning_datepicker_time_picker_spinner, (ViewGroup) seslTimePicker, true);
        }
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) seslTimePicker.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_hour);
        this.f2502h = seslNumberPicker;
        seslNumberPicker.setPickerContentDescription(context.getResources().getString(com.sec.android.app.launcher.R.string.sesl_time_picker_hour));
        seslNumberPicker.setOnEditTextModeChangedListener(x1Var);
        seslNumberPicker.setOnValueChangedListener(new x1(this, i10));
        EditText editText = (EditText) seslNumberPicker.findViewById(com.sec.android.app.launcher.R.id.numberpicker_input);
        this.f2505k = editText;
        seslNumberPicker.f2485e.m0();
        editText.setImeOptions(33554437);
        seslNumberPicker.setMaxInputLength(2);
        editText.setOnEditorActionListener(p0Var);
        TextView textView = (TextView) seslTimePicker.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_divider);
        this.f2507m = textView;
        if (textView != null) {
            String bestDateTimePattern = DateFormat.getBestDateTimePattern(this.f2784c, this.f2498d ? "Hm" : "hm");
            int i14 = 0;
            boolean z3 = false;
            while (true) {
                if (i14 >= bestDateTimePattern.length()) {
                    string = PairAppsItem.DELIMITER_USER_ID;
                    break;
                }
                char cCharAt = bestDateTimePattern.charAt(i14);
                if (cCharAt != ' ') {
                    if (cCharAt == '\'') {
                        if (z3) {
                            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(bestDateTimePattern.substring(i14));
                            int length = spannableStringBuilder.length();
                            if (1 >= length || spannableStringBuilder.charAt(1) != '\'') {
                                spannableStringBuilder.delete(0, 1);
                                int i15 = length - 1;
                                int i16 = 0;
                                i6 = 0;
                                while (i16 < i15) {
                                    if (spannableStringBuilder.charAt(i16) == '\'') {
                                        int i17 = i16 + 1;
                                        if (i17 >= i15 || spannableStringBuilder.charAt(i17) != '\'') {
                                            spannableStringBuilder.delete(i16, i17);
                                            break;
                                        }
                                        spannableStringBuilder.delete(i16, i17);
                                        i15--;
                                        i6++;
                                        i16 = i17;
                                    } else {
                                        i16++;
                                        i6++;
                                    }
                                }
                            } else {
                                spannableStringBuilder.delete(0, 1);
                                i6 = 1;
                            }
                            string = spannableStringBuilder.subSequence(0, i6).toString();
                            break;
                        }
                    } else if (cCharAt != 'H' && cCharAt != 'K' && cCharAt != 'h' && cCharAt != 'k') {
                        if (z3) {
                            string = Character.toString(bestDateTimePattern.charAt(i14));
                            break;
                        }
                    } else {
                        z3 = true;
                    }
                }
                i14++;
            }
            TextView textView2 = this.f2507m;
            textView2.setText(string);
            Typeface typefaceDefaultFromStyle = Typeface.defaultFromStyle(0);
            Typeface typefaceCreate = Typeface.create("sec-roboto-condensed-light", 0);
            Typeface typefaceCreate2 = Build.VERSION.SDK_INT >= 34 ? Typeface.create(Typeface.create("sec", 0), HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false) : Typeface.create("sec-roboto-light", 0);
            if (!typefaceDefaultFromStyle.equals(typefaceCreate2)) {
                typefaceCreate = typefaceCreate2;
            } else if (typefaceCreate.equals(typefaceCreate2)) {
                typefaceCreate = Typeface.create("sans-serif-thin", 0);
            }
            String string2 = Settings.System.getString(this.f2783b.getContentResolver(), "theme_font_clock");
            if (string2 != null && !string2.equals("")) {
                if (new File(string2).exists()) {
                    try {
                        typefaceCreateFromFile = Typeface.createFromFile(string2);
                    } catch (Exception unused) {
                        typefaceCreateFromFile = null;
                    }
                } else {
                    typefaceCreateFromFile = null;
                }
                textView2.setTypeface(typefaceCreateFromFile);
            }
            textView2.setTypeface(typefaceCreate);
        }
        Resources resources = this.f2782a.getResources();
        int i18 = resources.getConfiguration().smallestScreenWidthDp;
        if (i18 >= 600) {
            this.A = resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_time_picker_dialog_min_width);
        } else {
            this.A = (int) (TypedValue.applyDimension(1, i18, resources.getDisplayMetrics()) + 0.5f);
        }
        this.B = resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_time_picker_spinner_height);
        SeslNumberPicker seslNumberPicker2 = (SeslNumberPicker) this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_minute);
        this.f2503i = seslNumberPicker2;
        seslNumberPicker2.f2485e.m0();
        seslNumberPicker2.setMinValue(0);
        seslNumberPicker2.setMaxValue(59);
        seslNumberPicker2.setOnLongPressUpdateInterval(100L);
        seslNumberPicker2.setSkipValuesOnLongPressEnabled(true);
        seslNumberPicker2.setFormatter(SeslNumberPicker.getTwoDigitFormatter());
        seslNumberPicker2.setPickerContentDescription(context.getResources().getString(com.sec.android.app.launcher.R.string.sesl_time_picker_minute));
        seslNumberPicker2.setOnEditTextModeChangedListener(this.E);
        seslNumberPicker2.setOnValueChangedListener(new x1(this, i11));
        EditText editText2 = (EditText) seslNumberPicker2.findViewById(com.sec.android.app.launcher.R.id.numberpicker_input);
        this.f2506l = editText2;
        editText2.setImeOptions(33554438);
        seslNumberPicker2.setMaxInputLength(2);
        editText2.setOnEditorActionListener(this.F);
        String[] strArr = new String[2];
        DateFormatSymbols dateFormatSymbols = new DateFormatSymbols((Class<? extends android.icu.util.Calendar>) GregorianCalendar.class, context.getResources().getConfiguration().locale);
        String[] amPmStrings2 = dateFormatSymbols.getAmPmStrings();
        Method methodD = k9.c.D("com.samsung.sesl.icu.SemDateFormatSymbols", "getAmpmNarrowStrings", k9.c.w("android.icu.text.DateFormatSymbols"));
        Object objM0 = methodD != null ? k9.c.m0(null, methodD, dateFormatSymbols) : null;
        if (objM0 instanceof String[]) {
            amPmStrings = (String[]) objM0;
        } else {
            Log.e("SeslLocaleDataReflector", "amPm narrow strings failed. Use getAmPmStrings for ampm");
            amPmStrings = new java.text.DateFormatSymbols().getAmPmStrings();
        }
        String language = Locale.getDefault().getLanguage();
        if ("lo".equals(language) || "ar".equals(language) || "fa".equals(language) || "ur".equals(language)) {
            strArr[0] = amPmStrings2[0];
            strArr[1] = amPmStrings2[1];
        } else {
            strArr[0] = amPmStrings2[0].length() > 4 ? amPmStrings[0] : amPmStrings2[0];
            strArr[1] = amPmStrings2[1].length() > 4 ? amPmStrings[1] : amPmStrings2[1];
        }
        View viewFindViewById = this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_ampm);
        this.f2509o = this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_datetimepicker_padding_right);
        View viewFindViewById2 = this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_datetimepicker_padding_left);
        this.f2510p = viewFindViewById2;
        this.f2512r = this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_padding_left);
        this.f2511q = this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_padding_right);
        this.f2513s = (LinearLayout) this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_hour_minute_layout);
        View viewFindViewById3 = this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_ampm_picker_margin);
        this.f2508n = viewFindViewById3;
        SeslNumberPicker seslNumberPicker3 = (SeslNumberPicker) viewFindViewById;
        this.f2504j = seslNumberPicker3;
        seslNumberPicker3.f2485e.R();
        seslNumberPicker3.setMinValue(0);
        seslNumberPicker3.setMaxValue(1);
        seslNumberPicker3.setDisplayedValues(strArr);
        seslNumberPicker3.setOnValueChangedListener(new x1(this, i13));
        EditText editText3 = (EditText) seslNumberPicker3.findViewById(com.sec.android.app.launcher.R.id.numberpicker_input);
        editText3.setInputType(0);
        editText3.setCursorVisible(false);
        editText3.setFocusable(false);
        editText3.setFocusableInTouchMode(false);
        byte directionality = Character.getDirectionality(strArr[0].charAt(0));
        boolean z9 = directionality == 1 || directionality == 2;
        Locale locale = this.f2784c;
        byte directionality2 = Character.getDirectionality(locale.getDisplayName(locale).charAt(0));
        boolean z10 = directionality2 == 1 || directionality2 == 2;
        boolean zStartsWith = DateFormat.getBestDateTimePattern(this.f2784c, "hm").startsWith(LoggingConstants.VALUE_A);
        if ((zStartsWith && z10 == z9) || (!zStartsWith && z10 != z9)) {
            ViewGroup viewGroup = (ViewGroup) this.f2782a.findViewById(com.sec.android.app.launcher.R.id.sesl_timepicker_layout);
            viewGroup.removeView(seslNumberPicker3);
            viewGroup.removeView(viewFindViewById3);
            int iIndexOfChild = this.f2519z ? viewGroup.indexOfChild(viewFindViewById2) + 1 : 1;
            viewGroup.addView(viewFindViewById3, iIndexOfChild);
            viewGroup.addView(seslNumberPicker3, iIndexOfChild);
        }
        d();
        k();
        j();
        Calendar calendar = this.f2515u;
        if (calendar != null) {
            f(calendar.get(11));
            h(this.f2515u.get(12));
        }
        if (!this.f2514t) {
            seslNumberPicker2.setEnabled(false);
            TextView textView3 = this.f2507m;
            if (textView3 != null) {
                textView3.setEnabled(false);
            }
            this.f2502h.setEnabled(false);
            seslNumberPicker3.setEnabled(false);
            this.f2514t = false;
        }
        if (this.f2782a.getImportantForAccessibility() == 0) {
            this.f2782a.setImportantForAccessibility(1);
        }
        EditText editText4 = this.f2502h.getEditText();
        EditText[] editTextArr = this.D;
        editTextArr[0] = editText4;
        editTextArr[1] = seslNumberPicker2.getEditText();
        editTextArr[0].addTextChangedListener(new z1(this, 0));
        editTextArr[1].addTextChangedListener(new z1(this, 1));
        editTextArr[0].setOnKeyListener(new q0(i13, this));
        editTextArr[1].setOnKeyListener(new q0(i13, this));
        if (this.f2519z) {
            float dimensionPixelSize = (resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_spinning_date_picker_date_spinner_text_size) * 160.0f) / resources.getDisplayMetrics().densityDpi;
            i(dimensionPixelSize, 0);
            i(dimensionPixelSize, 1);
            i(dimensionPixelSize, 3);
            i(dimensionPixelSize, 2);
        }
    }

    public static void b(a2 a2Var) {
        InputMethodManager inputMethodManager = (InputMethodManager) a2Var.f2783b.getSystemService("input_method");
        if (inputMethodManager != null) {
            EditText editText = a2Var.f2505k;
            boolean zIsActive = inputMethodManager.isActive(editText);
            SeslTimePicker seslTimePicker = a2Var.f2782a;
            if (zIsActive) {
                inputMethodManager.hideSoftInputFromWindow(seslTimePicker.getWindowToken(), 0);
                if (editText != null) {
                    editText.clearFocus();
                    return;
                }
                return;
            }
            EditText editText2 = a2Var.f2506l;
            if (inputMethodManager.isActive(editText2)) {
                inputMethodManager.hideSoftInputFromWindow(seslTimePicker.getWindowToken(), 0);
                if (editText2 != null) {
                    editText2.clearFocus();
                }
            }
        }
    }

    @Override // androidx.picker.widget.u1
    public final void a(Locale locale) {
        if (!locale.equals(this.f2784c)) {
            this.f2784c = locale;
        }
        this.f2515u = Calendar.getInstance(locale);
    }

    public final int c() {
        int value = this.f2502h.getValue();
        if (this.f2498d) {
            return value;
        }
        return this.f2499e ? value % 12 : (value % 12) + 12;
    }

    public final void d() {
        String bestDateTimePattern = DateFormat.getBestDateTimePattern(this.f2784c, this.f2498d ? "Hm" : "hm");
        int length = bestDateTimePattern.length();
        this.f2516v = false;
        for (int i6 = 0; i6 < length; i6++) {
            char cCharAt = bestDateTimePattern.charAt(i6);
            if (cCharAt == 'H' || cCharAt == 'h' || cCharAt == 'K' || cCharAt == 'k') {
                this.w = cCharAt;
                int i10 = i6 + 1;
                if (i10 >= length || cCharAt != bestDateTimePattern.charAt(i10)) {
                    return;
                }
                this.f2516v = true;
                return;
            }
        }
    }

    public final void e(AccessibilityEvent accessibilityEvent) {
        int i6 = this.f2498d ? 129 : 65;
        this.f2515u.set(11, c());
        this.f2515u.set(12, this.f2503i.getValue());
        accessibilityEvent.getText().add(DateUtils.formatDateTime(this.f2783b, this.f2515u.getTimeInMillis(), i6));
    }

    public final void f(int i6) {
        if (i6 == c()) {
            return;
        }
        if (!this.f2498d) {
            if (i6 >= 12) {
                this.f2499e = false;
                if (i6 > 12) {
                    i6 -= 12;
                }
            } else {
                this.f2499e = true;
                if (i6 == 0) {
                    i6 = 12;
                }
            }
            j();
        }
        this.f2502h.setValue(i6);
    }

    public final void g(boolean z2) {
        if (this.f2517x == z2) {
            return;
        }
        this.f2517x = z2;
        InputMethodManager inputMethodManager = (InputMethodManager) this.f2783b.getSystemService("input_method");
        this.f2502h.setEditTextMode(z2);
        this.f2503i.setEditTextMode(z2);
        if (inputMethodManager != null) {
            boolean z3 = this.f2517x;
            SeslTimePicker seslTimePicker = this.f2782a;
            if (!z3) {
                inputMethodManager.hideSoftInputFromWindow(seslTimePicker.getWindowToken(), 0);
                return;
            }
            EditText editText = this.f2506l;
            if (!editText.hasFocus()) {
                editText = this.f2505k;
            }
            if (inputMethodManager.showSoftInput(editText, 0)) {
                return;
            }
            seslTimePicker.postDelayed(new m1(7, this), 20L);
        }
    }

    public final void h(int i6) {
        int i10 = this.C;
        SeslNumberPicker seslNumberPicker = this.f2503i;
        if (i10 != 1) {
            if (this.f2517x) {
                seslNumberPicker.setValue(i6);
                return;
            }
            if (i6 % i10 == 0) {
                seslNumberPicker.f2485e.b(true);
            } else {
                seslNumberPicker.f2485e.b(false);
            }
            seslNumberPicker.setValue(i6);
            return;
        }
        if (i6 != seslNumberPicker.getValue()) {
            seslNumberPicker.setValue(i6);
            return;
        }
        String language = Locale.getDefault().getLanguage();
        if ("lo".equals(language) || "ar".equals(language) || "fa".equals(language) || "ur".equals(language) || "my".equals(language)) {
            seslNumberPicker.setValue(i6);
        }
    }

    public final void i(float f10, int i6) {
        if (i6 == 0) {
            this.f2502h.setTextSize(f10);
            return;
        }
        SeslNumberPicker seslNumberPicker = this.f2503i;
        if (i6 == 1) {
            seslNumberPicker.setTextSize(f10);
            return;
        }
        if (i6 == 2) {
            this.f2504j.setTextSize(f10);
        } else if (i6 != 3) {
            seslNumberPicker.setTextSize(f10);
        } else {
            this.f2507m.setTextSize(1, f10);
        }
    }

    public final void j() {
        boolean z2 = this.f2498d;
        View view = this.f2509o;
        LinearLayout linearLayout = this.f2513s;
        TextView textView = this.f2507m;
        boolean z3 = this.f2519z;
        View view2 = this.f2508n;
        SeslNumberPicker seslNumberPicker = this.f2504j;
        View view3 = this.f2512r;
        View view4 = this.f2511q;
        if (z2) {
            view2.setVisibility(8);
            seslNumberPicker.setVisibility(8);
            if (z3) {
                view4.setVisibility(0);
                view.setVisibility(8);
                this.f2510p.setVisibility(8);
                return;
            } else {
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 560.0f);
                view3.setLayoutParams(layoutParams);
                view4.setLayoutParams(layoutParams);
                textView.setLayoutParams(layoutParams);
                linearLayout.setLayoutParams(new LinearLayout.LayoutParams(0, -1, 3080.0f));
                return;
            }
        }
        seslNumberPicker.setValue(!this.f2499e ? 1 : 0);
        seslNumberPicker.setVisibility(0);
        view2.setVisibility(0);
        if (z3) {
            view3.setVisibility(8);
            view4.setVisibility(8);
            view.setVisibility(0);
        } else {
            view3.setLayoutParams(new LinearLayout.LayoutParams(0, -1, 270.0f));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 180.0f);
            view4.setLayoutParams(layoutParams2);
            textView.setLayoutParams(layoutParams2);
            linearLayout.setLayoutParams(new LinearLayout.LayoutParams(0, -1, 2700.0f));
        }
    }

    public final void k() {
        boolean z2 = this.f2498d;
        SeslNumberPicker seslNumberPicker = this.f2502h;
        if (z2) {
            if (this.w == 'k') {
                seslNumberPicker.setMinValue(1);
                seslNumberPicker.setMaxValue(24);
            } else {
                seslNumberPicker.setMinValue(0);
                seslNumberPicker.setMaxValue(23);
            }
        } else if (this.w == 'K') {
            seslNumberPicker.setMinValue(0);
            seslNumberPicker.setMaxValue(11);
        } else {
            seslNumberPicker.setMinValue(1);
            seslNumberPicker.setMaxValue(12);
        }
        seslNumberPicker.setFormatter(this.f2516v ? SeslNumberPicker.getTwoDigitFormatter() : null);
    }
}
