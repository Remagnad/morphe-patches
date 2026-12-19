package androidx.picker.widget;

import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.icu.text.SimpleDateFormat;
import android.media.AudioManager;
import android.os.Build;
import android.provider.Settings;
import android.text.format.DateUtils;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeProvider;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.PathInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.OverScroller;
import android.widget.Scroller;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import java.io.File;
import java.lang.reflect.Field;
import java.text.DateFormatSymbols;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class t1 extends k1 {
    public float A;
    public final float A0;
    public r1 B;
    public final ValueAnimator B0;
    public float C;
    public final ValueAnimator C0;
    public long D;
    public final ValueAnimator D0;
    public float E;
    public final ValueAnimator E0;
    public VelocityTracker F;
    public final androidx.dynamicanimation.animation.q F0;
    public final int G;
    public boolean G0;
    public final int H;
    public final AccessibilityManager H0;
    public final int I;
    public final o1 I0;
    public final int J;
    public final o1 J0;
    public int K;
    public final p1 K0;
    public boolean L;
    public final a1 L0;
    public boolean M;
    public int N;
    public int O;
    public int P;
    public int Q;
    public boolean R;
    public boolean S;
    public int T;
    public boolean U;
    public boolean V;
    public boolean W;
    public int X;
    public q1 Y;
    public final s1 Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final AudioManager f2720a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final c1 f2721b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f2722c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final int f2723c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final EditText f2724d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final int f2725d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2726e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f2727e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f2728f;
    public boolean f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f2729g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f2730g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f2731h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final Scroller f2732h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f2733i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final Scroller f2734i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f2735j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f2736j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Calendar f2737k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final int f2738k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Calendar f2739l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f2740l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Calendar f2741m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f2742m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public l1 f2743n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public Typeface f2744n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f2745o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public Typeface f2746o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HashMap f2747p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public Typeface f2748p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Calendar[] f2749q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final Typeface f2750q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Paint f2751r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final float f2752r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ColorDrawable f2753s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f2754s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f2755t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f2756t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f2757u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public boolean f2758u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f2759v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final PathInterpolator f2760v0;
    public Scroller w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final PathInterpolator f2761w0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final OverScroller f2762x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final float f2763x0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final Scroller f2764y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final float f2765y0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f2766z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public float f2767z0;

    /* JADX WARN: Code duplicated, block: B:67:0x0372  */
    public t1(SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner, Context context, AttributeSet attributeSet) {
        int iA;
        int iIntValue;
        Typeface typefaceCreateFromFile;
        int i6;
        super(seslSpinningDatePickerSpinner, context);
        this.f2745o = 300L;
        this.f2747p = new HashMap();
        this.f2749q = new Calendar[5];
        this.f2757u = Integer.MIN_VALUE;
        int i10 = 0;
        this.K = 0;
        int i11 = 1;
        this.Q = 1;
        this.f2727e0 = false;
        this.f0 = false;
        this.f2730g0 = false;
        this.f2740l0 = false;
        this.f2758u0 = false;
        this.f2760v0 = new PathInterpolator(0.5f, 0.0f, 0.4f, 1.0f);
        this.f2761w0 = new PathInterpolator(0.17f, 0.17f, 0.83f, 0.83f);
        this.f2763x0 = 0.4f;
        this.f2765y0 = 0.1f;
        this.f2767z0 = 0.1f;
        this.A0 = 1.0f;
        this.I0 = new o1(this, i10);
        this.J0 = new o1(this, i11);
        this.K0 = new p1(i10, this);
        this.L0 = new a1(i11, this);
        Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_number_picker_spinner_height);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.sesl_number_picker_spinner_width);
        this.f2752r0 = resources.getDimensionPixelSize(R.dimen.sesl_number_picker_spinner_edit_text_height) / dimensionPixelSize;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, s1.a.f21846b, 0, 0);
        int dimensionPixelSize3 = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, -1);
        this.f2726e = dimensionPixelSize3;
        int dimensionPixelSize4 = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, dimensionPixelSize);
        this.f2728f = dimensionPixelSize4;
        int dimensionPixelSize5 = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, dimensionPixelSize2);
        this.f2729g = dimensionPixelSize5;
        this.f2731h = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, -1);
        typedArrayObtainStyledAttributes.recycle();
        this.f2741m = m(this.f2741m, Locale.getDefault());
        Calendar calendarM = m(this.f2737k, Locale.getDefault());
        this.f2737k = calendarM;
        Calendar calendarM2 = m(this.f2739l, Locale.getDefault());
        this.f2739l = calendarM2;
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, s1.a.f21845a, 0, 0);
        try {
            calendarM.set(typedArrayObtainStyledAttributes2.getInt(0, 1902), 0, 1);
            calendarM2.set(typedArrayObtainStyledAttributes2.getInt(1, 2100), 11, 31);
            typedArrayObtainStyledAttributes2.recycle();
            if (dimensionPixelSize3 != -1 && dimensionPixelSize4 != -1 && dimensionPixelSize3 > dimensionPixelSize4) {
                throw new IllegalArgumentException("minHeight > maxHeight");
            }
            if (dimensionPixelSize5 != -1 && (i6 = this.f2731h) != -1 && dimensionPixelSize5 > i6) {
                throw new IllegalArgumentException("minWidth > maxWidth");
            }
            this.J = (int) TypedValue.applyDimension(1, 2.0f, resources.getDisplayMetrics());
            this.f2733i = this.f2731h == -1;
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.colorPrimaryDark, typedValue, true);
            int i12 = typedValue.resourceId;
            if (i12 != 0) {
                ThreadLocal threadLocal = q0.p.f20480a;
                iA = q0.j.a(resources, i12, null);
            } else {
                iA = typedValue.data;
            }
            this.f2753s = new ColorDrawable((iA & 16777215) | 855638016);
            if (!k9.a.a0(context)) {
                this.f2765y0 = 0.2f;
                this.f2767z0 = 0.2f;
            }
            this.Z = new s1(i10, this);
            seslSpinningDatePickerSpinner.setWillNotDraw(false);
            ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.sesl_spinning_date_picker_spinner, (ViewGroup) seslSpinningDatePickerSpinner, true);
            EditText editText = (EditText) seslSpinningDatePickerSpinner.findViewById(R.id.datepicker_input);
            this.f2724d = editText;
            editText.setIncludeFontPadding(false);
            Typeface typefaceDefaultFromStyle = Typeface.defaultFromStyle(1);
            this.f2750q0 = typefaceDefaultFromStyle;
            Typeface typefaceCreate = Typeface.create("sec-roboto-condensed-light", 1);
            if (Build.VERSION.SDK_INT >= 34) {
                this.f2744n0 = Typeface.create(Typeface.create("sec", 0), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, false);
            } else {
                this.f2744n0 = Typeface.create("sec-roboto-light", 1);
            }
            if (typefaceDefaultFromStyle.equals(this.f2744n0)) {
                if (typefaceCreate.equals(this.f2744n0)) {
                    this.f2744n0 = Typeface.create("sans-serif-thin", 1);
                } else {
                    this.f2744n0 = typefaceCreate;
                }
            }
            this.f2746o0 = Typeface.create(this.f2744n0, 0);
            if (tm.a.T(resources.getConfiguration())) {
                this.f2765y0 = 0.2f;
                this.f2767z0 = 0.2f;
            } else {
                String string = Settings.System.getString(context.getContentResolver(), "theme_font_clock");
                if (string != null && !string.isEmpty()) {
                    if (new File(string).exists()) {
                        try {
                            typefaceCreateFromFile = Typeface.createFromFile(string);
                        } catch (Exception unused) {
                            typefaceCreateFromFile = null;
                        }
                    } else {
                        typefaceCreateFromFile = null;
                    }
                    this.f2744n0 = typefaceCreateFromFile;
                    this.f2746o0 = Typeface.create(typefaceCreateFromFile, 0);
                }
            }
            if (p()) {
                Typeface typeface = this.f2750q0;
                this.f2744n0 = typeface;
                this.f2746o0 = Typeface.create(typeface, 0);
            }
            this.f2742m0 = zn.a.J(this.f2724d);
            this.f2748p0 = Typeface.create(this.f2744n0, 1);
            TypedValue.applyDimension(1, 2.0f, this.f2661a.getResources().getDisplayMetrics());
            L();
            ColorStateList textColors = this.f2724d.getTextColors();
            ((SeslSpinningDatePickerSpinner) this.f2662b).getClass();
            int colorForState = textColors.getColorForState(SeslSpinningDatePickerSpinner.a(), -1);
            Resources.Theme theme = context.getTheme();
            ThreadLocal threadLocal2 = q0.p.f20480a;
            int iA2 = q0.j.a(resources, R.color.sesl_number_picker_text_color_scroll, theme);
            this.f2738k0 = iA2;
            this.f2736j0 = colorForState;
            ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
            this.G = viewConfiguration.getScaledTouchSlop();
            this.H = viewConfiguration.getScaledMinimumFlingVelocity() * 2;
            this.I = viewConfiguration.getScaledMaximumFlingVelocity() / 4;
            int textSize = (int) this.f2724d.getTextSize();
            this.f2735j = textSize;
            Paint paint = new Paint();
            paint.setAntiAlias(true);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(textSize);
            paint.setTypeface(this.f2744n0);
            paint.setColor(this.f2736j0);
            this.f2751r = paint;
            this.A0 = paint.getAlpha() / 255.0f;
            this.f2732h0 = new Scroller(this.f2661a, this.f2760v0, true);
            Scroller scroller = new Scroller(this.f2661a, null, true);
            this.f2734i0 = scroller;
            this.w = scroller;
            this.f2764y = new Scroller(this.f2661a, new PathInterpolator(0.4f, 0.0f, 0.3f, 1.0f));
            this.f2762x = new OverScroller(this.f2661a, new DecelerateInterpolator());
            androidx.dynamicanimation.animation.q qVar = new androidx.dynamicanimation.animation.q(new androidx.dynamicanimation.animation.p());
            this.F0 = qVar;
            qVar.f1943s = new androidx.dynamicanimation.animation.r();
            qVar.e(1.0f);
            qVar.b(this.K0);
            qVar.a(this.L0);
            qVar.f1943s.b(7.0f);
            qVar.f1943s.a(0.99f);
            l1 l1Var = SeslSpinningDatePickerSpinner.f2490h;
            if (l1Var != this.f2743n) {
                this.f2743n = l1Var;
                o();
            }
            ((SeslSpinningDatePickerSpinner) this.f2662b).setVerticalScrollBarEnabled(false);
            if (((SeslSpinningDatePickerSpinner) this.f2662b).getImportantForAccessibility() == 0) {
                ((SeslSpinningDatePickerSpinner) this.f2662b).setImportantForAccessibility(1);
            }
            this.f2720a0 = (AudioManager) this.f2661a.getSystemService("audio");
            this.f2721b0 = new c1((Object) null);
            this.f2723c0 = tm.a.n0(32);
            Field fieldH = k9.c.H("SOUND_TIME_PICKER_SCROLL");
            if (fieldH != null) {
                Object objU = k9.c.u(null, fieldH);
                if (objU instanceof Integer) {
                    iIntValue = ((Integer) objU).intValue();
                } else {
                    iIntValue = 0;
                }
            } else {
                iIntValue = 0;
            }
            this.f2725d0 = iIntValue;
            ((SeslSpinningDatePickerSpinner) this.f2662b).setFocusableInTouchMode(false);
            ((SeslSpinningDatePickerSpinner) this.f2662b).setDescendantFocusability(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
            ((SeslSpinningDatePickerSpinner) this.f2662b).setDefaultFocusHighlightEnabled(false);
            this.f2722c = "";
            zn.a.W(this.f2724d);
            this.H0 = (AccessibilityManager) this.f2661a.getSystemService("accessibility");
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.f2763x0, this.f2765y0);
            this.C0 = valueAnimatorOfFloat;
            valueAnimatorOfFloat.setInterpolator(this.f2761w0);
            valueAnimatorOfFloat.setDuration(200L);
            valueAnimatorOfFloat.setStartDelay(100L);
            valueAnimatorOfFloat.addUpdateListener(this.I0);
            ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(this.f2765y0, this.f2763x0);
            this.B0 = valueAnimatorOfFloat2;
            valueAnimatorOfFloat2.setInterpolator(this.f2761w0);
            valueAnimatorOfFloat2.setDuration(200L);
            valueAnimatorOfFloat2.addUpdateListener(this.I0);
            ValueAnimator valueAnimatorOfObject = ValueAnimator.ofObject(new ArgbEvaluator(), Integer.valueOf(colorForState), Integer.valueOf(iA2));
            this.D0 = valueAnimatorOfObject;
            valueAnimatorOfObject.setInterpolator(this.f2761w0);
            valueAnimatorOfObject.setDuration(200L);
            valueAnimatorOfObject.addUpdateListener(this.J0);
            ValueAnimator valueAnimatorOfObject2 = ValueAnimator.ofObject(new ArgbEvaluator(), Integer.valueOf(iA2), Integer.valueOf(colorForState));
            this.E0 = valueAnimatorOfObject2;
            valueAnimatorOfObject2.setInterpolator(this.f2761w0);
            valueAnimatorOfObject2.setDuration(200L);
            valueAnimatorOfObject2.setStartDelay(100L);
            valueAnimatorOfObject2.addUpdateListener(this.J0);
            new DateFormatSymbols().getShortMonths();
            new DateFormatSymbols().getMonths();
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes2.recycle();
            throw th2;
        }
    }

    public static Calendar m(Calendar calendar, Locale locale) {
        Calendar calendar2 = Calendar.getInstance(locale);
        if (calendar != null) {
            calendar2.setTimeInMillis(calendar.getTimeInMillis());
        }
        calendar2.set(11, 12);
        calendar2.set(12, 0);
        calendar2.set(13, 0);
        calendar2.set(14, 0);
        return calendar2;
    }

    public final void A(boolean z2) {
        SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) this.f2662b;
        int measuredWidth = seslSpinningDatePickerSpinner.getMeasuredWidth();
        int measuredHeight = seslSpinningDatePickerSpinner.getMeasuredHeight();
        EditText editText = this.f2724d;
        int measuredWidth2 = editText.getMeasuredWidth();
        int iMax = Math.max(editText.getMeasuredHeight(), (int) Math.floor(measuredHeight * this.f2752r0));
        this.f2754s0 = iMax;
        int i6 = (measuredWidth - measuredWidth2) / 2;
        int i10 = (measuredHeight - iMax) / 2;
        int i11 = iMax + i10;
        editText.layout(i6, i10, measuredWidth2 + i6, i11);
        if (z2) {
            if (this.f0) {
                if (!r(this.w)) {
                    r(this.f2764y);
                }
                O();
            }
            if (!this.f0) {
                o();
            }
            int i12 = this.f2735j;
            int bottom = i12 + ((int) ((((seslSpinningDatePickerSpinner.getBottom() - seslSpinningDatePickerSpinner.getTop()) - (i12 * 3)) / 3.0f) + 0.5f));
            this.f2755t = bottom;
            int height = this.f2754s0;
            if (height > bottom) {
                height = seslSpinningDatePickerSpinner.getHeight() / 3;
            }
            this.f2756t0 = height;
            int top = ((this.f2754s0 / 2) + editText.getTop()) - this.f2755t;
            this.f2757u = top;
            this.f2759v = top;
            Paint paint = this.f2751r;
            ((SeslSpinningDatePickerSpinner.CustomEditText) editText).f2492e = ((int) (((paint.descent() - paint.ascent()) / 2.0f) - paint.descent())) - (editText.getBaseline() - (this.f2754s0 / 2));
            if (this.f2730g0) {
                this.f2767z0 = this.f2763x0;
                int i13 = 0;
                seslSpinningDatePickerSpinner.post(new n1(i13, i13, this));
                this.f2730g0 = false;
            }
            if (this.f2754s0 <= this.f2755t) {
                this.N = i10;
                this.O = i11;
            } else {
                int i14 = this.f2756t0;
                this.N = i14;
                this.O = i14 * 2;
            }
        }
    }

    public final void B(int i6, int i10) {
        int iQ = q(i6, this.f2731h);
        int iQ2 = q(i10, this.f2728f);
        SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) this.f2662b;
        seslSpinningDatePickerSpinner.c(iQ, iQ2);
        int measuredWidth = seslSpinningDatePickerSpinner.getMeasuredWidth();
        int i11 = this.f2729g;
        if (i11 != -1) {
            measuredWidth = View.resolveSizeAndState(Math.max(i11, measuredWidth), i6, 0);
        }
        int measuredHeight = seslSpinningDatePickerSpinner.getMeasuredHeight();
        int i12 = this.f2726e;
        if (i12 != -1) {
            measuredHeight = View.resolveSizeAndState(Math.max(i12, measuredHeight), i10, 0);
        }
        seslSpinningDatePickerSpinner.b(measuredWidth, measuredHeight);
    }

    public final void C(AccessibilityEvent accessibilityEvent) {
        List<CharSequence> text = accessibilityEvent.getText();
        q1 q1Var = (q1) l();
        int i6 = q1.f2696e;
        text.add(q1Var.c());
    }

    public final void D(int i6) {
        if (this.K == i6) {
            return;
        }
        this.K = i6;
    }

    public final boolean E(MotionEvent motionEvent) {
        SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) this.f2662b;
        if (!seslSpinningDatePickerSpinner.isEnabled() || this.f0) {
            return false;
        }
        if (this.F == null) {
            this.F = VelocityTracker.obtain();
        }
        this.F.addMovement(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        int i6 = this.G;
        if (actionMasked == 1) {
            if (this.f2740l0) {
                this.f2740l0 = false;
                this.f2759v = this.f2757u;
            }
            this.U = false;
            this.V = false;
            this.W = false;
            this.Q = 1;
            this.f2745o = 300L;
            r1 r1Var = this.B;
            if (r1Var != null) {
                seslSpinningDatePickerSpinner.removeCallbacks(r1Var);
            }
            s1 s1Var = this.Z;
            s1Var.c();
            VelocityTracker velocityTracker = this.F;
            velocityTracker.computeCurrentVelocity(1000, this.I);
            int yVelocity = (int) velocityTracker.getYVelocity();
            int y2 = (int) motionEvent.getY();
            int iAbs = (int) Math.abs(y2 - this.C);
            if (Math.abs(yVelocity) <= this.H) {
                long eventTime = motionEvent.getEventTime() - this.D;
                if (iAbs > i6 || eventTime >= ViewConfiguration.getLongPressTimeout()) {
                    if (this.f2727e0) {
                        this.f2727e0 = false;
                    }
                    j(iAbs);
                    N(true);
                } else if (this.M) {
                    this.M = false;
                    O();
                } else {
                    if (y2 > this.O) {
                        a(true);
                        s1Var.b(1);
                    } else if (y2 < this.N) {
                        a(false);
                        s1Var.b(2);
                    } else {
                        j(iAbs);
                    }
                    N(true);
                }
                this.f2758u0 = false;
                D(0);
            } else if (iAbs > i6 || !this.M) {
                Calendar calendar = this.f2741m;
                if (yVelocity > 0 && calendar.equals(this.f2737k)) {
                    N(true);
                } else if (yVelocity >= 0 || !calendar.equals(this.f2739l)) {
                    this.f2766z = 0;
                    Math.abs(yVelocity);
                    this.A = this.f2759v;
                    androidx.dynamicanimation.animation.q qVar = this.F0;
                    qVar.f1925a = yVelocity;
                    OverScroller overScroller = this.f2762x;
                    overScroller.forceFinished(true);
                    overScroller.fling(0, this.f2759v, 0, yVelocity, 0, 0, Integer.MIN_VALUE, Integer.MAX_VALUE);
                    int iRound = Math.round((overScroller.getFinalY() + this.f2759v) / this.f2755t);
                    int i10 = this.f2755t;
                    int i11 = this.f2757u;
                    int i12 = (iRound * i10) + i11;
                    int iMax = yVelocity > 0 ? Math.max(i12, i10 + i11) : Math.min(i12, (-i10) + i11);
                    qVar.g(this.f2759v);
                    this.G0 = true;
                    qVar.k(iMax);
                    seslSpinningDatePickerSpinner.invalidate();
                } else {
                    N(true);
                }
                D(2);
            } else {
                this.M = false;
                O();
                D(0);
            }
            this.F.recycle();
            this.F = null;
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                j(0);
                N(true);
                D(0);
            }
        } else if (!this.L) {
            float y10 = motionEvent.getY();
            if (this.K == 1) {
                J((int) (y10 - this.E));
                seslSpinningDatePickerSpinner.invalidate();
            } else if (((int) Math.abs(y10 - this.C)) > i6) {
                I();
                N(false);
                D(1);
            }
            this.E = y10;
        }
        return true;
    }

    public final void F(boolean z2) {
        if (!this.f0) {
            if (!this.w.isFinished()) {
                this.w.forceFinished(true);
            }
            Scroller scroller = this.f2764y;
            if (!scroller.isFinished()) {
                scroller.forceFinished(true);
            }
            OverScroller overScroller = this.f2762x;
            if (!overScroller.isFinished()) {
                overScroller.forceFinished(true);
            }
            androidx.dynamicanimation.animation.q qVar = this.F0;
            if (qVar.f1930f) {
                qVar.c();
                this.G0 = false;
            }
            j(0);
        }
        this.f2742m0 = zn.a.J(this.f2724d);
        Paint paint = this.f2751r;
        paint.setTextSize(this.f2735j);
        paint.setTypeface(this.f2744n0);
        L();
    }

    public final void G() {
        this.L = true;
        this.f2727e0 = true;
    }

    public final void H(long j10, boolean z2) {
        r1 r1Var = this.B;
        LinearLayout linearLayout = this.f2662b;
        if (r1Var == null) {
            this.B = new r1(0, this);
        } else {
            ((SeslSpinningDatePickerSpinner) linearLayout).removeCallbacks(r1Var);
        }
        this.f2740l0 = true;
        this.U = true;
        r1 r1Var2 = this.B;
        switch (r1Var2.f2711e) {
            case 0:
                r1Var2.f2712h = z2;
                break;
            default:
                r1Var2.f2712h = z2;
                break;
        }
        ((SeslSpinningDatePickerSpinner) linearLayout).postDelayed(r1Var2, j10);
    }

    public final void I() {
        if (this.f2740l0) {
            this.f2740l0 = false;
            this.f2759v = this.f2757u;
        }
        this.U = false;
        this.V = false;
        this.W = false;
        this.Q = 1;
        this.f2745o = 300L;
        r1 r1Var = this.B;
        if (r1Var != null) {
            ((SeslSpinningDatePickerSpinner) this.f2662b).removeCallbacks(r1Var);
        }
        this.Z.c();
    }

    public final void J(int i6) {
        int i10;
        LinearLayout linearLayout;
        c1 c1Var;
        int i11;
        AudioManager audioManager;
        if (i6 == 0 || this.f2755t <= 0) {
            return;
        }
        int i12 = this.f2759v + i6;
        int i13 = this.f2757u;
        androidx.dynamicanimation.animation.q qVar = this.F0;
        OverScroller overScroller = this.f2762x;
        Scroller scroller = this.f2764y;
        Calendar calendar = this.f2737k;
        Calendar[] calendarArr = this.f2749q;
        if (i12 > i13 && calendarArr[2].compareTo(calendar) <= 0) {
            this.w.abortAnimation();
            scroller.abortAnimation();
            overScroller.abortAnimation();
            qVar.c();
            this.G0 = false;
            i6 = this.f2757u - this.f2759v;
        }
        int i14 = this.f2759v + i6;
        int i15 = this.f2757u;
        Calendar calendar2 = this.f2739l;
        if (i14 < i15 && calendarArr[2].compareTo(calendar2) >= 0) {
            this.w.abortAnimation();
            scroller.abortAnimation();
            overScroller.abortAnimation();
            qVar.c();
            this.G0 = false;
            i6 = this.f2757u - this.f2759v;
        }
        this.f2759v += i6;
        while (true) {
            int i16 = this.f2759v;
            int i17 = i16 - this.f2757u;
            int i18 = this.f2756t0;
            i10 = this.f2723c0;
            linearLayout = this.f2662b;
            c1Var = this.f2721b0;
            i11 = this.f2725d0;
            audioManager = this.f2720a0;
            if (i17 < i18) {
                break;
            }
            this.f2759v = i16 - this.f2755t;
            System.arraycopy(calendarArr, 0, calendarArr, 1, calendarArr.length - 1);
            Calendar calendar3 = (Calendar) calendarArr[1].clone();
            calendar3.add(5, -1);
            calendarArr[0] = calendar3;
            i(calendar3);
            if (!this.f0) {
                M(calendarArr[2]);
                this.f2758u0 = true;
                int i19 = this.X;
                if (i19 > 0) {
                    this.X = i19 - 1;
                } else {
                    audioManager.playSoundEffect(i11);
                    if (!c1Var.f2533h) {
                        ((SeslSpinningDatePickerSpinner) linearLayout).performHapticFeedback(i10);
                        c1Var.f2533h = true;
                    }
                }
            }
            if (calendarArr[2].compareTo(calendar) <= 0) {
                this.f2759v = this.f2757u;
            }
        }
        while (true) {
            int i20 = this.f2759v;
            if (i20 - this.f2757u > (-this.f2756t0)) {
                return;
            }
            this.f2759v = i20 + this.f2755t;
            System.arraycopy(calendarArr, 1, calendarArr, 0, calendarArr.length - 1);
            Calendar calendar4 = (Calendar) calendarArr[calendarArr.length - 2].clone();
            calendar4.add(5, 1);
            calendarArr[calendarArr.length - 1] = calendar4;
            i(calendar4);
            if (!this.f0) {
                M(calendarArr[2]);
                this.f2758u0 = true;
                int i21 = this.X;
                if (i21 > 0) {
                    this.X = i21 - 1;
                } else {
                    audioManager.playSoundEffect(i11);
                    if (!c1Var.f2533h) {
                        ((SeslSpinningDatePickerSpinner) linearLayout).performHapticFeedback(i10);
                        c1Var.f2533h = true;
                    }
                }
            }
            if (calendarArr[2].compareTo(calendar2) >= 0) {
                this.f2759v = this.f2757u;
            }
        }
    }

    public final void K(boolean z2) {
        if (z2 || this.K == 0) {
            return;
        }
        O();
        D(0);
    }

    public final void L() {
        boolean z2 = this.f2742m0;
        EditText editText = this.f2724d;
        if (z2) {
            editText.setTypeface(this.f2748p0);
        } else {
            editText.setTypeface(this.f2744n0);
        }
    }

    public final void M(Calendar calendar) {
        Calendar calendar2 = this.f2737k;
        int iCompareTo = calendar.compareTo(calendar2);
        Calendar calendarClone = calendar;
        if (iCompareTo < 0) {
            calendarClone = calendar2.clone();
        }
        Calendar calendar3 = calendarClone;
        Calendar calendar4 = this.f2739l;
        int iCompareTo2 = calendar3.compareTo(calendar4);
        Object objClone = calendar3;
        if (iCompareTo2 > 0) {
            objClone = calendar4.clone();
        }
        Calendar calendar5 = (Calendar) objClone;
        Calendar calendar6 = this.f2741m;
        calendar6.set(1, calendar5.get(1));
        calendar6.set(2, calendar5.get(2));
        calendar6.set(5, calendar5.get(5));
        boolean zIsEnabled = this.H0.isEnabled();
        LinearLayout linearLayout = this.f2662b;
        if (zIsEnabled && !this.f0) {
            Calendar calendarN = n(calendar6);
            if (calendarN.compareTo(calendar4) <= 0) {
                k(calendarN);
            }
            ((SeslSpinningDatePickerSpinner) linearLayout).sendAccessibilityEvent(4);
        }
        o();
        ((SeslSpinningDatePickerSpinner) linearLayout).invalidate();
    }

    public final void N(boolean z2) {
        ValueAnimator valueAnimator = this.C0;
        ValueAnimator valueAnimator2 = this.E0;
        if (z2) {
            valueAnimator.setStartDelay(this.w.getDuration() + 100);
            valueAnimator2.setStartDelay((this.w.isFinished() ? 0 : this.w.getDuration()) + 100);
            valueAnimator2.start();
            valueAnimator.start();
            return;
        }
        float[] fArr = {this.f2767z0, this.f2763x0};
        ValueAnimator valueAnimator3 = this.B0;
        valueAnimator3.setFloatValues(fArr);
        int[] iArr = {this.f2736j0, this.f2738k0};
        ValueAnimator valueAnimator4 = this.D0;
        valueAnimator4.setIntValues(iArr);
        valueAnimator2.cancel();
        valueAnimator.cancel();
        valueAnimator4.start();
        valueAnimator3.start();
    }

    public final void O() {
        this.w.abortAnimation();
        Scroller scroller = this.f2764y;
        scroller.abortAnimation();
        this.f2762x.abortAnimation();
        this.F0.c();
        this.G0 = false;
        if (!this.f0 && !r(this.w)) {
            r(scroller);
        }
        j(0);
    }

    public final void a(boolean z2) {
        int i6;
        if (!r(this.w)) {
            r(this.f2764y);
        }
        this.f2766z = 0;
        this.Q = 1;
        if (this.U) {
            this.U = false;
            this.V = true;
        } else if (this.V) {
            this.V = false;
            this.W = true;
            Calendar calendar = this.f2741m;
            if (calendar.get(5) % 10 == 0) {
                this.Q = 10;
            } else if (z2) {
                this.Q = 10 - (calendar.get(5) % 10);
            } else {
                this.Q = calendar.get(5) % 10;
            }
        } else if (this.W) {
            this.Q = 10;
        }
        if (this.f2740l0) {
            this.Q = 1;
            this.f2745o = 300L;
            i6 = 100;
        } else {
            i6 = 500;
        }
        int i10 = i6;
        int i11 = this.Q;
        this.X = i11 - 1;
        if (z2) {
            this.w.startScroll(0, 0, 0, (-this.f2755t) * i11, i10);
        } else {
            this.w.startScroll(0, 0, 0, this.f2755t * i11, i10);
        }
        ((SeslSpinningDatePickerSpinner) this.f2662b).invalidate();
    }

    public final void b() {
        if (this.G0) {
            return;
        }
        Scroller scroller = this.w;
        if (scroller.isFinished()) {
            scroller = this.f2764y;
            if (scroller.isFinished()) {
                return;
            }
        }
        scroller.computeScrollOffset();
        int currY = scroller.getCurrY();
        if (this.f2766z == 0) {
            this.f2766z = scroller.getStartY();
        }
        J(currY - this.f2766z);
        this.f2766z = currY;
        if (!scroller.isFinished()) {
            ((SeslSpinningDatePickerSpinner) this.f2662b).invalidate();
        } else if (scroller == this.w) {
            D(0);
        }
    }

    public final int c() {
        return ((SeslSpinningDatePickerSpinner) this.f2662b).getHeight();
    }

    public final int d() {
        return (((int) TimeUnit.MILLISECONDS.toDays(this.f2739l.getTimeInMillis() - this.f2737k.getTimeInMillis())) + 1) * this.f2755t;
    }

    public final boolean e(MotionEvent motionEvent) {
        int i6;
        int i10;
        if (!this.H0.isEnabled()) {
            return false;
        }
        int y2 = (int) motionEvent.getY();
        if (y2 <= this.N) {
            i6 = 1;
        } else {
            i6 = this.O <= y2 ? 3 : 2;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 7 || actionMasked == 9) {
            int i11 = this.P;
            if (i11 != i6) {
                this.P = i6;
                q1 q1Var = (q1) l();
                q1Var.h(i6, 128);
                q1Var.h(i11, 256);
            }
            return i6 != Integer.MIN_VALUE;
        }
        if (actionMasked != 10 || (i10 = this.P) == Integer.MIN_VALUE) {
            return false;
        }
        if (i10 != Integer.MIN_VALUE) {
            this.P = Integer.MIN_VALUE;
            q1 q1Var2 = (q1) l();
            q1Var2.h(Integer.MIN_VALUE, 128);
            q1Var2.h(i10, 256);
        }
        return true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:57:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:58:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:60:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:61:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:63:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:65:0x00c4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:67:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:69:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:71:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:73:0x00f8  */
    public final boolean f(KeyEvent keyEvent) {
        int i6;
        Calendar calendar;
        Calendar calendar2;
        int action = keyEvent.getAction();
        int keyCode = keyEvent.getKeyCode();
        Calendar calendar3 = this.f2737k;
        Calendar calendar4 = this.f2739l;
        Calendar calendar5 = this.f2741m;
        if (keyCode != 66 && keyCode != 160) {
            LinearLayout linearLayout = this.f2662b;
            switch (keyCode) {
                case 19:
                case 20:
                    if (action == 0) {
                        if (keyCode == 20) {
                            int i10 = this.T;
                            if (i10 == 1) {
                                this.T = 2;
                                ((SeslSpinningDatePickerSpinner) linearLayout).invalidate();
                                return true;
                            }
                            if (i10 != 2 || calendar5.equals(calendar4)) {
                                return false;
                            }
                            this.T = 3;
                            ((SeslSpinningDatePickerSpinner) linearLayout).invalidate();
                            return true;
                        }
                        if (keyCode == 19) {
                            int i11 = this.T;
                            if (i11 == 2) {
                                if (calendar5.equals(calendar3)) {
                                    return false;
                                }
                                this.T = 1;
                                ((SeslSpinningDatePickerSpinner) linearLayout).invalidate();
                                return true;
                            }
                            if (i11 == 3) {
                                this.T = 2;
                                ((SeslSpinningDatePickerSpinner) linearLayout).invalidate();
                                return true;
                            }
                        }
                    } else if (action == 1 && this.H0.isEnabled()) {
                        q1 q1Var = (q1) l();
                        if (q1Var != null) {
                            q1Var.performAction(this.T, 64, null);
                        }
                        return true;
                    }
                case 21:
                case 22:
                    if (action == 0) {
                        if (keyCode == 21) {
                            View viewFocusSearch = ((SeslSpinningDatePickerSpinner) linearLayout).focusSearch(17);
                            if (viewFocusSearch != null) {
                                viewFocusSearch.requestFocus(17);
                            }
                            return true;
                        }
                        if (keyCode == 22) {
                            View viewFocusSearch2 = ((SeslSpinningDatePickerSpinner) linearLayout).focusSearch(66);
                            if (viewFocusSearch2 != null) {
                                viewFocusSearch2.requestFocus(66);
                            }
                            return true;
                        }
                    }
                    break;
                case 23:
                    if (action == 0) {
                        if (this.T == 2) {
                            O();
                            I();
                        } else if (this.w.isFinished()) {
                            i6 = this.T;
                            if (i6 != 1) {
                                N(false);
                                a(false);
                                calendar = (Calendar) calendar3.clone();
                                calendar.add(5, 1);
                                if (calendar5.equals(calendar)) {
                                    this.T = 2;
                                }
                                N(true);
                            } else if (i6 == 3) {
                                N(false);
                                a(true);
                                calendar2 = (Calendar) calendar4.clone();
                                calendar2.add(5, -1);
                                if (calendar5.equals(calendar2)) {
                                    this.T = 2;
                                }
                                N(true);
                            }
                        }
                    }
                    break;
            }
        } else if (action == 0) {
            if (this.T == 2) {
                O();
                I();
            } else if (this.w.isFinished()) {
                i6 = this.T;
                if (i6 != 1) {
                    N(false);
                    a(false);
                    calendar = (Calendar) calendar3.clone();
                    calendar.add(5, 1);
                    if (calendar5.equals(calendar)) {
                        this.T = 2;
                    }
                    N(true);
                } else if (i6 == 3) {
                    N(false);
                    a(true);
                    calendar2 = (Calendar) calendar4.clone();
                    calendar2.add(5, -1);
                    if (calendar5.equals(calendar2)) {
                        this.T = 2;
                    }
                    N(true);
                }
            }
        }
        return false;
    }

    public final void g(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1 || actionMasked == 3) {
            I();
        }
    }

    public final void h(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1 || actionMasked == 3) {
            I();
        }
    }

    public final void i(Calendar calendar) {
        String dateTime;
        HashMap map = this.f2747p;
        if (((String) map.get(calendar)) != null) {
            return;
        }
        if (calendar.compareTo(this.f2737k) < 0 || calendar.compareTo(this.f2739l) > 0) {
            dateTime = "";
        } else {
            l1 l1Var = this.f2743n;
            if (l1Var == null) {
                dateTime = new SimpleDateFormat("EEE, MMM d", Locale.getDefault()).format(calendar.getTime());
            } else {
                l1Var.f2665a[0] = calendar;
                dateTime = DateUtils.formatDateTime(this.f2661a, calendar.getTimeInMillis(), 524314);
            }
        }
        map.put(calendar, dateTime);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0020  */
    /* JADX WARN: Code duplicated, block: B:16:0x002a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:17:0x002c A[PHI: r1
      0x002c: PHI (r1v4 int) = (r1v3 int), (r1v7 int) binds: [B:16:0x002a, B:12:0x001d] A[DONT_GENERATE, DONT_INLINE]] */
    public final boolean j(int i6) {
        int iAbs;
        int i10;
        int i11 = this.f2757u;
        if (i11 == Integer.MIN_VALUE) {
            return false;
        }
        int i12 = i11 - this.f2759v;
        if (i12 == 0) {
            this.f2758u0 = false;
            return false;
        }
        this.f2766z = 0;
        if (this.f2758u0 || i6 == 0) {
            iAbs = Math.abs(i12);
            i10 = this.f2755t;
            if (iAbs > i10 / 2) {
                if (i12 > 0) {
                    i10 = -i10;
                }
                i12 += i10;
            }
        } else {
            int iAbs2 = Math.abs(i6);
            i10 = this.f2755t;
            if (iAbs2 < i10) {
                if (i12 > 0) {
                    i10 = -i10;
                }
                i12 += i10;
            } else {
                iAbs = Math.abs(i12);
                i10 = this.f2755t;
                if (iAbs > i10 / 2) {
                    if (i12 > 0) {
                        i10 = -i10;
                    }
                    i12 += i10;
                }
            }
        }
        this.f2764y.startScroll(0, 0, 0, i12, 300);
        ((SeslSpinningDatePickerSpinner) this.f2662b).invalidate();
        this.f2758u0 = false;
        return true;
    }

    public final String k(Calendar calendar) {
        if (this.f2743n == null) {
            return new SimpleDateFormat("EEE, MMM d", Locale.getDefault()).format(calendar.getTime());
        }
        return DateUtils.formatDateTime(this.f2661a, calendar.getTimeInMillis(), 26);
    }

    public final AccessibilityNodeProvider l() {
        if (this.Y == null) {
            this.Y = new q1(this);
        }
        return this.Y;
    }

    public final Calendar n(Calendar calendar) {
        Calendar calendar2 = this.f2739l;
        int iCompareTo = calendar.compareTo(calendar2);
        Calendar calendar3 = this.f2737k;
        if (iCompareTo > 0) {
            Calendar calendar4 = (Calendar) calendar3.clone();
            TimeUnit timeUnit = TimeUnit.MILLISECONDS;
            calendar4.add(5, ((int) timeUnit.toDays(calendar.getTimeInMillis() - calendar3.getTimeInMillis())) % (((int) timeUnit.toDays(calendar2.getTimeInMillis() - calendar3.getTimeInMillis())) + 1));
            return calendar4;
        }
        if (calendar.compareTo(calendar3) >= 0) {
            return calendar;
        }
        Calendar calendar5 = (Calendar) calendar2.clone();
        TimeUnit timeUnit2 = TimeUnit.MILLISECONDS;
        calendar5.add(5, -(((int) timeUnit2.toDays(calendar2.getTimeInMillis() - calendar.getTimeInMillis())) % (((int) timeUnit2.toDays(calendar2.getTimeInMillis() - calendar3.getTimeInMillis())) + 1)));
        return calendar5;
    }

    public final void o() {
        this.f2747p.clear();
        int i6 = 0;
        while (true) {
            Calendar[] calendarArr = this.f2749q;
            if (i6 >= calendarArr.length) {
                return;
            }
            Calendar calendar = (Calendar) this.f2741m.clone();
            calendar.add(5, i6 - 2);
            calendarArr[i6] = calendar;
            i(calendar);
            i6++;
        }
    }

    public final boolean p() {
        String language = Locale.getDefault().getLanguage();
        return "ar".equals(language) || "fa".equals(language) || "my".equals(language);
    }

    public final int q(int i6, int i10) {
        if (i10 == -1) {
            return i6;
        }
        int size = View.MeasureSpec.getSize(i6);
        int mode = View.MeasureSpec.getMode(i6);
        if (mode == Integer.MIN_VALUE) {
            return View.MeasureSpec.makeMeasureSpec(Math.min(size, i10), 1073741824);
        }
        if (mode == 0) {
            return View.MeasureSpec.makeMeasureSpec(i10, 1073741824);
        }
        if (mode == 1073741824) {
            return i6;
        }
        throw new IllegalArgumentException(android.support.v4.media.e.l("Unknown measure mode: ", mode));
    }

    public final boolean r(Scroller scroller) {
        scroller.forceFinished(true);
        int finalY = scroller.getFinalY() - scroller.getCurrY();
        int i6 = this.f2755t;
        if (i6 == 0) {
            return false;
        }
        int i10 = this.f2757u - (this.f2759v + finalY);
        if (i10 == 0) {
            return false;
        }
        int i11 = i10 % i6;
        int iAbs = Math.abs(i11);
        int i12 = this.f2755t;
        if (iAbs > i12 / 2) {
            i11 = i11 > 0 ? i11 - i12 : i11 + i12;
        }
        J(finalY + i11);
        return true;
    }

    public final void s() {
        ((SeslSpinningDatePickerSpinner) this.f2662b).getViewTreeObserver().addOnPreDrawListener(this.f2721b0);
    }

    public final void t() {
        Paint paint;
        boolean zP = p();
        EditText editText = this.f2724d;
        if (zP) {
            editText.setIncludeFontPadding(true);
            Typeface typeface = this.f2750q0;
            this.f2744n0 = typeface;
            this.f2746o0 = Typeface.create(typeface, 0);
            this.f2748p0 = Typeface.create(this.f2744n0, 1);
            L();
            return;
        }
        editText.setIncludeFontPadding(false);
        L();
        if (this.f2733i) {
            float f10 = 0.0f;
            float f11 = 0.0f;
            int i6 = 0;
            while (true) {
                paint = this.f2751r;
                if (i6 > 9) {
                    break;
                }
                float fMeasureText = paint.measureText(String.format(Locale.getDefault(), "%d", Integer.valueOf(i6)));
                if (fMeasureText > f11) {
                    f11 = fMeasureText;
                }
                i6++;
            }
            float f12 = (int) (2 * f11);
            float f13 = 0.0f;
            for (String str : new android.icu.text.DateFormatSymbols(Locale.getDefault()).getShortWeekdays()) {
                float fMeasureText2 = paint.measureText(str);
                if (fMeasureText2 > f13) {
                    f13 = fMeasureText2;
                }
            }
            for (String str2 : new android.icu.text.DateFormatSymbols(Locale.getDefault()).getShortMonths()) {
                float fMeasureText3 = paint.measureText(str2);
                if (fMeasureText3 > f10) {
                    f10 = fMeasureText3;
                }
            }
            int paddingRight = editText.getPaddingRight() + editText.getPaddingLeft() + ((int) (f12 + f13 + f10 + (paint.measureText(" ") * 2.0f) + paint.measureText(",")));
            if (zn.a.J(editText)) {
                paddingRight += ((int) Math.ceil(t5.f.n(paint) / 2.0f)) * 13;
            }
            if (this.f2731h != paddingRight) {
                int i10 = this.f2729g;
                if (paddingRight > i10) {
                    this.f2731h = paddingRight;
                } else {
                    this.f2731h = i10;
                }
                ((SeslSpinningDatePickerSpinner) this.f2662b).invalidate();
            }
        }
    }

    public final void u() {
        this.f2762x.abortAnimation();
        this.F0.c();
        this.G0 = false;
        I();
        ((SeslSpinningDatePickerSpinner) this.f2662b).getViewTreeObserver().removeOnPreDrawListener(this.f2721b0);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0123  */
    public final void v(Canvas canvas) {
        boolean z2;
        SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) this.f2662b;
        int right = seslSpinningDatePickerSpinner.getRight();
        int left = seslSpinningDatePickerSpinner.getLeft();
        int bottom = seslSpinningDatePickerSpinner.getBottom();
        float f10 = 2.0f;
        float f11 = (right - left) / 2.0f;
        float f12 = this.f2759v - this.f2755t;
        ColorDrawable colorDrawable = this.f2753s;
        if (colorDrawable != null && this.K == 0) {
            int i6 = this.T;
            if (i6 == 1) {
                colorDrawable.setState(seslSpinningDatePickerSpinner.getDrawableState());
                colorDrawable.setBounds(0, 0, right, this.N);
                colorDrawable.draw(canvas);
            } else if (i6 == 2) {
                colorDrawable.setState(seslSpinningDatePickerSpinner.getDrawableState());
                colorDrawable.setBounds(0, this.N, right, this.O);
                colorDrawable.draw(canvas);
            } else if (i6 == 3) {
                colorDrawable.setState(seslSpinningDatePickerSpinner.getDrawableState());
                colorDrawable.setBounds(0, this.O, right, bottom);
                colorDrawable.draw(canvas);
            }
        }
        Calendar[] calendarArr = this.f2749q;
        int length = calendarArr.length;
        int i10 = 0;
        while (i10 < length) {
            String str = (String) this.f2747p.get(calendarArr[i10]);
            float f13 = this.f2767z0;
            float f14 = this.f2765y0;
            if (f13 < f14) {
                f13 = f14;
            }
            Paint paint = this.f2751r;
            int iDescent = (int) ((((paint.descent() - paint.ascent()) / f10) + f12) - paint.descent());
            int i11 = this.N;
            int i12 = this.f2757u;
            float f15 = i11 - i12;
            Calendar[] calendarArr2 = calendarArr;
            float f16 = this.A0;
            if (f12 >= f15) {
                int i13 = this.O;
                if (f12 > i12 + i13) {
                    z2 = false;
                    canvas.save();
                    paint.setAlpha((int) (f13 * 255.0f * f16));
                    paint.setTypeface(this.f2746o0);
                    canvas.drawText(str, f11, iDescent, paint);
                    canvas.restore();
                } else if (f12 <= (i11 + i13) / 2.0f) {
                    canvas.save();
                    canvas.clipRect(0, this.N, right, this.O);
                    paint.setColor(this.f2736j0);
                    paint.setTypeface(this.f2744n0);
                    float f17 = iDescent;
                    canvas.drawText(str, f11, f17, paint);
                    canvas.restore();
                    canvas.save();
                    canvas.clipRect(0, 0, right, this.N);
                    paint.setTypeface(this.f2746o0);
                    paint.setAlpha((int) (f13 * 255.0f * f16));
                    canvas.drawText(str, f11, f17, paint);
                    canvas.restore();
                    z2 = false;
                } else {
                    canvas.save();
                    z2 = false;
                    canvas.clipRect(0, this.N, right, this.O);
                    paint.setTypeface(this.f2744n0);
                    paint.setColor(this.f2736j0);
                    float f18 = iDescent;
                    canvas.drawText(str, f11, f18, paint);
                    canvas.restore();
                    canvas.save();
                    canvas.clipRect(0, this.O, right, bottom);
                    paint.setAlpha((int) (f13 * 255.0f * f16));
                    paint.setTypeface(this.f2746o0);
                    canvas.drawText(str, f11, f18, paint);
                    canvas.restore();
                }
            } else {
                z2 = false;
                canvas.save();
                paint.setAlpha((int) (f13 * 255.0f * f16));
                paint.setTypeface(this.f2746o0);
                canvas.drawText(str, f11, iDescent, paint);
                canvas.restore();
            }
            f12 += this.f2755t;
            i10++;
            calendarArr = calendarArr2;
            f10 = 2.0f;
        }
    }

    public final void w(boolean z2) {
        q1 q1Var;
        q1 q1Var2;
        LinearLayout linearLayout = this.f2662b;
        AccessibilityManager accessibilityManager = this.H0;
        if (z2) {
            InputMethodManager inputMethodManager = (InputMethodManager) this.f2661a.getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(((SeslSpinningDatePickerSpinner) linearLayout).getWindowToken(), 0);
            }
            this.T = 1;
            if (this.f2741m.equals(this.f2737k)) {
                this.T = 2;
            }
            if (accessibilityManager.isEnabled() && (q1Var = (q1) l()) != null) {
                q1Var.performAction(this.T, 64, null);
            }
        } else {
            if (accessibilityManager.isEnabled() && (q1Var2 = (q1) l()) != null) {
                q1Var2.performAction(this.T, 128, null);
            }
            this.T = -1;
            this.P = Integer.MIN_VALUE;
        }
        ((SeslSpinningDatePickerSpinner) linearLayout).invalidate();
    }

    public final boolean x(MotionEvent motionEvent) {
        if (((SeslSpinningDatePickerSpinner) this.f2662b).isEnabled() && !this.f0 && (motionEvent.getSource() & 2) != 0 && motionEvent.getAction() == 8) {
            float axisValue = motionEvent.getAxisValue(9);
            if (axisValue != 0.0f) {
                N(false);
                a(axisValue < 0.0f);
                N(true);
                return true;
            }
        }
        return false;
    }

    public final void y(AccessibilityEvent accessibilityEvent) {
        accessibilityEvent.setClassName(SeslSpinningDatePickerSpinner.class.getName());
        accessibilityEvent.setScrollable(true);
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        long timeInMillis = this.f2741m.getTimeInMillis();
        Calendar calendar = this.f2737k;
        accessibilityEvent.setScrollY(((int) timeUnit.toDays(timeInMillis - calendar.getTimeInMillis())) * this.f2755t);
        accessibilityEvent.setMaxScrollY(((int) timeUnit.toDays(this.f2739l.getTimeInMillis() - calendar.getTimeInMillis())) * this.f2755t);
    }

    public final boolean z(MotionEvent motionEvent) {
        SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) this.f2662b;
        if (!seslSpinningDatePickerSpinner.isEnabled() || this.f0 || motionEvent.getActionMasked() != 0) {
            return false;
        }
        I();
        float y2 = motionEvent.getY();
        this.C = y2;
        this.E = y2;
        this.D = motionEvent.getEventTime();
        this.L = false;
        this.M = false;
        this.f2758u0 = false;
        float f10 = this.C;
        float f11 = this.N;
        s1 s1Var = this.Z;
        if (f10 < f11) {
            N(false);
            if (this.K == 0) {
                s1Var.a(2);
            }
        } else if (f10 > this.O) {
            N(false);
            if (this.K == 0) {
                s1Var.a(1);
            }
        }
        seslSpinningDatePickerSpinner.getParent().requestDisallowInterceptTouchEvent(true);
        boolean zIsFinished = this.w.isFinished();
        Scroller scroller = this.f2764y;
        if (zIsFinished) {
            androidx.dynamicanimation.animation.q qVar = this.F0;
            if (qVar.f1930f) {
                OverScroller overScroller = this.f2762x;
                overScroller.forceFinished(true);
                scroller.forceFinished(true);
                qVar.c();
                this.G0 = false;
                if (this.K == 2) {
                    overScroller.abortAnimation();
                    scroller.abortAnimation();
                }
                D(0);
            } else if (scroller.isFinished()) {
                float f12 = this.C;
                if (f12 < this.N) {
                    H(ViewConfiguration.getLongPressTimeout(), false);
                } else if (f12 > this.O) {
                    H(ViewConfiguration.getLongPressTimeout(), true);
                } else {
                    this.M = true;
                }
            } else {
                this.w.forceFinished(true);
                scroller.forceFinished(true);
            }
        } else {
            this.w.forceFinished(true);
            scroller.forceFinished(true);
            if (this.K == 2) {
                this.w.abortAnimation();
                scroller.abortAnimation();
            }
            D(0);
        }
        return true;
    }
}
