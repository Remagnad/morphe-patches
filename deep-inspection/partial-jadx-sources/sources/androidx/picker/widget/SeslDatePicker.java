package androidx.picker.widget;

import android.R;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Parcelable;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.text.format.DateUtils;
import android.text.format.Time;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.view.accessibility.AccessibilityEvent;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.ViewAnimator;
import androidx.viewpager.widget.ViewPager;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import com.samsung.android.lib.episode.EternalContract;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Formatter;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class SeslDatePicker extends LinearLayout implements h1, View.OnClickListener, View.OnLongClickListener, i1 {

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public static final PathInterpolator f2423x0 = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
    public int A;
    public int B;
    public int C;
    public int D;
    public int E;
    public final int F;
    public int G;
    public int H;
    public int I;
    public int J;
    public final int K;
    public int L;
    public int M;
    public final int N;
    public int O;
    public int P;
    public int Q;
    public int R;
    public final String S;
    public final h0 T;
    public final ViewPager U;
    public final RelativeLayout V;
    public final TextView W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final LinearLayout f2424a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final j0 f2425b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final ViewAnimator f2426c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final SeslDatePickerSpinnerLayout f2427d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r1 f2428e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final LinearLayout f2429e0;
    public final RelativeLayout f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final LinearLayout f2430g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f2431h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public SimpleDateFormat f2432h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Locale f2433i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final ImageButton f2434i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2435j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final ImageButton f2436j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2437k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final View f2438k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f2439l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final View f2440l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f2441m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final View f2442m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f2443n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final ObjectAnimator f2444n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f2445o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final ObjectAnimator f2446o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f2447p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public boolean f2448p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Calendar f2449q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public boolean f2450q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Calendar f2451r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public FrameLayout f2452r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Calendar f2453s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public Window f2454s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Calendar f2455t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f2456t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Calendar f2457u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f2458u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Calendar f2459v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final y0.g f2460v0;
    public final Calendar w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final a0 f2461w0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f2462x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f2463y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f2464z;

    public SeslDatePicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.datePickerStyle, 0);
        this.f2437k = false;
        this.f2441m = true;
        this.f2445o = true;
        this.f2462x = -1;
        this.E = -1;
        this.F = 0;
        this.N = -1;
        this.Q = 0;
        this.R = 0;
        this.S = null;
        this.f2448p0 = false;
        this.f2450q0 = false;
        e0 e0Var = new e0(0, this);
        this.f2460v0 = new y0.g(this, Looper.getMainLooper(), 1);
        z zVar = new z(1, this);
        q0 q0Var = new q0(1, this);
        a0 a0Var = new a0(this, 1);
        this.f2461w0 = a0Var;
        this.f2431h = context;
        this.f2433i = Locale.getDefault();
        this.f2443n = g();
        this.f2439l = "fa".equals(this.f2433i.getLanguage());
        if (h()) {
            this.f2432h0 = new SimpleDateFormat("EEEEE", this.f2433i);
        } else {
            this.f2432h0 = new SimpleDateFormat("EEE", this.f2433i);
        }
        Calendar calendarF = f(this.f2457u, this.f2433i);
        this.f2457u = calendarF;
        Calendar calendarF2 = f(this.f2459v, this.f2433i);
        this.f2459v = calendarF2;
        this.w = f(calendarF2, this.f2433i);
        Calendar calendarF3 = f(this.f2449q, this.f2433i);
        this.f2449q = calendarF3;
        this.f2455t = f(calendarF3, this.f2433i);
        Resources resources = getResources();
        int[] iArr = s1.a.f21845a;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, R.attr.datePickerStyle, 0);
        calendarF.set(typedArrayObtainStyledAttributes.getInt(0, 1902), 0, 1);
        calendarF2.set(typedArrayObtainStyledAttributes.getInt(1, 2100), 11, 31);
        ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(com.sec.android.app.launcher.R.layout.sesl_date_picker, (ViewGroup) this, true);
        int i6 = typedArrayObtainStyledAttributes.getInt(2, 0);
        if (i6 != 0) {
            setFirstDayOfWeek(i6);
        }
        typedArrayObtainStyledAttributes.recycle();
        this.S = getMonthViewColorStringForSpecific();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr, R.attr.datePickerStyle, 0);
        try {
            j0 j0Var = new j0(this, context, typedArrayObtainStyledAttributes2);
            this.f2425b0 = j0Var;
            int color = typedArrayObtainStyledAttributes2.getColor(7, resources.getColor(com.sec.android.app.launcher.R.color.sesl_date_picker_header_text_color_light));
            int color2 = typedArrayObtainStyledAttributes2.getColor(3, resources.getColor(com.sec.android.app.launcher.R.color.sesl_date_picker_button_tint_color_light));
            typedArrayObtainStyledAttributes2.recycle();
            h0 h0Var = new h0(this);
            this.T = h0Var;
            ViewPager viewPager = (ViewPager) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar);
            this.U = viewPager;
            viewPager.setAdapter(h0Var);
            viewPager.setOnPageChangeListener(new g0(this));
            viewPager.f3576e0 = true;
            viewPager.f3581i0 = true;
            this.F = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_padding);
            this.V = (RelativeLayout) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header);
            LinearLayout linearLayout = (LinearLayout) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_text_spinner_layout);
            this.f2430g0 = linearLayout;
            View viewFindViewById = findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_spinner);
            this.f2442m0 = viewFindViewById;
            TextView textView = (TextView) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_text);
            this.W = textView;
            textView.setTextColor(color);
            this.f2451r = f(calendarF3, this.f2433i);
            this.f2453s = f(calendarF3, this.f2433i);
            this.f2426c0 = (ViewAnimator) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_view_animator);
            SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = (SeslDatePickerSpinnerLayout) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_spinner_view);
            this.f2427d0 = seslDatePickerSpinnerLayout;
            f0 f0Var = new f0(this);
            if (seslDatePickerSpinnerLayout.f2473o == null) {
                seslDatePickerSpinnerLayout.f2473o = this;
            }
            seslDatePickerSpinnerLayout.A = f0Var;
            this.f2462x = 0;
            linearLayout.setOnClickListener(a0Var);
            linearLayout.setOnFocusChangeListener(new e0(1, this));
            this.L = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_day_height);
            this.I = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_width);
            this.K = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_margin);
            this.M = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_width);
            LinearLayout linearLayout2 = (LinearLayout) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_day_of_the_week);
            this.f2424a0 = linearLayout2;
            linearLayout2.addView(j0Var);
            this.f2429e0 = (LinearLayout) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_layout);
            this.f0 = (RelativeLayout) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_layout);
            if (this.f2443n) {
                ImageButton imageButton = (ImageButton) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_next_button);
                this.f2434i0 = imageButton;
                ImageButton imageButton2 = (ImageButton) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_prev_button);
                this.f2436j0 = imageButton2;
                imageButton.setContentDescription(context.getString(com.sec.android.app.launcher.R.string.sesl_date_picker_decrement_month));
                imageButton2.setContentDescription(context.getString(com.sec.android.app.launcher.R.string.sesl_date_picker_increment_month));
            } else {
                this.f2434i0 = (ImageButton) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_prev_button);
                this.f2436j0 = (ImageButton) findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_next_button);
            }
            this.f2434i0.setOnClickListener(this);
            this.f2436j0.setOnClickListener(this);
            this.f2434i0.setOnLongClickListener(this);
            this.f2436j0.setOnLongClickListener(this);
            this.f2434i0.setOnTouchListener(zVar);
            this.f2436j0.setOnTouchListener(zVar);
            this.f2434i0.setOnKeyListener(q0Var);
            this.f2436j0.setOnKeyListener(q0Var);
            this.f2434i0.setOnFocusChangeListener(e0Var);
            this.f2436j0.setOnFocusChangeListener(e0Var);
            this.f2434i0.setColorFilter(color2);
            this.f2436j0.setColorFilter(color2);
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.selectableItemBackgroundBorderless, typedValue, true);
            this.N = typedValue.resourceId;
            this.G = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_header_height);
            this.H = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_height);
            this.J = this.I;
            linearLayout.setFocusable(true);
            this.f2434i0.setNextFocusRightId(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_text);
            this.f2436j0.setNextFocusLeftId(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_text);
            linearLayout.setNextFocusRightId(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_next_button);
            linearLayout.setNextFocusLeftId(com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_prev_button);
            this.f2438k0 = findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_between_header_and_weekend);
            this.f2463y = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_gap_between_header_and_weekend);
            this.f2440l0 = findViewById(com.sec.android.app.launcher.R.id.sesl_date_picker_between_weekend_and_calender);
            int dimensionPixelOffset = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_gap_between_weekend_and_calender);
            this.f2464z = dimensionPixelOffset;
            this.A = this.G + this.f2463y + this.L + dimensionPixelOffset + this.H;
            n(true);
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(viewFindViewById, "rotation", -180.0f, 0.0f);
            this.f2444n0 = objectAnimatorOfFloat;
            objectAnimatorOfFloat.setDuration(350L);
            PathInterpolator pathInterpolator = f2423x0;
            objectAnimatorOfFloat.setInterpolator(pathInterpolator);
            ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(viewFindViewById, "rotation", 0.0f, -180.0f);
            this.f2446o0 = objectAnimatorOfFloat2;
            objectAnimatorOfFloat2.setDuration(350L);
            objectAnimatorOfFloat2.setInterpolator(pathInterpolator);
            TypedValue typedValue2 = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.windowIsFloating, typedValue2, true);
            int i10 = typedValue2.data == 0 ? 0 : 1;
            Activity activityM = m(context);
            if (activityM != null && i10 == 0) {
                this.f2452r0 = (FrameLayout) activityM.getWindow().getDecorView().findViewById(R.id.content);
            } else if (activityM == null) {
                Log.e("SeslDatePicker", "Cannot get window of this context. context:" + context);
            }
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes2.recycle();
            throw th2;
        }
    }

    public static void a(SeslDatePicker seslDatePicker, float f10, boolean z2) {
        ImageButton imageButton = seslDatePicker.f2436j0;
        imageButton.setAlpha(f10);
        if (z2) {
            imageButton.setBackgroundResource(seslDatePicker.N);
            imageButton.setEnabled(true);
            imageButton.setFocusable(true);
        } else {
            imageButton.setBackground(null);
            imageButton.setEnabled(false);
            imageButton.setFocusable(false);
        }
    }

    public static String b(SeslDatePicker seslDatePicker, Calendar calendar) {
        if (seslDatePicker.f2439l) {
            return new SimpleDateFormat("LLLL y", seslDatePicker.f2433i).format(calendar.getTime());
        }
        StringBuilder sb2 = new StringBuilder(50);
        Formatter formatter = new Formatter(sb2, seslDatePicker.f2433i);
        sb2.setLength(0);
        long timeInMillis = calendar.getTimeInMillis();
        return DateUtils.formatDateRange(seslDatePicker.getContext(), formatter, timeInMillis, timeInMillis, 36, Time.getCurrentTimezone()).toString();
    }

    public static void d(SeslDatePicker seslDatePicker, float f10, boolean z2) {
        ImageButton imageButton = seslDatePicker.f2434i0;
        imageButton.setAlpha(f10);
        if (z2) {
            imageButton.setBackgroundResource(seslDatePicker.N);
            imageButton.setEnabled(true);
            imageButton.setFocusable(true);
        } else {
            imageButton.setBackground(null);
            imageButton.setEnabled(false);
            imageButton.setFocusable(false);
        }
    }

    public static void e(Calendar calendar, int i6, int i10, int i11) {
        calendar.clear();
        calendar.set(1, i6);
        calendar.set(2, i10);
        calendar.set(5, i11);
    }

    public static Calendar f(Calendar calendar, Locale locale) {
        if (calendar == null) {
            return Calendar.getInstance(locale);
        }
        long timeInMillis = calendar.getTimeInMillis();
        Calendar calendar2 = Calendar.getInstance(locale);
        calendar2.setTimeInMillis(timeInMillis);
        return calendar2;
    }

    private static String getCalendarPackageName() {
        Object objM0 = k9.c.m0(null, k9.c.D("com.samsung.sesl.feature.SemFloatingFeature", "hidden_getString", String.class, String.class), "SEC_FLOATING_FEATURE_CALENDAR_CONFIG_PACKAGE_NAME", "com.android.calendar");
        String str = objM0 instanceof String ? (String) objM0 : "com.android.calendar";
        if ("com.android.calendar".equals(str)) {
            return str;
        }
        throw null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getDayOffset() {
        j1 j1Var = (j1) this.T.f2614c.get(this.O);
        this.D = j1Var == null ? 1 : j1Var.H - (j1Var.K - 1);
        int i6 = (((this.f2449q.get(5) % 7) + this.D) - 1) % 7;
        if (i6 == 0) {
            return 7;
        }
        return i6;
    }

    private String getFormattedCurrentDate() {
        return DateUtils.formatDateTime(this.f2431h, this.f2449q.getTimeInMillis(), 20);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0048  */
    private String getMonthViewColorStringForSpecific() {
        String str;
        String simOperator;
        try {
            if ("wifi-only".equalsIgnoreCase(zn.a.B("ro.carrier"))) {
                String strB = zn.a.B("persist.sys.selected_country_iso");
                if (TextUtils.isEmpty(strB)) {
                    strB = zn.a.B("ro.csc.countryiso_code");
                }
                if ("AE".equals(strB)) {
                    return "XXXXXBR";
                }
            } else {
                Method methodD = k9.c.D("android.os.SemSystemProperties", "getSalesCode", new Class[0]);
                if (methodD != null) {
                    Object objM0 = k9.c.m0(null, methodD, new Object[0]);
                    if (objM0 instanceof String) {
                        str = (String) objM0;
                    } else {
                        str = null;
                    }
                } else {
                    str = null;
                }
                if ("XSG".equals(str) && (simOperator = ((TelephonyManager) this.f2431h.getSystemService(EternalContract.DEVICE_TYPE_PHONE)).getSimOperator()) != null && simOperator.length() > 3 && Integer.parseInt(simOperator.substring(0, 3)) == 424) {
                    return "XXXXXBR";
                }
            }
            return null;
        } catch (NoClassDefFoundError e3) {
            Log.e("SeslDatePicker", "msg : " + e3.getMessage());
            return null;
        }
    }

    public static Activity m(Context context) {
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (context instanceof ContextWrapper) {
            return m(((ContextWrapper) context).getBaseContext());
        }
        return null;
    }

    private void setCalendarHeaderPadding(boolean z2) {
        LinearLayout linearLayout = this.f2430g0;
        if (!z2) {
            linearLayout.setPadding(0, getPaddingTop(), 0, getPaddingBottom());
        } else {
            Context context = this.f2431h;
            linearLayout.setPadding(context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_header_layout_padding_left), getPaddingTop(), context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_header_layout_padding_right), getPaddingBottom());
        }
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.getText().add(getFormattedCurrentDate());
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchRestoreInstanceState(SparseArray sparseArray) {
        dispatchThawSelfOnly(sparseArray);
    }

    public final boolean g() {
        if ("ur".equals(this.f2433i.getLanguage())) {
            return false;
        }
        Locale locale = this.f2433i;
        byte directionality = Character.getDirectionality(locale.getDisplayName(locale).charAt(0));
        return directionality == 1 || directionality == 2;
    }

    public int getCurrentViewType() {
        return this.f2462x;
    }

    public int getDateMode() {
        return this.Q;
    }

    public int getDayOfMonth() {
        return this.f2449q.get(5);
    }

    public Calendar getEndDate() {
        return this.f2453s;
    }

    public int getFirstDayOfWeek() {
        int i6 = this.R;
        return i6 != 0 ? i6 : this.f2449q.getFirstDayOfWeek();
    }

    public int[] getLunarEndDate() {
        return new int[]{0, 0, 0, 0};
    }

    public int[] getLunarStartDate() {
        return new int[]{0, 0, 0, 0};
    }

    public long getMaxDate() {
        return this.f2459v.getTimeInMillis();
    }

    public int getMaxDay() {
        return this.f2459v.get(5);
    }

    public int getMaxMonth() {
        return this.f2459v.get(2);
    }

    public int getMaxYear() {
        return this.f2459v.get(1);
    }

    public long getMinDate() {
        return this.f2457u.getTimeInMillis();
    }

    public int getMinDay() {
        return this.f2457u.get(5);
    }

    public int getMinMonth() {
        return this.f2457u.get(2);
    }

    public int getMinYear() {
        return this.f2457u.get(1);
    }

    public int getMonth() {
        return this.f2449q.get(2);
    }

    public Calendar getStartDate() {
        return this.f2451r;
    }

    public int getYear() {
        return this.f2449q.get(1);
    }

    public final boolean h() {
        return this.f2433i.getLanguage().equals(Locale.SIMPLIFIED_CHINESE.getLanguage()) && this.f2433i.getCountry().equals(Locale.SIMPLIFIED_CHINESE.getCountry());
    }

    public final boolean i() {
        return Settings.Global.getFloat(this.f2431h.getContentResolver(), "animator_duration_scale", 1.0f) == 0.0f;
    }

    @Override // android.view.View
    public final boolean isEnabled() {
        return this.f2445o;
    }

    public final void j(boolean z2) {
        View view = this.f2442m0;
        LinearLayout linearLayout = this.f2430g0;
        if (z2) {
            linearLayout.setOnClickListener(null);
            linearLayout.setClickable(false);
            setCalendarHeaderPadding(false);
            view.setVisibility(8);
            return;
        }
        if (linearLayout.hasOnClickListeners()) {
            return;
        }
        linearLayout.setOnClickListener(this.f2461w0);
        linearLayout.setClickable(true);
        setCalendarHeaderPadding(true);
        view.setVisibility(0);
    }

    public final void k(j1 j1Var, int i6, int i10, int i11) {
        if (!this.f2435j) {
            this.D = j1Var.H - (j1Var.K - 1);
        }
        Calendar calendar = this.f2449q;
        int i12 = calendar.get(1);
        int i13 = calendar.get(2);
        calendar.set(1, i6);
        calendar.set(2, i10);
        calendar.set(5, i11);
        y0.g gVar = this.f2460v0;
        Message messageObtainMessage = gVar.obtainMessage();
        messageObtainMessage.what = 1000;
        gVar.sendMessage(messageObtainMessage);
        int i14 = this.Q;
        Calendar calendar2 = this.f2453s;
        Calendar calendar3 = this.f2451r;
        if (i14 == 1) {
            if (calendar3.compareTo(calendar2) == 0 || calendar.compareTo(calendar2) >= 0) {
                e(calendar2, i6, i10, i11);
            }
            e(calendar3, i6, i10, i11);
        } else if (i14 == 2) {
            if (calendar.compareTo(calendar3) < 0) {
                e(calendar3, i6, i10, i11);
            }
            e(calendar2, i6, i10, i11);
        } else if (i14 != 3) {
            e(calendar3, i6, i10, i11);
            e(calendar2, i6, i10, i11);
        } else {
            this.f2447p = true;
            int i15 = (((i11 % 7) + this.D) - 1) % 7;
            if (i15 == 0) {
                i15 = 7;
            }
            e(calendar3, i6, i10, (i11 - i15) + 1);
            e(calendar2, i6, i10, (7 - i15) + i11);
        }
        if (this.Q != 0) {
            calendar3.after(calendar2);
        }
        boolean z2 = this.O != ((i6 - getMinYear()) * 12) + (i10 - getMinMonth());
        if (i6 != i12 || i10 != i13 || i11 != this.E || z2) {
            this.E = i11;
            this.T.c();
        }
        j1Var.k(i11, i10, i6, getFirstDayOfWeek(), (getMinMonth() == i10 && getMinYear() == i6) ? getMinDay() : 1, (getMaxMonth() == i10 && getMaxYear() == i6) ? getMaxDay() : 31, this.f2457u, this.f2459v, calendar3.get(1), calendar3.get(2), calendar3.get(5), 0, calendar2.get(1), calendar2.get(2), calendar2.get(5), 0, this.Q);
        j1Var.invalidate();
        this.f2435j = false;
    }

    public final void l() {
        r1 r1Var = this.f2428e;
        if (r1Var != null) {
            removeCallbacks(r1Var);
            new Handler().postDelayed(new m1(2, this), 200L);
        }
    }

    public final void n(boolean z2) {
        Calendar calendar = this.f2449q;
        int i6 = calendar.get(2);
        int minMonth = (i6 - getMinMonth()) + ((calendar.get(1) - getMinYear()) * 12);
        this.O = minMonth;
        boolean zI = i();
        ViewPager viewPager = this.U;
        if (zI) {
            viewPager.v(minMonth, false);
        } else {
            viewPager.v(minMonth, z2);
        }
        y0.g gVar = this.f2460v0;
        Message messageObtainMessage = gVar.obtainMessage();
        messageObtainMessage.what = 1000;
        messageObtainMessage.obj = Boolean.TRUE;
        gVar.sendMessage(messageObtainMessage);
        Message messageObtainMessage2 = gVar.obtainMessage();
        messageObtainMessage2.what = PluginSubScreen.BIOMETRIC_TYPE_FACE;
        gVar.sendMessage(messageObtainMessage2);
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int id2 = view.getId();
        ViewPager viewPager = this.U;
        if (id2 == com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_prev_button) {
            if (this.f2443n) {
                if (this.O == this.P - 1) {
                    return;
                }
                if (i()) {
                    viewPager.v(this.O + 1, false);
                    return;
                } else {
                    viewPager.setCurrentItem(this.O + 1);
                    return;
                }
            }
            if (this.O == 0) {
                return;
            }
            if (i()) {
                viewPager.v(this.O - 1, false);
                return;
            } else {
                viewPager.setCurrentItem(this.O - 1);
                return;
            }
        }
        if (id2 == com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_next_button) {
            if (this.f2443n) {
                if (this.O == 0) {
                    return;
                }
                if (i()) {
                    viewPager.v(this.O - 1, false);
                    return;
                } else {
                    viewPager.setCurrentItem(this.O - 1);
                    return;
                }
            }
            if (this.O == this.P - 1) {
                return;
            }
            if (i()) {
                viewPager.v(this.O + 1, false);
            } else {
                viewPager.setCurrentItem(this.O + 1);
            }
        }
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f2443n = g();
        this.f2439l = "fa".equals(this.f2433i.getLanguage());
        Locale locale = configuration.getLocales().get(0);
        if (!this.f2433i.equals(locale)) {
            this.f2433i = locale;
            if (h()) {
                this.f2432h0 = new SimpleDateFormat("EEEEE", locale);
            } else {
                this.f2432h0 = new SimpleDateFormat("EEE", locale);
            }
        }
        Resources resources = this.f2431h.getResources();
        this.f2429e0.setGravity(1);
        this.f2441m = true;
        this.G = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_header_height);
        this.H = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_height);
        this.L = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_day_height);
        this.f2463y = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_gap_between_header_and_weekend);
        int dimensionPixelOffset = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_gap_between_weekend_and_calender);
        this.f2464z = dimensionPixelOffset;
        this.A = this.G + this.f2463y + this.L + dimensionPixelOffset + this.H;
        if (this.f2443n) {
            this.f2437k = true;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        l();
        super.onDetachedFromWindow();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        Window window;
        super.onLayout(z2, i6, i10, i11, i12);
        if (getLayoutParams().height == -2 || getMeasuredHeight() <= this.A) {
            if (this.f2452r0 == null && (window = this.f2454s0) != null) {
                this.f2452r0 = (FrameLayout) window.findViewById(com.sec.android.app.launcher.R.id.customPanel);
            }
            int measuredHeight = this.f2458u0;
            FrameLayout frameLayout = this.f2452r0;
            if (frameLayout != null) {
                measuredHeight = frameLayout.getMeasuredHeight();
                if (this.f2454s0 != null) {
                    measuredHeight -= this.f2456t0;
                }
            }
            if (this.f2462x != 0 && this.f2427d0.f2465e) {
                return;
            }
            Activity activityM = m(this.f2431h);
            if (activityM == null || !activityM.isInMultiWindowMode()) {
                j(false);
            } else if (measuredHeight >= this.A) {
                j(false);
            } else {
                setCurrentViewType(1);
                j(true);
            }
        }
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        int id2 = view.getId();
        if (id2 == com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_prev_button && this.O != 0) {
            long longPressTimeout = ViewConfiguration.getLongPressTimeout();
            Runnable runnable = this.f2428e;
            if (runnable == null) {
                this.f2428e = new r1(this);
            } else {
                removeCallbacks(runnable);
            }
            r1 r1Var = this.f2428e;
            switch (r1Var.f2711e) {
                case 0:
                    r1Var.f2712h = false;
                    break;
                default:
                    r1Var.f2712h = false;
                    break;
            }
            postDelayed(r1Var, longPressTimeout);
        } else if (id2 == com.sec.android.app.launcher.R.id.sesl_date_picker_calendar_header_next_button && this.O != this.P - 1) {
            long longPressTimeout2 = ViewConfiguration.getLongPressTimeout();
            Runnable runnable2 = this.f2428e;
            if (runnable2 == null) {
                this.f2428e = new r1(this);
            } else {
                removeCallbacks(runnable2);
            }
            r1 r1Var2 = this.f2428e;
            switch (r1Var2.f2711e) {
                case 0:
                    r1Var2.f2712h = true;
                    break;
                default:
                    r1Var2.f2712h = true;
                    break;
            }
            postDelayed(r1Var2, longPressTimeout2);
        }
        return false;
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int size;
        this.f2458u0 = View.MeasureSpec.getSize(i10);
        int i11 = this.I;
        if (i11 != -1) {
            int mode = View.MeasureSpec.getMode(i6);
            if (mode == Integer.MIN_VALUE) {
                int i12 = getResources().getConfiguration().smallestScreenWidthDp;
                size = i12 >= 600 ? getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_date_picker_dialog_min_width) : (int) (TypedValue.applyDimension(1, i12, getResources().getDisplayMetrics()) + 0.5f);
            } else {
                size = View.MeasureSpec.getSize(i6);
            }
            int i13 = this.K;
            if (mode == Integer.MIN_VALUE) {
                int i14 = size - (i13 * 2);
                this.I = i14;
                this.M = i14;
                i6 = View.MeasureSpec.makeMeasureSpec(size, 1073741824);
            } else if (mode == 0) {
                i6 = View.MeasureSpec.makeMeasureSpec(i11, 1073741824);
            } else {
                if (mode != 1073741824) {
                    throw new IllegalArgumentException(android.support.v4.media.e.l("Unknown measure mode: ", mode));
                }
                int i15 = size - (i13 * 2);
                this.I = i15;
                this.M = i15;
            }
        }
        if (!this.f2441m && this.J == this.I) {
            super.onMeasure(i6, i10);
            return;
        }
        this.f2441m = false;
        this.J = this.I;
        this.f0.setLayoutParams(new LinearLayout.LayoutParams(-1, this.G));
        this.f2424a0.setLayoutParams(new LinearLayout.LayoutParams(this.M, this.L));
        this.f2425b0.setLayoutParams(new LinearLayout.LayoutParams(this.M, this.L));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.I, this.H);
        ViewPager viewPager = this.U;
        viewPager.setLayoutParams(layoutParams);
        if (this.f2443n && this.f2437k) {
            viewPager.f0 = true;
        }
        this.f2438k0.setLayoutParams(new LinearLayout.LayoutParams(-1, this.f2463y));
        this.f2440l0.setLayoutParams(new LinearLayout.LayoutParams(-1, this.f2464z));
        super.onMeasure(i6, i10);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        super.onRestoreInstanceState(((View.BaseSavedState) parcelable).getSuperState());
        m0 m0Var = (m0) parcelable;
        this.f2449q.set(m0Var.f2668e, m0Var.f2669h, m0Var.f2670i);
        this.f2457u.setTimeInMillis(m0Var.f2671j);
        this.f2459v.setTimeInMillis(m0Var.f2672k);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        Calendar calendar = this.f2449q;
        return new m0(parcelableOnSaveInstanceState, calendar.get(1), calendar.get(2), calendar.get(5), this.f2457u.getTimeInMillis(), this.f2459v.getTimeInMillis());
    }

    @Override // android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
    }

    @Override // android.view.View, android.view.ViewParent
    public final void requestLayout() {
        super.requestLayout();
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2427d0;
        if (seslDatePickerSpinnerLayout == null || seslDatePickerSpinnerLayout.getVisibility() != 0) {
            return;
        }
        seslDatePickerSpinnerLayout.requestLayout();
    }

    public void setCurrentViewType(int i6) {
        int i10;
        int i11;
        int i12;
        ViewAnimator viewAnimator = this.f2426c0;
        y0.g gVar = this.f2460v0;
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2427d0;
        if (i6 != 0) {
            if (i6 != 1) {
                return;
            }
            if (this.f2462x != i6) {
                this.f2442m0.setRotation(-180.0f);
                int i13 = this.Q;
                if (i13 == 1) {
                    Calendar calendar = this.f2451r;
                    i10 = calendar.get(1);
                    i11 = calendar.get(2);
                    i12 = calendar.get(5);
                } else if (i13 != 2) {
                    Calendar calendar2 = this.f2449q;
                    i10 = calendar2.get(1);
                    i11 = calendar2.get(2);
                    i12 = calendar2.get(5);
                } else {
                    Calendar calendar3 = this.f2453s;
                    i10 = calendar3.get(1);
                    i11 = calendar3.get(2);
                    i12 = calendar3.get(5);
                }
                seslDatePickerSpinnerLayout.h(i10, i11, i12);
                viewAnimator.setDisplayedChild(1);
                seslDatePickerSpinnerLayout.setEnabled(true);
                this.f2462x = i6;
                Message messageObtainMessage = gVar.obtainMessage();
                messageObtainMessage.what = 1000;
                gVar.sendMessage(messageObtainMessage);
            }
        } else if (this.f2462x != i6) {
            seslDatePickerSpinnerLayout.i();
            seslDatePickerSpinnerLayout.d(false);
            viewAnimator.setDisplayedChild(0);
            seslDatePickerSpinnerLayout.setVisibility(4);
            seslDatePickerSpinnerLayout.setEnabled(false);
            this.f2462x = i6;
            Message messageObtainMessage2 = gVar.obtainMessage();
            messageObtainMessage2.what = 1000;
            gVar.sendMessage(messageObtainMessage2);
            this.T.c();
        }
        Message messageObtainMessage3 = gVar.obtainMessage();
        messageObtainMessage3.what = PluginSubScreen.BIOMETRIC_TYPE_FACE;
        gVar.sendMessage(messageObtainMessage3);
    }

    public void setDateMode(int i6) {
        this.Q = i6;
        this.f2447p = false;
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2427d0;
        Calendar calendar = this.f2453s;
        Calendar calendar2 = this.f2451r;
        if (i6 == 1) {
            seslDatePickerSpinnerLayout.h(calendar2.get(1), calendar2.get(2), calendar2.get(5));
        } else if (i6 == 2) {
            seslDatePickerSpinnerLayout.h(calendar.get(1), calendar.get(2), calendar.get(5));
        }
        if (this.f2462x == 1) {
            seslDatePickerSpinnerLayout.setVisibility(0);
            seslDatePickerSpinnerLayout.setEnabled(true);
        }
        h0 h0Var = this.T;
        j1 j1Var = (j1) h0Var.f2614c.get(this.O);
        if (j1Var != null) {
            Calendar calendar3 = this.f2449q;
            int i10 = calendar3.get(1);
            int i11 = calendar3.get(2);
            int i12 = calendar3.get(5);
            int minDay = (getMinMonth() == i11 && getMinYear() == i10) ? getMinDay() : 1;
            int maxDay = (getMaxMonth() == i11 && getMaxYear() == i10) ? getMaxDay() : 31;
            j1Var.k(i12, i11, i10, getFirstDayOfWeek(), minDay, maxDay, this.f2457u, this.f2459v, calendar2.get(1), calendar2.get(2), calendar2.get(5), 0, calendar.get(1), calendar.get(2), calendar.get(5), 0, this.Q);
            j1Var.invalidate();
        }
        h0Var.c();
    }

    public void setDateValidator(i0 i0Var) {
    }

    public void setDialogPaddingVertical(int i6) {
        this.f2456t0 = i6;
    }

    public void setDialogWindow(Window window) {
        if (window != null) {
            this.f2454s0 = window;
        }
    }

    public void setEditTextMode(boolean z2) {
        if (this.f2462x == 0) {
            return;
        }
        this.f2427d0.d(z2);
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        if (isEnabled() == z2) {
            return;
        }
        super.setEnabled(z2);
        this.f2445o = z2;
    }

    public void setFirstDayOfWeek(int i6) {
        if (i6 < 1 || i6 > 7) {
            throw new IllegalArgumentException("firstDayOfWeek must be between 1 and 7");
        }
        this.R = i6;
    }

    public void setMaxDate(long j10) {
        Calendar calendar = this.w;
        calendar.setTimeInMillis(j10);
        int i6 = calendar.get(1);
        Calendar calendar2 = this.f2459v;
        if (i6 == calendar2.get(1) && calendar.get(6) == calendar2.get(6)) {
            return;
        }
        Calendar calendar3 = this.f2449q;
        if (calendar3.after(calendar)) {
            calendar3.setTimeInMillis(j10);
        }
        calendar2.setTimeInMillis(j10);
        long timeInMillis = calendar2.getTimeInMillis();
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2427d0;
        seslDatePickerSpinnerLayout.f2469k.setTimeInMillis(timeInMillis);
        if (seslDatePickerSpinnerLayout.f2470l.after(seslDatePickerSpinnerLayout.f2469k)) {
            seslDatePickerSpinnerLayout.f2470l.setTimeInMillis(seslDatePickerSpinnerLayout.f2469k.getTimeInMillis());
        }
        seslDatePickerSpinnerLayout.j(true, true, true, true);
        this.T.c();
        n(false);
    }

    public void setMinDate(long j10) {
        Calendar calendar = this.w;
        calendar.setTimeInMillis(j10);
        int i6 = calendar.get(1);
        Calendar calendar2 = this.f2457u;
        if (i6 == calendar2.get(1) && calendar.get(6) == calendar2.get(6)) {
            return;
        }
        Calendar calendar3 = this.f2449q;
        if (calendar3.before(calendar)) {
            calendar3.setTimeInMillis(j10);
        }
        calendar2.setTimeInMillis(j10);
        long timeInMillis = calendar2.getTimeInMillis();
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2427d0;
        seslDatePickerSpinnerLayout.f2468j.setTimeInMillis(timeInMillis);
        if (seslDatePickerSpinnerLayout.f2470l.before(seslDatePickerSpinnerLayout.f2468j)) {
            seslDatePickerSpinnerLayout.f2470l.setTimeInMillis(seslDatePickerSpinnerLayout.f2468j.getTimeInMillis());
        }
        seslDatePickerSpinnerLayout.j(true, true, true, true);
        this.T.c();
        n(false);
    }

    public void setOnEditTextModeChangedListener(k0 k0Var) {
        SeslDatePickerSpinnerLayout seslDatePickerSpinnerLayout = this.f2427d0;
        if (seslDatePickerSpinnerLayout.f2473o == null) {
            seslDatePickerSpinnerLayout.f2473o = this;
        }
    }

    public void setOnViewTypeChangedListener(l0 l0Var) {
    }

    public void setSeparateLunarButton(boolean z2) {
        if (this.f2450q0 == z2) {
            return;
        }
        if (z2) {
            Resources resources = this.f2431h.getResources();
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.V.getLayoutParams();
            layoutParams.removeRule(16);
            layoutParams.leftMargin = 0;
            ((RelativeLayout.LayoutParams) this.f2434i0.getLayoutParams()).leftMargin = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_margin);
            ((RelativeLayout.LayoutParams) this.f2436j0.getLayoutParams()).rightMargin = resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_date_picker_calendar_view_margin);
        } else {
            this.f2429e0.removeView(null);
            this.A -= this.G;
        }
        this.f2450q0 = z2;
    }

    public void setValidationCallback(n0 n0Var) {
    }
}
