package androidx.picker.widget;

import android.animation.ArgbEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.icu.text.DecimalFormatSymbols;
import android.media.AudioManager;
import android.os.Build;
import android.provider.Settings;
import android.text.InputFilter;
import android.text.Selection;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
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
import android.widget.NumberPicker;
import android.widget.OverScroller;
import android.widget.Scroller;
import android.widget.TextView;
import android.widget.Toast;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.api.client.googleapis.media.MediaHttpDownloader;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import java.io.File;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Formatter;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class e1 extends k1 {

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public static final char[] f2546c1 = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 1632, 1633, 1634, 1635, 1636, 1637, 1638, 1639, 1640, 1641, 1776, 1777, 1778, 1779, 1780, 1781, 1782, 1783, 1784, 1785, 2406, 2407, 2408, 2409, 2410, 2411, 2412, 2413, 2414, 2415, 2534, 2535, 2536, 2537, 2538, 2539, 2540, 2541, 2542, 2543, 3302, 3303, 3304, 3305, 3306, 3307, 3308, 3309, 3310, 3311, 4160, 4161, 4162, 4163, 4164, 4165, 4166, 4167, 4168, 4169};
    public int A;
    public Typeface A0;
    public int B;
    public Typeface B0;
    public Scroller C;
    public final Typeface C0;
    public final OverScroller D;
    public final float D0;
    public final Scroller E;
    public int E0;
    public int F;
    public int F0;
    public float G;
    public boolean G0;
    public y0 H;
    public final PathInterpolator H0;
    public y0 I;
    public final PathInterpolator I0;
    public float J;
    public final float J0;
    public float K;
    public final float K0;
    public VelocityTracker L;
    public final float L0;
    public final int M;
    public float M0;
    public final int N;
    public final ValueAnimator N0;
    public final int O;
    public final ValueAnimator O0;
    public boolean P;
    public final ValueAnimator P0;
    public boolean Q;
    public final ValueAnimator Q0;
    public final int R;
    public final androidx.dynamicanimation.animation.q R0;
    public int S;
    public boolean S0;
    public boolean T;
    public float T0;
    public boolean U;
    public final int U0;
    public boolean V;
    public String V0;
    public int W;
    public Toast W0;
    public int X;
    public final AccessibilityManager X0;
    public int Y;
    public final z0 Y0;
    public boolean Z;
    public final z0 Z0;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f2547a0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public final p1 f2548a1;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f2549b0;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public final a1 f2550b1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f2551c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public b1 f2552c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f2553d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final s1 f2554d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final EditText f2555e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f2556e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f2557f;
    public boolean f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f2558g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f2559g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2560h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final AudioManager f2561h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2562i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final c1 f2563i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f2564j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final int f2565j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f2566k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final int f2567k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String[] f2568l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f2569l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f2570m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f2571m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f2572n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public boolean f2573n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f2574o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final Scroller f2575o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f2576p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final Scroller f2577p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f2578q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f2579q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f2580r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public int f2581r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public v0 f2582s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f2583s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public t0 f2584t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f2585t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public s0 f2586u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f2587u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final SparseArray f2588v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public boolean f2589v0;
    public final int[] w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public boolean f2590w0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final Paint f2591x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public boolean f2592x0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final ColorDrawable f2593y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public boolean f2594y0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f2595z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public Typeface f2596z0;

    /* JADX WARN: Code duplicated, block: B:72:0x0359  */
    /* JADX WARN: Code duplicated, block: B:78:0x0373  */
    public e1(SeslNumberPicker seslNumberPicker, Context context, AttributeSet attributeSet) {
        int iIntValue;
        int iIntValue2;
        Typeface typefaceCreateFromFile;
        int i6;
        super(seslNumberPicker, context);
        int i10 = 1;
        this.f2576p = 1;
        int i11 = 0;
        this.f2578q = false;
        this.f2580r = false;
        this.f2588v = new SparseArray();
        this.w = new int[5];
        this.A = Integer.MIN_VALUE;
        this.Q = true;
        this.S = 0;
        this.f0 = true;
        this.f2569l0 = false;
        this.f2571m0 = false;
        this.f2573n0 = false;
        this.f2589v0 = false;
        this.f2590w0 = false;
        this.G0 = false;
        this.H0 = new PathInterpolator(0.5f, 0.0f, 0.4f, 1.0f);
        this.I0 = new PathInterpolator(0.17f, 0.17f, 0.83f, 0.83f);
        this.J0 = 0.4f;
        this.K0 = 0.1f;
        this.L0 = 1.0f;
        this.M0 = 0.1f;
        this.U0 = 1700;
        this.Y0 = new z0(this, i11);
        this.Z0 = new z0(this, i10);
        this.f2548a1 = new p1(i10, this);
        this.f2550b1 = new a1(i11, this);
        Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_number_picker_spinner_height);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.sesl_number_picker_spinner_width);
        this.D0 = resources.getDimensionPixelSize(R.dimen.sesl_number_picker_spinner_edit_text_height) / dimensionPixelSize;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, s1.a.f21846b, 0, 0);
        int dimensionPixelSize3 = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, -1);
        this.f2557f = dimensionPixelSize3;
        int dimensionPixelSize4 = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, dimensionPixelSize);
        this.f2558g = dimensionPixelSize4;
        int dimensionPixelSize5 = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, dimensionPixelSize2);
        this.f2560h = dimensionPixelSize5;
        this.f2562i = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, -1);
        typedArrayObtainStyledAttributes.recycle();
        if (dimensionPixelSize3 != -1 && dimensionPixelSize4 != -1 && dimensionPixelSize3 > dimensionPixelSize4) {
            throw new IllegalArgumentException("minHeight > maxHeight");
        }
        if (dimensionPixelSize5 != -1 && (i6 = this.f2562i) != -1 && dimensionPixelSize5 > i6) {
            throw new IllegalArgumentException("minWidth > maxWidth");
        }
        this.R = (int) TypedValue.applyDimension(1, 2.0f, resources.getDisplayMetrics());
        this.f2564j = this.f2562i == -1;
        if (!k9.a.a0(context)) {
            this.K0 = 0.2f;
            this.M0 = 0.2f;
        }
        this.f2554d0 = new s1(i10, this);
        seslNumberPicker.setWillNotDraw(false);
        ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.sesl_number_picker_spinner, (ViewGroup) seslNumberPicker, true);
        EditText editText = (EditText) seslNumberPicker.findViewById(R.id.numberpicker_input);
        this.f2555e = editText;
        editText.setLongClickable(false);
        editText.setIncludeFontPadding(false);
        editText.setAccessibilityDelegate(new x0(i11, this));
        Typeface typefaceDefaultFromStyle = Typeface.defaultFromStyle(1);
        this.C0 = typefaceDefaultFromStyle;
        Typeface typefaceCreate = Typeface.create("sec-roboto-condensed-light", 1);
        if (Build.VERSION.SDK_INT >= 34) {
            this.f2596z0 = Typeface.create(Typeface.create("sec", 0), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, false);
        } else {
            Typeface typefaceCreate2 = Typeface.create("sec-roboto-light", 1);
            this.f2596z0 = typefaceCreate2;
            if (typefaceDefaultFromStyle.equals(typefaceCreate2)) {
                if (typefaceCreate.equals(this.f2596z0)) {
                    this.f2596z0 = Typeface.create("sans-serif-thin", 1);
                } else {
                    this.f2596z0 = typefaceCreate;
                }
            }
        }
        this.A0 = Typeface.create(this.f2596z0, 0);
        Object objNewInstance = null;
        if (tm.a.T(resources.getConfiguration())) {
            this.K0 = 0.2f;
            this.M0 = 0.2f;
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
                this.f2596z0 = typefaceCreateFromFile;
                this.A0 = Typeface.create(typefaceCreateFromFile, 0);
            }
        }
        if (u()) {
            this.f2555e.setIncludeFontPadding(true);
            Typeface typeface = this.C0;
            this.f2596z0 = typeface;
            this.A0 = Typeface.create(typeface, 0);
        }
        this.f2592x0 = zn.a.J(this.f2555e);
        this.B0 = Typeface.create(this.f2596z0, 1);
        Z();
        r(this.f2661a);
        this.f2593y = new ColorDrawable(this.f2587u0);
        this.f2555e.setOnFocusChangeListener(new e0(2, this));
        this.f2555e.setOnTouchListener(new z(2, this));
        this.f2555e.setFilters(new InputFilter[]{new d1(this)});
        this.f2555e.setRawInputType(2);
        this.f2555e.setImeOptions(33554438);
        this.f2555e.setCursorVisible(false);
        zn.a.X(k9.a.K(), this.f2555e);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.M = viewConfiguration.getScaledTouchSlop();
        this.N = viewConfiguration.getScaledMinimumFlingVelocity() * 2;
        this.O = viewConfiguration.getScaledMaximumFlingVelocity() / 4;
        this.f2566k = (int) this.f2555e.getTextSize();
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(this.f2566k);
        paint.setTypeface(this.f2596z0);
        paint.setColor(this.f2579q0);
        this.f2591x = paint;
        this.L0 = paint.getAlpha() / 255.0f;
        boolean z2 = Settings.Global.getInt(this.f2661a.getContentResolver(), "bold_text", 0) != 0;
        this.f2594y0 = z2;
        if (z2) {
            paint.setFakeBoldText(true);
        }
        this.f2575o0 = new Scroller(this.f2661a, this.H0, true);
        Scroller scroller = new Scroller(this.f2661a, null, true);
        this.f2577p0 = scroller;
        this.C = scroller;
        this.E = new Scroller(this.f2661a, new PathInterpolator(0.4f, 0.0f, 0.3f, 1.0f));
        this.D = new OverScroller(this.f2661a, new DecelerateInterpolator());
        androidx.dynamicanimation.animation.q qVar = new androidx.dynamicanimation.animation.q(new androidx.dynamicanimation.animation.p());
        this.R0 = qVar;
        qVar.f1943s = new androidx.dynamicanimation.animation.r();
        qVar.e(1.0f);
        qVar.b(this.f2548a1);
        qVar.a(this.f2550b1);
        qVar.f1943s.b(7.0f);
        qVar.f1943s.a(0.99f);
        s0 twoDigitFormatter = SeslNumberPicker.getTwoDigitFormatter();
        if (twoDigitFormatter != this.f2586u) {
            this.f2586u = twoDigitFormatter;
            s();
            r0();
        }
        r0();
        ((SeslNumberPicker) this.f2662b).setVerticalScrollBarEnabled(false);
        if (((SeslNumberPicker) this.f2662b).getImportantForAccessibility() == 0) {
            ((SeslNumberPicker) this.f2662b).setImportantForAccessibility(1);
        }
        this.f2561h0 = (AudioManager) this.f2661a.getSystemService("audio");
        this.f2563i0 = new c1();
        tm.a.n0(32);
        Field fieldH = k9.c.H("SOUND_TIME_PICKER_SCROLL");
        if (fieldH != null) {
            Object objU = k9.c.u(null, fieldH);
            if (objU instanceof Integer) {
                ((Integer) objU).intValue();
            }
        }
        Field fieldH2 = k9.c.H("SOUND_TIME_PICKER_FAST");
        if (fieldH2 != null) {
            Object objU2 = k9.c.u(null, fieldH2);
            if (objU2 instanceof Integer) {
                iIntValue = ((Integer) objU2).intValue();
            } else {
                iIntValue = 0;
            }
        } else {
            iIntValue = 0;
        }
        this.f2565j0 = iIntValue;
        Field fieldH3 = k9.c.H("SOUND_TIME_PICKER_SLOW");
        if (fieldH3 != null) {
            Object objU3 = k9.c.u(null, fieldH3);
            if (objU3 instanceof Integer) {
                iIntValue2 = ((Integer) objU3).intValue();
            } else {
                iIntValue2 = 0;
            }
        } else {
            iIntValue2 = 0;
        }
        this.f2567k0 = iIntValue2;
        Context context2 = this.f2661a;
        Method methodD = k9.c.D("com.samsung.android.media.SemSoundAssistantManager", "setFastAudioOpenMode", Boolean.TYPE);
        Constructor constructorY = k9.c.y("com.samsung.android.media.SemSoundAssistantManager", Context.class);
        if (constructorY != null) {
            try {
                objNewInstance = constructorY.newInstance(context2);
            } catch (IllegalAccessException | InstantiationException | InvocationTargetException unused2) {
                Log.e("SeslSemSoundAssistantManagerReflector", "Failed to instantiate class");
            }
        }
        if (methodD != null && objNewInstance != null) {
            k9.c.m0(objNewInstance, methodD, Boolean.TRUE);
        }
        ((SeslNumberPicker) this.f2662b).setFocusableInTouchMode(false);
        ((SeslNumberPicker) this.f2662b).setDescendantFocusability(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
        ((SeslNumberPicker) this.f2662b).setDefaultFocusHighlightEnabled(false);
        this.f2553d = "";
        this.V0 = resources.getString(R.string.sesl_number_picker_invalid_value_entered);
        this.f2551c = "";
        zn.a.W(this.f2555e);
        this.X0 = (AccessibilityManager) this.f2661a.getSystemService("accessibility");
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.J0, this.K0);
        this.O0 = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setInterpolator(this.I0);
        valueAnimatorOfFloat.setDuration(200L);
        valueAnimatorOfFloat.setStartDelay(100L);
        valueAnimatorOfFloat.addUpdateListener(this.Y0);
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(this.K0, this.J0);
        this.N0 = valueAnimatorOfFloat2;
        valueAnimatorOfFloat2.setInterpolator(this.I0);
        valueAnimatorOfFloat2.setDuration(200L);
        valueAnimatorOfFloat2.addUpdateListener(this.Y0);
        ValueAnimator valueAnimatorOfObject = ValueAnimator.ofObject(new ArgbEvaluator(), Integer.valueOf(this.f2581r0), Integer.valueOf(this.f2583s0));
        this.P0 = valueAnimatorOfObject;
        valueAnimatorOfObject.setInterpolator(this.I0);
        valueAnimatorOfObject.setDuration(200L);
        valueAnimatorOfObject.addUpdateListener(this.Z0);
        ValueAnimator valueAnimatorOfObject2 = ValueAnimator.ofObject(new ArgbEvaluator(), Integer.valueOf(this.f2583s0), Integer.valueOf(this.f2581r0));
        this.Q0 = valueAnimatorOfObject2;
        valueAnimatorOfObject2.setInterpolator(this.I0);
        valueAnimatorOfObject2.setDuration(200L);
        valueAnimatorOfObject2.setStartDelay(100L);
        valueAnimatorOfObject2.addUpdateListener(this.Z0);
    }

    public static void a(e1 e1Var) {
        String str = e1Var.V0;
        Context context = e1Var.f2661a;
        e1Var.W0 = Toast.makeText(context, str, 0);
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.sesl_custom_toast_layout, (ViewGroup) null);
        ((TextView) viewInflate.findViewById(R.id.message)).setText(e1Var.V0);
        e1Var.W0.setView(viewInflate);
    }

    /* JADX WARN: Code duplicated, block: B:36:0x013a  */
    public final void A(Canvas canvas) {
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) this.f2662b;
        int right = seslNumberPicker.getRight();
        int left = seslNumberPicker.getLeft();
        int bottom = seslNumberPicker.getBottom();
        float f10 = (right - left) / 2.0f;
        float f11 = this.B - this.f2595z;
        ColorDrawable colorDrawable = this.f2593y;
        int i6 = 0;
        if (colorDrawable != null && this.S == 0) {
            int i10 = this.f2549b0;
            if (i10 == 1) {
                colorDrawable.setState(seslNumberPicker.getDrawableState());
                colorDrawable.setBounds(0, 0, right, this.W);
                colorDrawable.draw(canvas);
            } else if (i10 == 2) {
                colorDrawable.setState(seslNumberPicker.getDrawableState());
                colorDrawable.setBounds(0, this.W, right, this.X);
                colorDrawable.draw(canvas);
            } else if (i10 == 3) {
                colorDrawable.setState(seslNumberPicker.getDrawableState());
                colorDrawable.setBounds(0, this.X, right, bottom);
                colorDrawable.draw(canvas);
            }
        }
        while (true) {
            int[] iArr = this.w;
            if (i6 >= iArr.length) {
                return;
            }
            String string = (String) this.f2588v.get(iArr[i6]);
            if (string != null && !string.isEmpty() && !this.f2551c.isEmpty()) {
                StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(string);
                sbO.append(this.f2551c);
                string = sbO.toString();
            }
            float f12 = this.M0;
            float f13 = this.K0;
            if (f12 < f13) {
                f12 = f13;
            }
            Paint paint = this.f2591x;
            int iDescent = (int) ((((paint.descent() - paint.ascent()) / 2.0f) + f11) - paint.descent());
            int i11 = this.W;
            int i12 = this.A;
            float f14 = i11 - i12;
            float f15 = this.L0;
            if (f11 >= f14) {
                int i13 = this.X;
                if (f11 > i12 + i13) {
                    canvas.save();
                    paint.setAlpha((int) (f12 * 255.0f * f15));
                    paint.setTypeface(this.A0);
                    canvas.drawText(string, f10, iDescent, paint);
                    canvas.restore();
                } else if (f11 <= (i11 + i13) / 2.0f) {
                    canvas.save();
                    canvas.clipRect(0, this.W, right, this.X);
                    paint.setColor(this.f2579q0);
                    paint.setTypeface(this.f2596z0);
                    float f16 = iDescent;
                    canvas.drawText(string, f10, f16, paint);
                    canvas.restore();
                    canvas.save();
                    canvas.clipRect(0, 0, right, this.W);
                    paint.setTypeface(this.A0);
                    paint.setAlpha((int) (f12 * 255.0f * f15));
                    canvas.drawText(string, f10, f16, paint);
                    canvas.restore();
                } else {
                    canvas.save();
                    canvas.clipRect(0, this.W, right, this.X);
                    paint.setTypeface(this.f2596z0);
                    paint.setColor(this.f2579q0);
                    float f17 = iDescent;
                    canvas.drawText(string, f10, f17, paint);
                    canvas.restore();
                    canvas.save();
                    canvas.clipRect(0, this.X, right, bottom);
                    paint.setAlpha((int) (f12 * 255.0f * f15));
                    paint.setTypeface(this.A0);
                    canvas.drawText(string, f10, f17, paint);
                    canvas.restore();
                }
            } else {
                canvas.save();
                paint.setAlpha((int) (f12 * 255.0f * f15));
                paint.setTypeface(this.A0);
                canvas.drawText(string, f10, iDescent, paint);
                canvas.restore();
            }
            f11 += this.f2595z;
            i6++;
        }
    }

    public final void B(boolean z2) {
        b1 b1Var;
        b1 b1Var2;
        AccessibilityManager accessibilityManager = this.X0;
        if (z2) {
            if (this.f2559g0) {
                this.f2549b0 = -1;
                EditText editText = this.f2555e;
                if (editText.getVisibility() == 0) {
                    editText.requestFocus();
                }
            } else {
                this.f2549b0 = 1;
                if (!this.P && this.f2574o == this.f2570m) {
                    this.f2549b0 = 2;
                }
            }
            if (accessibilityManager.isEnabled() && (b1Var = (b1) n()) != null) {
                if (this.f2559g0) {
                    this.f2549b0 = 2;
                }
                b1Var.performAction(this.f2549b0, 64, null);
            }
        } else {
            if (accessibilityManager.isEnabled() && (b1Var2 = (b1) n()) != null) {
                if (this.f2559g0) {
                    this.f2549b0 = 2;
                }
                b1Var2.performAction(this.f2549b0, 128, null);
            }
            this.f2549b0 = -1;
            this.Y = Integer.MIN_VALUE;
        }
        ((SeslNumberPicker) this.f2662b).invalidate();
    }

    public final boolean C(MotionEvent motionEvent) {
        if (((SeslNumberPicker) this.f2662b).isEnabled() && !this.f2559g0 && !this.f2571m0 && (motionEvent.getSource() & 2) != 0 && motionEvent.getAction() == 8) {
            float axisValue = motionEvent.getAxisValue(9);
            if (axisValue != 0.0f) {
                o0(false);
                c(axisValue < 0.0f);
                o0(true);
                return true;
            }
        }
        return false;
    }

    public final void D(AccessibilityEvent accessibilityEvent) {
        accessibilityEvent.setClassName(NumberPicker.class.getName());
        accessibilityEvent.setScrollable(true);
        accessibilityEvent.setScrollY((this.f2570m + this.f2574o) * this.f2595z);
        accessibilityEvent.setMaxScrollY((this.f2572n - this.f2570m) * this.f2595z);
    }

    public final boolean E(MotionEvent motionEvent) {
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) this.f2662b;
        if (!seslNumberPicker.isEnabled() || this.f2559g0 || this.f2571m0 || motionEvent.getActionMasked() != 0) {
            return false;
        }
        P();
        this.f2555e.setVisibility(4);
        float y2 = motionEvent.getY();
        this.J = y2;
        this.K = y2;
        motionEvent.getEventTime();
        this.T = false;
        this.U = false;
        this.V = false;
        this.G0 = false;
        float f10 = this.J;
        float f11 = this.W;
        s1 s1Var = this.f2554d0;
        int i6 = 1;
        if (f10 < f11) {
            o0(false);
            if (this.S == 0) {
                s1Var.a(2);
            }
        } else if (f10 > this.X) {
            o0(false);
            if (this.S == 0) {
                s1Var.a(1);
            }
        }
        seslNumberPicker.getParent().requestDisallowInterceptTouchEvent(true);
        boolean zIsFinished = this.C.isFinished();
        Scroller scroller = this.E;
        if (zIsFinished) {
            androidx.dynamicanimation.animation.q qVar = this.R0;
            if (qVar.f1930f) {
                OverScroller overScroller = this.D;
                overScroller.forceFinished(true);
                scroller.forceFinished(true);
                qVar.c();
                this.S0 = false;
                if (this.S == 2) {
                    overScroller.abortAnimation();
                    scroller.abortAnimation();
                }
                I(0);
            } else if (scroller.isFinished()) {
                float f12 = this.J;
                if (f12 < this.W) {
                    if (this.f2576p != 1) {
                        O();
                    }
                } else if (f12 <= this.X) {
                    this.V = true;
                    if (this.f2576p != 1) {
                        O();
                    } else {
                        y0 y0Var = this.I;
                        if (y0Var == null) {
                            this.I = new y0(this, i6);
                        } else {
                            seslNumberPicker.removeCallbacks(y0Var);
                        }
                        seslNumberPicker.postDelayed(this.I, ViewConfiguration.getLongPressTimeout());
                    }
                } else if (this.f2576p != 1) {
                    O();
                }
            } else {
                this.C.forceFinished(true);
                scroller.forceFinished(true);
            }
        } else {
            this.C.forceFinished(true);
            scroller.forceFinished(true);
            if (this.S == 2) {
                this.C.abortAnimation();
                scroller.abortAnimation();
            }
            I(0);
        }
        return true;
    }

    public final void F(boolean z2) {
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) this.f2662b;
        int measuredWidth = seslNumberPicker.getMeasuredWidth();
        int measuredHeight = seslNumberPicker.getMeasuredHeight();
        EditText editText = this.f2555e;
        int measuredWidth2 = editText.getMeasuredWidth();
        int iMax = Math.max(editText.getMeasuredHeight(), (int) Math.floor(measuredHeight * this.D0));
        this.E0 = iMax;
        int i6 = 2;
        int i10 = (measuredWidth - measuredWidth2) / 2;
        int i11 = (measuredHeight - iMax) / 2;
        int i12 = iMax + i11;
        editText.layout(i10, i11, measuredWidth2 + i10, i12);
        if (z2) {
            if (this.f2571m0) {
                if (!w(this.C)) {
                    w(this.E);
                }
                p0();
            } else {
                s();
            }
            int bottom = this.f2566k + ((int) ((((seslNumberPicker.getBottom() - seslNumberPicker.getTop()) - (this.f2566k * 3)) / 3) + 0.5f));
            this.f2595z = bottom;
            int height = this.E0;
            if (height > bottom || this.f2556e0) {
                height = seslNumberPicker.getHeight() / 3;
            }
            this.F0 = height;
            int top = ((this.E0 / 2) + editText.getTop()) - this.f2595z;
            this.A = top;
            this.B = top;
            Paint paint = this.f2591x;
            ((SeslNumberPicker.CustomEditText) editText).f2487h = ((int) (((paint.descent() - paint.ascent()) / 2.0f) - paint.descent())) - (editText.getBaseline() - (this.E0 / 2));
            if (this.f2573n0) {
                int i13 = 0;
                if (!this.f2559g0 && (this.f2556e0 || this.P || this.f2574o - this.f2570m != 0)) {
                    ValueAnimator valueAnimator = this.O0;
                    if (valueAnimator.isStarted()) {
                        valueAnimator.cancel();
                    }
                    ValueAnimator valueAnimator2 = this.N0;
                    if (valueAnimator2.isStarted()) {
                        valueAnimator2.cancel();
                    }
                    ValueAnimator valueAnimator3 = this.P0;
                    if (valueAnimator3.isStarted()) {
                        valueAnimator3.cancel();
                    }
                    ValueAnimator valueAnimator4 = this.Q0;
                    if (valueAnimator4.isStarted()) {
                        valueAnimator4.cancel();
                    }
                    seslNumberPicker.post(new n1(i13, i6, this));
                }
                this.f2573n0 = false;
            }
            if (this.E0 <= this.f2595z) {
                this.W = i11;
                this.X = i12;
            } else {
                int i14 = this.F0;
                this.W = i14;
                this.X = i14 * 2;
            }
        }
    }

    public final void G(int i6, int i10) {
        int iV = v(i6, this.f2562i);
        int iV2 = v(i10, this.f2558g);
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) this.f2662b;
        seslNumberPicker.b(iV, iV2);
        int measuredWidth = seslNumberPicker.getMeasuredWidth();
        int i11 = this.f2560h;
        if (i11 != -1) {
            measuredWidth = View.resolveSizeAndState(Math.max(i11, measuredWidth), i6, 0);
        }
        int measuredHeight = seslNumberPicker.getMeasuredHeight();
        int i12 = this.f2557f;
        if (i12 != -1) {
            measuredHeight = View.resolveSizeAndState(Math.max(i12, measuredHeight), i10, 0);
        }
        seslNumberPicker.a(measuredWidth, measuredHeight);
    }

    public final void H(AccessibilityEvent accessibilityEvent) {
        List<CharSequence> text = accessibilityEvent.getText();
        b1 b1Var = (b1) n();
        int i6 = b1.f2520e;
        text.add(b1Var.c(true));
    }

    public final void I(int i6) {
        if (this.S == i6) {
            return;
        }
        this.S = i6;
    }

    public final boolean J(MotionEvent motionEvent) {
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) this.f2662b;
        if (!seslNumberPicker.isEnabled() || this.f2559g0 || this.f2571m0) {
            return false;
        }
        if (this.L == null) {
            this.L = VelocityTracker.obtain();
        }
        this.L.addMovement(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        int i6 = this.M;
        if (actionMasked == 1) {
            y0 y0Var = this.I;
            if (y0Var != null) {
                seslNumberPicker.removeCallbacks(y0Var);
            }
            y0 y0Var2 = this.H;
            if (y0Var2 != null) {
                seslNumberPicker.removeCallbacks(y0Var2);
            }
            if (!this.U) {
                s1 s1Var = this.f2554d0;
                s1Var.c();
                VelocityTracker velocityTracker = this.L;
                velocityTracker.computeCurrentVelocity(1000, this.O);
                int yVelocity = (int) velocityTracker.getYVelocity();
                int y2 = (int) motionEvent.getY();
                int iAbs = (int) Math.abs(y2 - this.J);
                if (!this.f0 && this.T) {
                    l(0);
                    o0(true);
                    I(0);
                } else if (Math.abs(yVelocity) <= this.N || Math.abs(yVelocity) <= this.U0) {
                    if (iAbs > i6) {
                        if (this.f2569l0) {
                            n0();
                            this.f2569l0 = false;
                        }
                        l(iAbs);
                        o0(true);
                    } else if (this.V) {
                        this.V = false;
                        if (this.f0) {
                            n0();
                        }
                    } else {
                        if (y2 > this.X) {
                            c(true);
                            s1Var.b(1);
                        } else if (y2 < this.W) {
                            c(false);
                            s1Var.b(2);
                        } else {
                            l(iAbs);
                        }
                        o0(true);
                    }
                    this.G0 = false;
                    I(0);
                } else if (iAbs > i6 || !this.V) {
                    boolean z2 = this.P;
                    if (!z2 && yVelocity > 0 && this.f2574o == this.f2570m) {
                        o0(true);
                    } else if (z2 || yVelocity >= 0 || this.f2574o != this.f2572n) {
                        this.F = 0;
                        Math.abs(yVelocity);
                        this.G = this.B;
                        androidx.dynamicanimation.animation.q qVar = this.R0;
                        qVar.f1925a = yVelocity;
                        OverScroller overScroller = this.D;
                        overScroller.forceFinished(true);
                        overScroller.fling(0, this.B, 0, yVelocity, 0, 0, Integer.MIN_VALUE, Integer.MAX_VALUE);
                        int iRound = Math.round((overScroller.getFinalY() + this.B) / this.f2595z);
                        int i10 = this.f2595z;
                        int i11 = this.A;
                        int i12 = (iRound * i10) + i11;
                        int iMax = yVelocity > 0 ? Math.max(i12, i10 + i11) : Math.min(i12, (-i10) + i11);
                        qVar.g(this.B);
                        this.S0 = true;
                        qVar.k(iMax);
                        seslNumberPicker.invalidate();
                    } else {
                        o0(true);
                    }
                    I(2);
                } else {
                    this.V = false;
                    if (this.f0) {
                        n0();
                    }
                    I(0);
                }
                this.L.recycle();
                this.L = null;
            }
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                l(0);
                o0(true);
                I(0);
            }
        } else if (!this.T) {
            float y10 = motionEvent.getY();
            if (this.S == 1) {
                Q((int) (y10 - this.K));
                seslNumberPicker.invalidate();
            } else if (((int) Math.abs(y10 - this.J)) > i6) {
                P();
                o0(false);
                I(1);
            }
            this.K = y10;
        }
        return true;
    }

    public final void K(boolean z2) {
        InputMethodManager inputMethodManager;
        LinearLayout linearLayout = this.f2662b;
        int i6 = 0;
        EditText editText = this.f2555e;
        if (z2 && this.f2559g0 && editText.isFocused()) {
            ((SeslNumberPicker) linearLayout).postDelayed(new y0(this, i6), 20L);
        } else if (z2 && this.f2559g0 && !editText.isFocused() && (inputMethodManager = (InputMethodManager) this.f2661a.getSystemService("input_method")) != null && inputMethodManager.isActive(editText)) {
            inputMethodManager.hideSoftInputFromWindow(((SeslNumberPicker) linearLayout).getWindowToken(), 0);
        }
        if (!this.f2571m0) {
            if (!this.C.isFinished()) {
                this.C.forceFinished(true);
            }
            Scroller scroller = this.E;
            if (!scroller.isFinished()) {
                scroller.forceFinished(true);
            }
            OverScroller overScroller = this.D;
            if (!overScroller.isFinished()) {
                overScroller.forceFinished(true);
            }
            androidx.dynamicanimation.animation.q qVar = this.R0;
            if (qVar.f1930f) {
                qVar.c();
                this.S0 = false;
            }
            l(0);
        }
        this.f2592x0 = zn.a.J(editText);
        Paint paint = this.f2591x;
        paint.setTextSize(this.f2566k);
        paint.setTypeface(this.f2596z0);
        Z();
    }

    public final void L() {
        boolean z2 = false;
        if (this.f2556e0 && this.f2574o != this.f2572n) {
            z2 = true;
        }
        c(z2);
    }

    public final void M() {
        this.T = true;
        if (this.f0) {
            this.f2569l0 = true;
        }
    }

    public final void N() {
        this.f2561h0.playSoundEffect(this.T0 > 1000.0f ? this.f2565j0 : this.f2567k0);
        c1 c1Var = this.f2563i0;
        if (c1Var.f2533h) {
            return;
        }
        ((SeslNumberPicker) this.f2662b).performHapticFeedback(50056);
        c1Var.f2533h = true;
    }

    public final void O() {
        y0 y0Var = this.H;
        LinearLayout linearLayout = this.f2662b;
        if (y0Var == null) {
            this.H = new y0(this, 2);
        } else {
            ((SeslNumberPicker) linearLayout).removeCallbacks(y0Var);
        }
        ((SeslNumberPicker) linearLayout).postDelayed(this.H, ViewConfiguration.getLongPressTimeout());
    }

    public final void P() {
        y0 y0Var = this.H;
        LinearLayout linearLayout = this.f2662b;
        if (y0Var != null) {
            ((SeslNumberPicker) linearLayout).removeCallbacks(y0Var);
        }
        y0 y0Var2 = this.I;
        if (y0Var2 != null) {
            ((SeslNumberPicker) linearLayout).removeCallbacks(y0Var2);
        }
        this.f2554d0.c();
    }

    public final void Q(int i6) {
        if (i6 == 0 || this.f2595z <= 0) {
            return;
        }
        boolean z2 = this.P;
        androidx.dynamicanimation.animation.q qVar = this.R0;
        OverScroller overScroller = this.D;
        Scroller scroller = this.E;
        LinearLayout linearLayout = this.f2662b;
        int[] iArr = this.w;
        if (!z2) {
            int i10 = this.B;
            int i11 = i10 + i6;
            int i12 = this.A;
            if (i11 > i12 && iArr[2] <= this.f2570m) {
                i6 = i12 - i10;
                this.C.abortAnimation();
                scroller.abortAnimation();
                overScroller.abortAnimation();
                qVar.c();
                this.S0 = false;
                if (this.f2556e0 && this.K > ((SeslNumberPicker) linearLayout).getBottom()) {
                    this.T = true;
                    return;
                }
            }
        }
        if (!this.P) {
            int i13 = this.B;
            int i14 = i13 + i6;
            int i15 = this.A;
            if (i14 < i15 && iArr[2] >= this.f2572n) {
                i6 = i15 - i13;
                this.C.abortAnimation();
                scroller.abortAnimation();
                overScroller.abortAnimation();
                qVar.c();
                this.S0 = false;
                if (this.f2556e0 && this.K < ((SeslNumberPicker) linearLayout).getTop()) {
                    this.T = true;
                    return;
                }
            }
        }
        this.B += i6;
        while (true) {
            int i16 = this.B;
            if (i16 - this.A < this.F0) {
                break;
            }
            this.B = i16 - this.f2595z;
            System.arraycopy(iArr, 0, iArr, 1, iArr.length - 1);
            int i17 = iArr[1] - 1;
            if (this.P && i17 < this.f2570m) {
                i17 = this.f2572n;
            }
            iArr[0] = i17;
            k(i17);
            N();
            if (!this.f2571m0) {
                k0(iArr[2], true);
                this.G0 = true;
            } else if (this.f2576p != 1 && this.f2578q) {
                s();
            }
            if (!this.P && iArr[2] <= this.f2570m) {
                this.B = this.A;
            }
        }
        while (true) {
            int i18 = this.B;
            if (i18 - this.A > (-this.F0)) {
                return;
            }
            this.B = i18 + this.f2595z;
            System.arraycopy(iArr, 1, iArr, 0, iArr.length - 1);
            int i19 = iArr[iArr.length - 2] + 1;
            if (this.P && i19 > this.f2572n) {
                i19 = this.f2570m;
            }
            iArr[iArr.length - 1] = i19;
            k(i19);
            N();
            if (!this.f2571m0) {
                k0(iArr[2], true);
                this.G0 = true;
            } else if (this.f2576p != 1 && this.f2578q) {
                s();
            }
            if (!this.P && iArr[2] >= this.f2572n) {
                this.B = this.A;
            }
        }
    }

    public final void R() {
        this.f2556e0 = true;
        int dimensionPixelSize = this.f2661a.getResources().getDimensionPixelSize(R.dimen.sesl_time_picker_spinner_am_pm_text_size);
        this.f2566k = dimensionPixelSize;
        this.f2591x.setTextSize(dimensionPixelSize);
        float f10 = this.f2566k;
        EditText editText = this.f2555e;
        editText.setTextSize(0, f10);
        if (this.f0) {
            if (this.f2559g0) {
                W(false);
            }
            editText.setAccessibilityDelegate(null);
            this.f0 = false;
        }
    }

    public final void S(int i6) {
        this.f2555e.setTextColor(i6);
        r(this.f2661a);
        this.f2591x.setColor(this.f2579q0);
        this.P0.setIntValues(this.f2581r0, this.f2583s0);
        this.Q0.setIntValues(this.f2583s0, this.f2581r0);
        ((SeslNumberPicker) this.f2662b).invalidate();
    }

    public final void T(int i6) {
        this.f2590w0 = true;
        this.f2585t0 = i6;
        r(this.f2661a);
        this.P0.setIntValues(this.f2581r0, this.f2583s0);
        this.Q0.setIntValues(this.f2583s0, this.f2581r0);
        ((SeslNumberPicker) this.f2662b).invalidate();
    }

    public final void U(int i6) {
        if (i6 == -1) {
            this.f2551c = "";
        }
        Context context = this.f2661a;
        switch (i6) {
            case 997:
                this.f2551c = context.getResources().getString(R.string.sesl_date_picker_day);
                break;
            case 998:
                this.f2551c = context.getResources().getString(R.string.sesl_date_picker_month);
                break;
            case 999:
                this.f2551c = context.getResources().getString(R.string.sesl_date_picker_year);
                break;
        }
    }

    public final void V(String[] strArr) {
        if (this.f2568l == strArr) {
            return;
        }
        this.f2568l = strArr;
        EditText editText = this.f2555e;
        if (strArr != null) {
            editText.setRawInputType(524289);
        } else {
            editText.setRawInputType(2);
        }
        r0();
        s();
        q0();
    }

    public final void W(boolean z2) {
        b1 b1Var;
        if (!this.f0 || this.f2559g0 == z2) {
            return;
        }
        this.f2559g0 = z2;
        EditText editText = this.f2555e;
        LinearLayout linearLayout = this.f2662b;
        if (z2) {
            q0();
            P();
            if (!this.f2571m0) {
                this.B = this.A;
                this.C.abortAnimation();
                this.D.abortAnimation();
                this.S0 = false;
                this.R0.c();
                I(0);
            }
            ((SeslNumberPicker) linearLayout).setDescendantFocusability(262144);
            r0();
            editText.setVisibility(0);
            if (this.X0.isEnabled() && (b1Var = (b1) n()) != null) {
                b1Var.performAction(2, 128, null);
            }
        } else {
            int i6 = this.f2576p;
            if (i6 != 1 && this.f2578q && this.f2574o % i6 != 0) {
                b(false);
            }
            ValueAnimator valueAnimator = this.O0;
            if (valueAnimator.isRunning()) {
                valueAnimator.cancel();
            }
            ValueAnimator valueAnimator2 = this.N0;
            if (valueAnimator2.isRunning()) {
                valueAnimator2.cancel();
            }
            ValueAnimator valueAnimator3 = this.P0;
            if (valueAnimator3.isRunning()) {
                valueAnimator3.cancel();
            }
            ValueAnimator valueAnimator4 = this.Q0;
            if (valueAnimator4.isRunning()) {
                valueAnimator4.cancel();
            }
            this.f2579q0 = this.f2581r0;
            this.M0 = this.K0;
            editText.setVisibility(4);
            ((SeslNumberPicker) linearLayout).setDescendantFocusability(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
        }
        this.f2549b0 = -1;
        ((SeslNumberPicker) linearLayout).invalidate();
        t0 t0Var = this.f2584t;
        if (t0Var != null) {
            t0Var.a(this.f2559g0);
        }
    }

    public final void X(boolean z2) {
        this.f2555e.setEnabled(z2);
        if (z2 || this.S == 0) {
            return;
        }
        p0();
        I(0);
    }

    public final void Y(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.V0 = str;
    }

    public final void Z() {
        boolean z2 = this.f2592x0;
        EditText editText = this.f2555e;
        if (z2) {
            editText.setTypeface(this.B0);
        } else {
            editText.setTypeface(this.f2596z0);
        }
    }

    public final void a0(int i6) {
        EditText editText = this.f2555e;
        editText.setFilters(new InputFilter[]{editText.getFilters()[0], new InputFilter.LengthFilter(i6)});
    }

    public final void b(boolean z2) {
        int i6;
        int i10;
        int i11 = this.f2576p;
        if (i11 == 1) {
            return;
        }
        this.f2578q = z2;
        if (z2 && (i10 = (i6 = this.f2574o) % i11) != 0) {
            int i12 = i6 - i10;
            if (i10 > i11 / 2) {
                i12 += i11;
            }
            k0(i12, true);
        }
        s();
        ((SeslNumberPicker) this.f2662b).invalidate();
    }

    public final void b0(int i6) {
        if (this.f2572n == i6) {
            return;
        }
        if (i6 < 0) {
            throw new IllegalArgumentException("maxValue must be >= 0");
        }
        boolean z2 = this.P;
        int i10 = this.f2576p;
        if (i10 == 1 || ((z2 ? 1 : 0) + i6) % i10 == 0) {
            this.f2572n = i6;
            if (i6 < this.f2574o) {
                this.f2574o = i6;
            }
            s0();
            s();
            r0();
            q0();
            ((SeslNumberPicker) this.f2662b).invalidate();
        }
    }

    public final void c(boolean z2) {
        this.f2555e.setVisibility(4);
        if (!w(this.C)) {
            w(this.E);
        }
        this.F = 0;
        if (z2) {
            this.C.startScroll(0, 0, 0, -this.f2595z, 500);
        } else {
            this.C.startScroll(0, 0, 0, this.f2595z, 500);
        }
        ((SeslNumberPicker) this.f2662b).invalidate();
    }

    public final void c0(int i6) {
        if (this.f2570m == i6) {
            return;
        }
        if (i6 < 0) {
            throw new IllegalArgumentException("minValue must be >= 0");
        }
        int i10 = this.f2576p;
        if (i10 == 1 || i6 % i10 == 0) {
            this.f2570m = i6;
            if (i6 > this.f2574o) {
                this.f2574o = i6;
            }
            s0();
            s();
            r0();
            q0();
            ((SeslNumberPicker) this.f2662b).invalidate();
        }
    }

    public final void d() {
        if (this.S0) {
            return;
        }
        Scroller scroller = this.C;
        if (scroller.isFinished()) {
            scroller = this.E;
            if (scroller.isFinished()) {
                return;
            }
        }
        scroller.computeScrollOffset();
        int currY = scroller.getCurrY();
        if (this.F == 0) {
            this.F = scroller.getStartY();
        }
        Q(currY - this.F);
        this.F = currY;
        if (!scroller.isFinished()) {
            ((SeslNumberPicker) this.f2662b).invalidate();
            return;
        }
        if (scroller == this.C) {
            if (!l(0)) {
                r0();
            }
            I(0);
        } else if (this.S != 1) {
            r0();
        }
    }

    public final void d0() {
        EditText editText = this.f2555e;
        editText.setImeOptions(MediaHttpDownloader.MAXIMUM_CHUNK_SIZE);
        editText.setPrivateImeOptions("inputType=month_edittext");
        editText.setText("");
    }

    public final int e() {
        return ((SeslNumberPicker) this.f2662b).getHeight();
    }

    public final void e0(int i6) {
        Paint paint = this.f2591x;
        if (paint.getFlags() != i6) {
            paint.setFlags(i6);
            this.f2555e.setPaintFlags(i6);
            q0();
        }
    }

    public final int f() {
        return ((this.f2572n - this.f2570m) + 1) * this.f2595z;
    }

    public final void f0(String str) {
        this.f2553d = str;
        ((SeslNumberPicker.CustomEditText) this.f2555e).f2486e = str;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0020  */
    public final boolean g(MotionEvent motionEvent) {
        int i6;
        int i10;
        if (!this.X0.isEnabled()) {
            return false;
        }
        int y2 = (int) motionEvent.getY();
        if (this.f2559g0) {
            i6 = 2;
        } else if (y2 <= this.W) {
            i6 = 1;
        } else if (this.X <= y2) {
            i6 = 3;
        } else {
            i6 = 2;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 7 || actionMasked == 9) {
            int i11 = this.Y;
            if (i11 != i6) {
                this.Y = i6;
                b1 b1Var = (b1) n();
                b1Var.h(i6, 128);
                b1Var.h(i11, 256);
            }
            return i6 != Integer.MIN_VALUE;
        }
        if (actionMasked != 10 || (i10 = this.Y) == Integer.MIN_VALUE) {
            return false;
        }
        if (i10 != Integer.MIN_VALUE) {
            this.Y = Integer.MIN_VALUE;
            b1 b1Var2 = (b1) n();
            b1Var2.h(Integer.MIN_VALUE, 128);
            b1Var2.h(i10, 256);
        }
        return true;
    }

    public final void g0(Typeface typeface) {
        this.f2589v0 = true;
        this.A0 = typeface;
        this.f2591x.setTypeface(this.f2596z0);
        this.B0 = Typeface.create(this.f2596z0, 1);
        Z();
        q0();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:64:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:70:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:72:0x00c0 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:73:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:75:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:77:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:79:0x00dc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:81:0x00df  */
    /* JADX WARN: Code duplicated, block: B:87:0x00f6  */
    public final boolean h(KeyEvent keyEvent) {
        int i6;
        int action = keyEvent.getAction();
        int keyCode = keyEvent.getKeyCode();
        if (keyCode != 66 && keyCode != 160) {
            LinearLayout linearLayout = this.f2662b;
            switch (keyCode) {
                case 19:
                case 20:
                    if (this.f2559g0) {
                        return false;
                    }
                    if (action == 0) {
                        if (keyCode == 20) {
                            int i10 = this.f2549b0;
                            if (i10 == 1) {
                                this.f2549b0 = 2;
                                ((SeslNumberPicker) linearLayout).invalidate();
                                return true;
                            }
                            if (i10 == 2) {
                                if (!this.P && this.f2574o == this.f2572n) {
                                    return false;
                                }
                                this.f2549b0 = 3;
                                ((SeslNumberPicker) linearLayout).invalidate();
                                return true;
                            }
                        } else if (keyCode == 19) {
                            int i11 = this.f2549b0;
                            if (i11 == 2) {
                                if (!this.P && this.f2574o == this.f2570m) {
                                    return false;
                                }
                                this.f2549b0 = 1;
                                ((SeslNumberPicker) linearLayout).invalidate();
                                return true;
                            }
                            if (i11 == 3) {
                                this.f2549b0 = 2;
                                ((SeslNumberPicker) linearLayout).invalidate();
                                return true;
                            }
                        }
                    } else if (action == 1 && this.X0.isEnabled()) {
                        b1 b1Var = (b1) n();
                        if (b1Var != null) {
                            b1Var.performAction(this.f2549b0, 64, null);
                        }
                        return true;
                    }
                    break;
                case 21:
                case 22:
                    if (action == 0) {
                        if (keyCode == 21) {
                            View viewFocusSearch = ((SeslNumberPicker) linearLayout).focusSearch(17);
                            if (viewFocusSearch != null) {
                                viewFocusSearch.requestFocus(17);
                            }
                            return true;
                        }
                        if (keyCode == 22) {
                            View viewFocusSearch2 = ((SeslNumberPicker) linearLayout).focusSearch(66);
                            if (viewFocusSearch2 != null) {
                                viewFocusSearch2.requestFocus(66);
                            }
                            return true;
                        }
                    }
                    break;
                case 23:
                    if (this.f2559g0) {
                        return false;
                    }
                    if (this.f2549b0 == 2) {
                        if (!this.f0) {
                            return false;
                        }
                        EditText editText = this.f2555e;
                        editText.setVisibility(0);
                        editText.requestFocus();
                        n0();
                        P();
                        return true;
                    }
                    if (this.C.isFinished()) {
                        i6 = this.f2549b0;
                        if (i6 != 1) {
                            o0(false);
                            c(false);
                            if (!this.P) {
                                this.f2549b0 = 2;
                            }
                            o0(true);
                        } else if (i6 == 3) {
                            o0(false);
                            c(true);
                            if (!this.P) {
                                this.f2549b0 = 2;
                            }
                            o0(true);
                        }
                    }
                    break;
            }
        } else if (this.f2559g0 && action == 1) {
            if (this.f2549b0 == 2) {
                if (!this.f0) {
                    return false;
                }
                EditText editText2 = this.f2555e;
                editText2.setVisibility(0);
                editText2.requestFocus();
                n0();
                P();
                return true;
            }
            if (this.C.isFinished()) {
                i6 = this.f2549b0;
                if (i6 != 1) {
                    o0(false);
                    c(false);
                    if (!this.P && this.f2574o == this.f2570m + 1) {
                        this.f2549b0 = 2;
                    }
                    o0(true);
                } else if (i6 == 3) {
                    o0(false);
                    c(true);
                    if (!this.P && this.f2574o == this.f2572n - 1) {
                        this.f2549b0 = 2;
                    }
                    o0(true);
                }
            }
        }
        return false;
    }

    public final void h0(float f10) {
        int iApplyDimension = (int) TypedValue.applyDimension(1, f10, this.f2661a.getResources().getDisplayMetrics());
        this.f2566k = iApplyDimension;
        this.f2591x.setTextSize(iApplyDimension);
        this.f2555e.setTextSize(0, this.f2566k);
        q0();
    }

    public final void i(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1 || actionMasked == 3) {
            P();
        }
    }

    public final void i0(Typeface typeface) {
        this.f2589v0 = true;
        this.f2596z0 = typeface;
        this.A0 = Typeface.create(typeface, 0);
        this.f2591x.setTypeface(this.f2596z0);
        this.B0 = Typeface.create(this.f2596z0, 1);
        Z();
        q0();
    }

    public final void j(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1 || actionMasked == 3) {
            P();
        }
    }

    public final void j0(int i6) {
        if (!this.C.isFinished() || this.R0.f1930f) {
            p0();
        }
        k0(i6, false);
    }

    public final void k(int i6) {
        String strM;
        SparseArray sparseArray = this.f2588v;
        if (((String) sparseArray.get(i6)) != null) {
            return;
        }
        int i10 = this.f2570m;
        if (i6 < i10 || i6 > this.f2572n) {
            strM = "";
        } else {
            String[] strArr = this.f2568l;
            strM = strArr != null ? strArr[i6 - i10] : m(i6);
        }
        sparseArray.put(i6, strM);
    }

    public final void k0(int i6, boolean z2) {
        int i10;
        int i11 = this.f2574o;
        LinearLayout linearLayout = this.f2662b;
        if (i11 == i6) {
            if (u()) {
                r0();
                ((SeslNumberPicker) linearLayout).invalidate();
                return;
            }
            return;
        }
        int iQ = this.P ? q(i6) : Math.min(Math.max(i6, this.f2570m), this.f2572n);
        int i12 = this.f2574o;
        this.f2574o = iQ;
        r0();
        AccessibilityManager accessibilityManager = this.X0;
        if (z2) {
            if (accessibilityManager.isEnabled() && !this.f2571m0) {
                int iQ2 = q(this.f2574o);
                if (iQ2 <= this.f2572n) {
                    String[] strArr = this.f2568l;
                    if (strArr == null) {
                        m(iQ2);
                    } else {
                        String str = strArr[iQ2 - this.f2570m];
                    }
                }
                ((SeslNumberPicker) linearLayout).sendAccessibilityEvent(4);
                b1 b1Var = (b1) n();
                if (!this.f0 && b1Var != null) {
                    b1Var.performAction(2, 64, null);
                }
                if (b1Var != null && !this.P && ((i10 = this.f2574o) == this.f2572n || i10 == this.f2570m)) {
                    b1Var.h(2, 8);
                }
            }
            v0 v0Var = this.f2582s;
            if (v0Var != null) {
                v0Var.b((SeslNumberPicker) linearLayout, i12, this.f2574o);
            }
        }
        s();
        ((SeslNumberPicker) linearLayout).invalidate();
        if (!accessibilityManager.isEnabled() || ((SeslNumberPicker) linearLayout).getParent() == null) {
            return;
        }
        ((SeslNumberPicker) linearLayout).getParent().notifySubtreeAccessibilityStateChanged((SeslNumberPicker) linearLayout, (SeslNumberPicker) linearLayout, 1);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0020  */
    /* JADX WARN: Code duplicated, block: B:16:0x002a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:17:0x002c A[PHI: r1
      0x002c: PHI (r1v4 int) = (r1v3 int), (r1v7 int) binds: [B:16:0x002a, B:12:0x001d] A[DONT_GENERATE, DONT_INLINE]] */
    public final boolean l(int i6) {
        int iAbs;
        int i10;
        int i11 = this.A;
        if (i11 == Integer.MIN_VALUE) {
            return false;
        }
        int i12 = i11 - this.B;
        if (i12 == 0) {
            this.G0 = false;
            return false;
        }
        this.F = 0;
        if (this.G0 || i6 == 0) {
            iAbs = Math.abs(i12);
            i10 = this.f2595z;
            if (iAbs > i10 / 2) {
                if (i12 > 0) {
                    i10 = -i10;
                }
                i12 += i10;
            }
        } else {
            int iAbs2 = Math.abs(i6);
            i10 = this.f2595z;
            if (iAbs2 < i10) {
                if (i12 > 0) {
                    i10 = -i10;
                }
                i12 += i10;
            } else {
                iAbs = Math.abs(i12);
                i10 = this.f2595z;
                if (iAbs > i10 / 2) {
                    if (i12 > 0) {
                        i10 = -i10;
                    }
                    i12 += i10;
                }
            }
        }
        this.E.startScroll(0, 0, 0, i12, 300);
        ((SeslNumberPicker) this.f2662b).invalidate();
        this.G0 = false;
        return true;
    }

    public final void l0(boolean z2) {
        this.Q = z2;
        s0();
    }

    public final String m(int i6) {
        s0 s0Var = this.f2586u;
        if (s0Var == null) {
            return String.format(Locale.getDefault(), "%d", Integer.valueOf(i6));
        }
        w0 w0Var = (w0) s0Var;
        Locale locale = Locale.getDefault();
        if (w0Var.f2788b != DecimalFormatSymbols.getInstance(locale).getZeroDigit()) {
            w0Var.f2789c = new Formatter(w0Var.f2787a, locale);
            w0Var.f2788b = DecimalFormatSymbols.getInstance(locale).getZeroDigit();
        }
        w0Var.f2790d[0] = Integer.valueOf(i6);
        synchronized (w0Var.f2787a) {
            StringBuilder sb2 = w0Var.f2787a;
            sb2.delete(0, sb2.length());
            w0Var.f2789c.format("%02d", w0Var.f2790d);
        }
        return w0Var.f2789c.toString();
    }

    public final void m0() {
        EditText editText = this.f2555e;
        editText.setImeOptions(MediaHttpDownloader.MAXIMUM_CHUNK_SIZE);
        editText.setPrivateImeOptions("inputType=YearDateTime_edittext");
        editText.setText("");
    }

    public final AccessibilityNodeProvider n() {
        if (this.f2552c0 == null) {
            this.f2552c0 = new b1(this);
        }
        return this.f2552c0;
    }

    public final void n0() {
        InputMethodManager inputMethodManager = (InputMethodManager) this.f2661a.getSystemService("input_method");
        if (inputMethodManager != null) {
            EditText editText = this.f2555e;
            editText.setVisibility(0);
            editText.requestFocus();
            inputMethodManager.viewClicked(editText);
            inputMethodManager.showSoftInput(editText, 0);
        }
    }

    public final int o() {
        return this.f2591x.getFlags();
    }

    public final void o0(boolean z2) {
        ValueAnimator valueAnimator = this.O0;
        ValueAnimator valueAnimator2 = this.Q0;
        if (z2) {
            valueAnimator.setStartDelay((this.C.isFinished() ? 0 : this.C.getDuration()) + 100);
            valueAnimator2.setStartDelay((this.C.isFinished() ? 0 : this.C.getDuration()) + 100);
            valueAnimator2.start();
            valueAnimator.start();
            return;
        }
        float[] fArr = {this.M0, this.J0};
        ValueAnimator valueAnimator3 = this.N0;
        valueAnimator3.setFloatValues(fArr);
        int[] iArr = {this.f2579q0, this.f2583s0};
        ValueAnimator valueAnimator4 = this.P0;
        valueAnimator4.setIntValues(iArr);
        valueAnimator2.cancel();
        valueAnimator.cancel();
        valueAnimator4.start();
        valueAnimator3.start();
    }

    public final int p(String str) {
        try {
            if (this.f2568l == null) {
                return Integer.parseInt(str);
            }
            for (int i6 = 0; i6 < this.f2568l.length; i6++) {
                str = str.toLowerCase();
                if (this.f2568l[i6].toLowerCase().startsWith(str)) {
                    return this.f2570m + i6;
                }
            }
            return Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            return this.f2570m;
        }
    }

    public final void p0() {
        this.C.abortAnimation();
        Scroller scroller = this.E;
        scroller.abortAnimation();
        this.D.abortAnimation();
        this.R0.c();
        this.S0 = false;
        this.f2571m0 = false;
        if (!w(this.C)) {
            w(scroller);
        }
        l(0);
    }

    public final int q(int i6) {
        int i10 = this.f2572n;
        if (i6 > i10) {
            int i11 = this.f2570m;
            return ((i6 - i11) % ((i10 - i11) + 1)) + i11;
        }
        int i12 = this.f2570m;
        return i6 < i12 ? i10 - ((i10 - i6) % ((i10 - i12) + 1)) : i6;
    }

    public final void q0() {
        int i6;
        if (this.f2564j) {
            String[] strArr = this.f2568l;
            Paint paint = this.f2591x;
            int i10 = 0;
            if (strArr == null) {
                float f10 = 0.0f;
                for (int i11 = 0; i11 <= 9; i11++) {
                    float fMeasureText = paint.measureText(String.format(Locale.getDefault(), "%d", Integer.valueOf(i11)));
                    if (fMeasureText > f10) {
                        f10 = fMeasureText;
                    }
                }
                for (int i12 = this.f2572n; i12 > 0; i12 /= 10) {
                    i10++;
                }
                i6 = (int) (i10 * f10);
            } else {
                int length = strArr.length;
                int i13 = 0;
                int length2 = 0;
                while (i10 < length) {
                    float fMeasureText2 = paint.measureText(this.f2568l[i10]);
                    if (fMeasureText2 > i13) {
                        i13 = (int) fMeasureText2;
                        length2 = this.f2568l[i10].length();
                    }
                    i10++;
                }
                i6 = i13;
                i10 = length2;
            }
            EditText editText = this.f2555e;
            int paddingRight = editText.getPaddingRight() + editText.getPaddingLeft() + i6;
            if (zn.a.J(editText)) {
                paddingRight += (i10 + 2) * ((int) Math.ceil(t5.f.n(paint) / 2.0f));
            }
            if (this.f2562i != paddingRight) {
                int i14 = this.f2560h;
                if (paddingRight > i14) {
                    this.f2562i = paddingRight;
                } else {
                    this.f2562i = i14;
                }
                ((SeslNumberPicker) this.f2662b).invalidate();
            }
        }
    }

    public final void r(Context context) {
        boolean z2 = this.f2590w0;
        EditText editText = this.f2555e;
        if (!z2) {
            Resources resources = context.getResources();
            Resources.Theme theme = context.getTheme();
            ThreadLocal threadLocal = q0.p.f20480a;
            this.f2583s0 = q0.j.a(resources, R.color.sesl_number_picker_text_color_scroll, theme);
            this.f2581r0 = editText.getTextColors().getColorForState(((SeslNumberPicker) this.f2662b).getEnableStateSet(), -1);
            int iA = q0.j.a(context.getResources(), R.color.sesl_number_picker_text_highlight_color, context.getTheme());
            this.f2587u0 = iA;
            this.f2579q0 = this.f2581r0;
            editText.setHighlightColor(iA);
            return;
        }
        this.f2583s0 = this.f2585t0;
        Resources resources2 = context.getResources();
        Resources.Theme theme2 = context.getTheme();
        ThreadLocal threadLocal2 = q0.p.f20480a;
        this.f2581r0 = q0.j.a(resources2, R.color.sesl_number_picker_text_color_appwidget, theme2);
        this.f2587u0 = q0.j.a(context.getResources(), R.color.sesl_number_picker_text_highlight_color_appwidget, context.getTheme());
        int i6 = this.f2581r0;
        this.f2579q0 = i6;
        this.f2591x.setColor(i6);
        editText.setHighlightColor(this.f2587u0);
        editText.setTextColor(this.f2661a.getResources().getColor(R.color.sesl_number_picker_text_color_appwidget));
    }

    public final boolean r0() {
        String[] strArr = this.f2568l;
        String strM = strArr == null ? m(this.f2574o) : strArr[this.f2574o - this.f2570m];
        if (TextUtils.isEmpty(strM)) {
            return false;
        }
        EditText editText = this.f2555e;
        if (strM.equals(editText.getText().toString())) {
            return false;
        }
        editText.setText(strM);
        Selection.setSelection(editText.getText(), editText.getText().length());
        return true;
    }

    public final void s() {
        this.f2588v.clear();
        boolean z2 = this.f2571m0;
        int[] iArr = this.w;
        int i6 = z2 ? iArr[2] : this.f2574o;
        for (int i10 = 0; i10 < iArr.length; i10++) {
            int iQ = ((i10 - 2) * (this.f2578q ? this.f2576p : 1)) + i6;
            if (this.P) {
                iQ = q(iQ);
            }
            iArr[i10] = iQ;
            k(iQ);
        }
    }

    public final void s0() {
        boolean z2 = (this.f2572n - this.f2570m >= this.w.length) && this.Q;
        if (this.P != z2) {
            this.P = z2;
            s();
            ((SeslNumberPicker) this.f2662b).invalidate();
        }
    }

    public final boolean t() {
        return (this.f2576p == 1 || this.f2578q) ? false : true;
    }

    public final boolean u() {
        String language = Locale.getDefault().getLanguage();
        return "ar".equals(language) || "fa".equals(language) || "my".equals(language);
    }

    public final int v(int i6, int i10) {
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

    public final boolean w(Scroller scroller) {
        scroller.forceFinished(true);
        int finalY = scroller.getFinalY() - scroller.getCurrY();
        int i6 = this.f2595z;
        if (i6 == 0) {
            return false;
        }
        int i10 = this.A - (this.B + finalY);
        if (i10 == 0) {
            return false;
        }
        int i11 = i10 % i6;
        int iAbs = Math.abs(i11);
        int i12 = this.f2595z;
        if (iAbs > i12 / 2) {
            i11 = i11 > 0 ? i11 - i12 : i11 + i12;
        }
        Q(finalY + i11);
        return true;
    }

    public final void x() {
        ((SeslNumberPicker) this.f2662b).getViewTreeObserver().addOnPreDrawListener(this.f2563i0);
    }

    public final void y() {
        boolean z2 = this.f2594y0;
        boolean z3 = Settings.Global.getInt(this.f2661a.getContentResolver(), "bold_text", 0) != 0;
        this.f2594y0 = z3;
        if (z2 != z3) {
            this.f2591x.setFakeBoldText(z3);
        }
        if (this.f2589v0) {
            return;
        }
        boolean zU = u();
        EditText editText = this.f2555e;
        if (!zU) {
            editText.setIncludeFontPadding(false);
            Z();
            q0();
        } else {
            editText.setIncludeFontPadding(true);
            Typeface typeface = this.C0;
            this.f2596z0 = typeface;
            this.A0 = Typeface.create(typeface, 0);
            this.B0 = Typeface.create(this.f2596z0, 1);
            Z();
        }
    }

    public final void z() {
        this.D.abortAnimation();
        this.R0.c();
        this.S0 = false;
        P();
        ((SeslNumberPicker) this.f2662b).getViewTreeObserver().removeOnPreDrawListener(this.f2563i0);
    }
}
