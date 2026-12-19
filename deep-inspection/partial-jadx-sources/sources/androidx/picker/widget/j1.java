package androidx.picker.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.Build;
import android.provider.Settings;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import dalvik.system.PathClassLoader;
import java.util.Calendar;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class j1 extends View {
    public final int A;
    public final int B;
    public final int C;
    public final int D;
    public final int E;
    public final int[] F;
    public int G;
    public int H;
    public final int I;
    public int J;
    public int K;
    public final int L;
    public int M;
    public int N;
    public int O;
    public boolean P;
    public Paint Q;
    public Paint R;
    public Paint S;
    public Paint T;
    public final Calendar U;
    public Calendar V;
    public Calendar W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final Calendar f2627a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final g1 f2628b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public h1 f2629c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final boolean f2630d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2631e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f2632e0;
    public boolean f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public PathClassLoader f2633g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2634h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public i1 f2635h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f2636i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f2637i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2638j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public boolean f2639j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Context f2640k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public boolean f2641k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f2642l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f2643l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f2644m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public int f2645m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f2646n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public boolean f2647n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f2648o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f2649p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f2650q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f2651r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f2652s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f2653t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f2654u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f2655v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f2656x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f2657y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f2658z;

    public j1(Context context) {
        super(context, null);
        this.F = new int[7];
        this.G = 0;
        this.H = 0;
        this.I = 0;
        this.J = -1;
        this.K = 1;
        this.L = 7;
        this.M = 7;
        this.N = 1;
        this.O = 31;
        this.P = false;
        this.U = Calendar.getInstance();
        this.V = Calendar.getInstance();
        this.W = Calendar.getInstance();
        this.f2627a0 = Calendar.getInstance();
        this.f2632e0 = false;
        this.f0 = false;
        this.f2633g0 = null;
        this.f2637i0 = false;
        this.f2639j0 = false;
        this.f2641k0 = false;
        this.f2643l0 = false;
        this.f2645m0 = -1;
        this.f2647n0 = false;
        this.f2640k = context;
        this.f2638j = i();
        Resources resources = context.getResources();
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.colorPrimary, typedValue, true);
        int i6 = typedValue.resourceId;
        if (i6 != 0) {
            this.D = resources.getColor(i6);
        } else {
            this.D = typedValue.data;
        }
        this.B = resources.getColor(R.color.sesl_date_picker_sunday_number_text_color_light);
        this.C = resources.getColor(R.color.sesl_date_picker_saturday_text_color_light);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, s1.a.f21845a, android.R.attr.datePickerStyle, 0);
        try {
            this.A = typedArrayObtainStyledAttributes.getColor(5, resources.getColor(R.color.sesl_date_picker_normal_day_number_text_color_light));
            this.E = typedArrayObtainStyledAttributes.getColor(9, resources.getColor(R.color.sesl_date_picker_selected_day_number_text_color_light));
            this.f2631e = typedArrayObtainStyledAttributes.getInteger(4, resources.getInteger(R.integer.sesl_day_number_disabled_alpha_light));
            typedArrayObtainStyledAttributes.recycle();
            this.f2646n = resources.getDimensionPixelOffset(R.dimen.sesl_date_picker_calendar_week_height);
            this.f2650q = resources.getDimensionPixelSize(R.dimen.sesl_date_picker_selected_day_circle_radius);
            this.f2651r = resources.getDimensionPixelSize(R.dimen.sesl_date_picker_selected_day_circle_stroke);
            this.f2649p = resources.getDimensionPixelSize(R.dimen.sesl_date_picker_day_number_text_size);
            this.f2648o = resources.getDimensionPixelOffset(R.dimen.sesl_date_picker_calendar_view_width);
            this.I = resources.getDimensionPixelOffset(R.dimen.sesl_date_picker_calendar_view_padding);
            g1 g1Var = new g1(this, this);
            this.f2628b0 = g1Var;
            y0.y0.j(this, g1Var);
            setImportantForAccessibility(1);
            this.f2630d0 = true;
            if (Settings.System.getString(context.getContentResolver(), "current_sec_active_themepackage") != null) {
                this.f2631e = resources.getInteger(R.integer.sesl_day_number_theme_disabled_alpha);
            }
            this.f2634h = resources.getInteger(R.integer.sesl_day_number_theme_disabled_alpha);
            this.f2636i = resources.getInteger(R.integer.sesl_date_picker_abnormal_start_end_date_background_alpha);
            f();
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public static int d(int i6, int i10) {
        switch (i6) {
            case 0:
            case 2:
            case 4:
            case 6:
            case 7:
            case 9:
            case 11:
                return 31;
            case 1:
                if (i10 % 4 == 0) {
                    return (i10 % 100 != 0 || i10 % HttpStatusCodes.STATUS_CODE_BAD_REQUEST == 0) ? 29 : 28;
                }
                return 28;
            case 3:
            case 5:
            case 8:
            case 10:
                return 30;
            default:
                throw new IllegalArgumentException("Invalid Month");
        }
    }

    public static boolean i() {
        Locale locale = Locale.getDefault();
        if ("ur".equals(locale.getLanguage())) {
            return false;
        }
        byte directionality = Character.getDirectionality(locale.getDisplayName(locale).charAt(0));
        return directionality == 1 || directionality == 2;
    }

    public final void a() {
        g1 g1Var = this.f2628b0;
        int focusedVirtualView = g1Var.getFocusedVirtualView();
        if (focusedVirtualView != Integer.MIN_VALUE) {
            g1Var.getAccessibilityNodeProvider(g1Var.f2611i).c(focusedVirtualView, 128, null);
        }
    }

    public final int b() {
        int i6 = this.H;
        int i10 = this.K;
        if (i6 < i10) {
            i6 += this.L;
        }
        return i6 - i10;
    }

    public final int c(float f10, float f11) {
        if (this.f2638j) {
            f10 = this.f2648o - f10;
        }
        int i6 = this.I;
        float f12 = i6;
        if (f10 < f12) {
            return -1;
        }
        int i10 = this.f2648o;
        if (f10 > i6 + i10) {
            return -1;
        }
        int i11 = ((int) f11) / this.f2646n;
        int i12 = this.L;
        return (i11 * i12) + (((int) (((f10 - f12) * i12) / i10)) - b()) + 1;
    }

    @Override // android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        return this.f2628b0.dispatchHoverEvent(motionEvent) || super.dispatchHoverEvent(motionEvent);
    }

    public final int e(int i6, int i10, boolean z2) {
        int iD = d(i6, i10);
        Log.e("SeslSimpleMonthView", "getDaysInMonthLunar, mSolarLunarConverter is null");
        return iD;
    }

    public final void f() {
        Paint paint = new Paint();
        this.S = paint;
        paint.setAntiAlias(true);
        this.S.setColor(this.D);
        this.S.setTextAlign(Paint.Align.CENTER);
        this.S.setStrokeWidth(this.f2651r);
        this.S.setFakeBoldText(true);
        this.S.setStyle(Paint.Style.FILL);
        Paint paint2 = new Paint(this.S);
        this.T = paint2;
        paint2.setColor(this.A);
        this.T.setAlpha(this.f2636i);
        Paint paint3 = new Paint();
        this.Q = paint3;
        paint3.setAntiAlias(true);
        this.Q.setTextSize(this.f2649p);
        int i6 = Build.VERSION.SDK_INT;
        if (i6 >= 34) {
            this.Q.setTypeface(Typeface.create(Typeface.create("sec", 0), HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false));
        } else {
            this.Q.setTypeface(Typeface.create("sec-roboto-light", 0));
        }
        this.Q.setTextAlign(Paint.Align.CENTER);
        this.Q.setStyle(Paint.Style.FILL);
        this.Q.setFakeBoldText(false);
        Paint paint4 = new Paint(this.Q);
        this.R = paint4;
        if (i6 < 34) {
            paint4.setTypeface(Typeface.create("sec-roboto-light", 1));
        } else {
            this.R.setTypeface(Typeface.create(Typeface.create("sec", 0), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, false));
        }
    }

    public final boolean g() {
        if (!this.f2632e0) {
            int i6 = this.f2644m;
            int i10 = this.w;
            return (i6 == i10 && this.f2642l == this.f2656x - 1) || (i6 == i10 - 1 && this.f2642l == 11 && this.f2656x == 0);
        }
        float f10 = this.f2642l;
        float f11 = this.f2656x;
        if (this.f0) {
            f10 += 0.5f;
        }
        if (this.f2658z == 1) {
            f11 += 0.5f;
        }
        float f12 = f11 - f10;
        int i11 = this.f2644m;
        int i12 = this.w;
        if (i11 != i12 || (f12 >= 1.0f && (f12 != 1.0f || this.f2643l0))) {
            if (i11 != i12 - 1) {
                return false;
            }
            float f13 = f12 + 12.0f;
            if (f13 >= 1.0f && (f13 != 1.0f || this.f2643l0)) {
                return false;
            }
        }
        return true;
    }

    public final boolean h() {
        if (!this.f2632e0) {
            int i6 = this.f2644m;
            int i10 = this.f2652s;
            return (i6 == i10 && this.f2642l == this.f2653t + 1) || (i6 == i10 + 1 && this.f2642l == 0 && this.f2653t == 11);
        }
        float f10 = this.f2642l;
        float f11 = this.f2653t;
        if (this.f0) {
            f10 += 0.5f;
        }
        if (this.f2655v == 1) {
            f11 += 0.5f;
        }
        float f12 = f10 - f11;
        int i11 = this.f2644m;
        int i12 = this.f2652s;
        if (i11 != i12 || (f12 >= 1.0f && (f12 != 1.0f || this.f2641k0))) {
            if (i11 != i12 + 1) {
                return false;
            }
            float f13 = f12 + 12.0f;
            if (f13 >= 1.0f && (f13 != 1.0f || this.f2641k0)) {
                return false;
            }
        }
        return true;
    }

    public final void j(int i6, int i10, int i11, boolean z2) {
        if (!this.f2632e0) {
            Calendar calendar = this.f2627a0;
            calendar.clear();
            calendar.set(i6, i10, i11);
            if (z2) {
                Calendar calendar2 = Calendar.getInstance();
                calendar2.clear();
                calendar2.set(this.V.get(1), this.V.get(2), this.V.get(5));
                if (calendar.before(calendar2)) {
                    return;
                }
            } else if (calendar.after(this.W)) {
                return;
            }
        }
        if (this.f2635h0 != null) {
            playSoundEffect(0);
            SeslDatePicker seslDatePicker = (SeslDatePicker) this.f2635h0;
            seslDatePicker.f2435j = true;
            j1 j1Var = (j1) seslDatePicker.T.f2614c.get((i10 - seslDatePicker.getMinMonth()) + ((i6 - seslDatePicker.getMinYear()) * 12));
            seslDatePicker.D = j1Var == null ? 1 : j1Var.H - (j1Var.K - 1);
            seslDatePicker.k(this, i6, i10, i11);
            seslDatePicker.n(true);
        }
        this.f2628b0.sendEventForVirtualView(i11, 1);
    }

    public final void k(int i6, int i10, int i11, int i12, int i13, int i14, Calendar calendar, Calendar calendar2, int i15, int i16, int i17, int i18, int i19, int i20, int i21, int i22, int i23) {
        int i24;
        int i25;
        this.G = i23;
        if (this.f2646n < 10) {
            this.f2646n = 10;
        }
        this.J = i6;
        boolean z2 = false;
        if (i10 >= 0 && i10 <= 11) {
            this.f2642l = i10;
        }
        this.f2644m = i11;
        Calendar calendar3 = this.U;
        calendar3.clear();
        calendar3.set(2, this.f2642l);
        calendar3.set(1, this.f2644m);
        calendar3.set(5, 1);
        this.V = calendar;
        this.W = calendar2;
        boolean z3 = this.f2632e0;
        this.H = calendar3.get(7);
        this.M = d(this.f2642l, this.f2644m);
        if (i12 >= 1 && i12 <= 7) {
            z2 = true;
        }
        if (z2) {
            this.K = i12;
        } else {
            this.K = calendar3.getFirstDayOfWeek();
        }
        if (this.f2642l == calendar.get(2) && this.f2644m == calendar.get(1)) {
            i24 = 5;
            i25 = calendar.get(5);
        } else {
            i24 = 5;
            i25 = i13;
        }
        int i26 = (this.f2642l == calendar2.get(2) && this.f2644m == calendar2.get(1)) ? calendar2.get(i24) : i14;
        if (i25 > 0 && i26 < 32) {
            this.N = i25;
        }
        if (i26 > 0 && i26 < 32 && i26 >= i25) {
            this.O = i26;
        }
        this.f2628b0.invalidateRoot();
        this.f2652s = i15;
        this.f2653t = i16;
        this.f2654u = i17;
        this.f2655v = i18;
        this.w = i19;
        this.f2656x = i20;
        this.f2657y = i21;
        this.f2658z = i22;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f2638j = i();
        this.f2628b0.invalidateRoot();
        Resources resources = this.f2640k.getResources();
        this.f2646n = resources.getDimensionPixelOffset(R.dimen.sesl_date_picker_calendar_week_height);
        this.f2650q = resources.getDimensionPixelSize(R.dimen.sesl_date_picker_selected_day_circle_radius);
        this.f2649p = resources.getDimensionPixelSize(R.dimen.sesl_date_picker_day_number_text_size);
        f();
    }

    /* JADX WARN: Code duplicated, block: B:120:0x0252 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:121:0x0254  */
    /* JADX WARN: Code duplicated, block: B:123:0x025b  */
    /* JADX WARN: Code duplicated, block: B:124:0x025d  */
    /* JADX WARN: Code duplicated, block: B:126:0x028f  */
    /* JADX WARN: Code duplicated, block: B:128:0x0295  */
    /* JADX WARN: Code duplicated, block: B:130:0x029c  */
    /* JADX WARN: Code duplicated, block: B:131:0x02a0  */
    /* JADX WARN: Code duplicated, block: B:168:0x03e9  */
    /* JADX WARN: Code duplicated, block: B:230:0x0599  */
    /* JADX WARN: Code duplicated, block: B:50:0x00b8  */
    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        boolean z2;
        int i6;
        int i10;
        int i11;
        String str;
        int[] iArr;
        int i12;
        float f10;
        int i13;
        int i14;
        int i15;
        int[] iArr2;
        int i16;
        String str2;
        int i17;
        Calendar calendar;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int i23;
        Calendar calendar2;
        char c3;
        int i24;
        int i25;
        Calendar calendar3;
        int i26;
        Canvas canvas2;
        int i27;
        int i28;
        int i29;
        int i30;
        int i31;
        int i32;
        int i33;
        float f11;
        float f12;
        int i34;
        int i35;
        int i36;
        int i37;
        int i38;
        int i39;
        int i40;
        int i41 = (this.f2646n * 2) / 3;
        int i42 = this.f2648o;
        int i43 = this.L;
        int i44 = i42 / (i43 * 2);
        int iB = b();
        float f13 = this.f2649p / 2.7f;
        int i45 = this.f2652s;
        float f14 = this.f2653t;
        int i46 = this.f2654u;
        int i47 = this.w;
        float f15 = this.f2656x;
        int i48 = this.f2657y;
        boolean z3 = this.f2632e0;
        if (z3 && this.f2655v == 1) {
            f14 += 0.5f;
        }
        float f16 = f14;
        if (z3 && this.f2658z == 1) {
            f15 += 0.5f;
        }
        float f17 = f15;
        int i49 = this.f2644m;
        float f18 = this.f2642l;
        if (z3 && this.f0) {
            f18 += 0.5f;
        }
        float f19 = f18;
        int i50 = (i45 * 10000) + ((int) (f16 * 100.0f));
        int i51 = (i47 * 10000) + ((int) (f17 * 100.0f));
        int i52 = (i49 * 10000) + ((int) (100.0f * f19));
        if (this.G != 0) {
            z2 = i50 + i46 > i51 + i48;
        } else {
            z2 = false;
        }
        if (z2) {
            i6 = -1;
            i10 = -1;
        } else {
            if (i45 == i47 && f16 == f17 && i49 == i45 && f19 == f16) {
                i40 = i48;
            } else {
                if (i50 < i52 && i52 < i51 && (i49 != i47 || f19 != f17)) {
                    i39 = this.M + 1;
                } else if (i49 == i45 && f19 == f16) {
                    i40 = this.M + 1;
                } else if (i49 == i47 && f19 == f17) {
                    i39 = i48;
                } else {
                    i6 = -1;
                    i10 = -1;
                }
                i10 = i39;
                i6 = 0;
            }
            i10 = i40;
            i6 = i46;
        }
        this.P = zn.a.J(this);
        int i53 = i10;
        int i54 = i41;
        int i55 = 0;
        int i56 = iB;
        int i57 = 1;
        while (true) {
            int i58 = this.M;
            i11 = i6;
            str = "%d";
            iArr = this.F;
            i12 = this.f2631e;
            f10 = f13;
            i13 = this.I;
            i14 = i54;
            i15 = this.E;
            if (i57 > i58) {
                break;
            }
            int i59 = (((this.f2638j ? ((i43 - 1) - i56) * 2 : i56 * 2) + 1) * i44) + i13;
            int i60 = i43;
            this.Q.setColor(iArr[(i56 + this.K) % i43]);
            if (i57 < this.N || i57 > this.O) {
                this.Q.setAlpha(i12);
            }
            Paint paint = this.Q;
            if (this.P && paint.getAlpha() != i12) {
                this.R.setColor(this.Q.getColor());
                paint = this.R;
            }
            Paint paint2 = paint;
            if (z2) {
                if ((i45 == i49 && f16 == f19 && i46 == i57 && ((i38 = this.G) == 2 || i38 == 3)) || (i47 == i49 && f17 == f19 && i48 == i57 && ((i35 = this.G) == 1 || i35 == 3))) {
                    i34 = i14;
                    canvas2 = canvas;
                    canvas2.drawCircle(i59, i14 - f10, this.f2650q, this.S);
                    paint2.setColor(i15);
                } else {
                    canvas2 = canvas;
                    i34 = i14;
                }
                if ((i47 == i49 && f17 == f19 && i48 == i57 && ((i37 = this.G) == 2 || i37 == 3)) || (i45 == i49 && f16 == f19 && i46 == i57 && ((i36 = this.G) == 1 || i36 == 3))) {
                    i27 = i34;
                    canvas2.drawCircle(i59, i27 - f10, this.f2650q, this.T);
                } else {
                    i27 = i34;
                }
                i57 = i57;
                i48 = i48;
                i47 = i47;
                i46 = i46;
                str = str;
                i33 = i44;
                i45 = i45;
                i30 = i11;
                i32 = i53;
                i49 = i49;
                f16 = f16;
                i31 = i15;
            } else {
                canvas2 = canvas;
                int i61 = i44;
                i27 = i14;
                z2 = z2;
                if (i11 < i57) {
                    i28 = i53;
                    if (i57 < i28) {
                        float f20 = i59 - i61;
                        int i62 = this.f2650q;
                        i49 = i49;
                        float f21 = (i27 - f10) - i62;
                        i31 = i15;
                        i46 = i46;
                        i30 = i11;
                        i57 = i57;
                        str = str;
                        i29 = -1;
                        i48 = i48;
                        i47 = i47;
                        canvas.drawRect(f20, f21, f20 + (i61 * 2), f21 + (i62 * 2), this.S);
                        paint2.setColor(i31);
                    } else {
                        i29 = -1;
                    }
                    if (i30 == i29 && i30 == i28 && i57 == i30) {
                        canvas2.drawCircle(i59, i27 - f10, this.f2650q, this.S);
                        paint2.setColor(i31);
                        i32 = i28;
                        i33 = i61;
                    } else if (i28 == i57) {
                        float f22 = i27 - f10;
                        if (this.f2638j) {
                            f12 = i59;
                        } else {
                            f12 = i59 - i61;
                        }
                        float f23 = f12;
                        int i63 = this.f2650q;
                        float f24 = f22 - i63;
                        i33 = i61;
                        i32 = i28;
                        canvas.drawRect(f23, f24, i61 + f23, f24 + (i63 * 2), this.S);
                        canvas2.drawCircle(i59, f22, this.f2650q, this.S);
                        paint2.setColor(i31);
                    } else {
                        i32 = i28;
                        i33 = i61;
                        if (i30 == i57) {
                            float f25 = i27 - f10;
                            if (this.f2638j) {
                                f11 = i59 - i33;
                            } else {
                                f11 = i59;
                            }
                            float f26 = f11;
                            int i64 = this.f2650q;
                            float f27 = f25 - i64;
                            canvas.drawRect(f26, f27, i33 + f26, f27 + (i64 * 2), this.S);
                            canvas2.drawCircle(i59, f25, this.f2650q, this.S);
                            paint2.setColor(i31);
                        }
                    }
                } else {
                    i28 = i53;
                    i29 = -1;
                }
                i30 = i11;
                i31 = i15;
                if (i30 == i29) {
                    if (i28 == i57) {
                        float f28 = i27 - f10;
                        if (this.f2638j) {
                            f12 = i59;
                        } else {
                            f12 = i59 - i61;
                        }
                        float f29 = f12;
                        int i65 = this.f2650q;
                        float f210 = f28 - i65;
                        i33 = i61;
                        i32 = i28;
                        canvas.drawRect(f29, f210, i61 + f29, f210 + (i65 * 2), this.S);
                        canvas2.drawCircle(i59, f28, this.f2650q, this.S);
                        paint2.setColor(i31);
                    } else {
                        i32 = i28;
                        i33 = i61;
                        if (i30 == i57) {
                            float f211 = i27 - f10;
                            if (this.f2638j) {
                                f11 = i59 - i33;
                            } else {
                                f11 = i59;
                            }
                            float f212 = f11;
                            int i66 = this.f2650q;
                            float f213 = f211 - i66;
                            canvas.drawRect(f212, f213, i33 + f212, f213 + (i66 * 2), this.S);
                            canvas2.drawCircle(i59, f211, this.f2650q, this.S);
                            paint2.setColor(i31);
                        }
                    }
                } else if (i28 == i57) {
                    float f214 = i27 - f10;
                    if (this.f2638j) {
                        f12 = i59;
                    } else {
                        f12 = i59 - i61;
                    }
                    float f215 = f12;
                    int i67 = this.f2650q;
                    float f216 = f214 - i67;
                    i33 = i61;
                    i32 = i28;
                    canvas.drawRect(f215, f216, i61 + f215, f216 + (i67 * 2), this.S);
                    canvas2.drawCircle(i59, f214, this.f2650q, this.S);
                    paint2.setColor(i31);
                } else {
                    i32 = i28;
                    i33 = i61;
                    if (i30 == i57) {
                        float f217 = i27 - f10;
                        if (this.f2638j) {
                            f11 = i59 - i33;
                        } else {
                            f11 = i59;
                        }
                        float f218 = f11;
                        int i68 = this.f2650q;
                        float f219 = f217 - i68;
                        canvas.drawRect(f218, f219, i33 + f218, f219 + (i68 * 2), this.S);
                        canvas2.drawCircle(i59, f217, this.f2650q, this.S);
                        paint2.setColor(i31);
                    }
                }
            }
            int i69 = i32;
            if (this.G == 0 && i57 == i69) {
                paint2.setColor(i31);
            }
            canvas2.drawText(String.format(str, Integer.valueOf(i57)), i59, i27, paint2);
            int i70 = i56 + 1;
            if (i70 == i60) {
                i54 = this.f2646n + i27;
                i55++;
                i56 = 0;
            } else {
                i56 = i70;
                i54 = i27;
            }
            i57++;
            i6 = i30;
            i44 = i33;
            i49 = i49;
            i45 = i45;
            f13 = f10;
            f16 = f16;
            i48 = i48;
            i47 = i47;
            i46 = i46;
            i53 = i69;
            z2 = z2;
            i43 = i60;
        }
        int i71 = i43;
        int i72 = i44;
        int i73 = i53;
        String str3 = str;
        int i74 = i14;
        boolean z9 = this.f2639j0;
        int i75 = this.f2634h;
        Calendar calendar4 = this.f2627a0;
        if (z9) {
            iArr2 = iArr;
            i16 = i75;
            str2 = str3;
            i17 = i13;
            calendar = calendar4;
            i18 = i71;
            i19 = 11;
        } else {
            int i76 = i55;
            int i77 = 1;
            while (i76 != 6) {
                int i78 = (((this.f2638j ? ((i71 - 1) - i56) * 2 : i56 * 2) + 1) * i72) + i13;
                Calendar calendar5 = calendar4;
                String str4 = str3;
                this.Q.setColor(iArr[(i56 + this.K) % i71]);
                this.Q.setAlpha(i75);
                if (this.G == 0 || i73 != this.M + 1) {
                    i24 = i77;
                    i25 = i78;
                } else if (i77 < this.f2657y || !g()) {
                    i24 = i77;
                    i25 = i78;
                    float f30 = i25 - i72;
                    int i79 = this.f2650q;
                    float f31 = (i74 - f10) - i79;
                    canvas.drawRect(f30, f31, f30 + (i72 * 2), f31 + (i79 * 2), this.S);
                } else if (i77 == this.f2657y) {
                    float f32 = i74 - f10;
                    float f33 = this.f2638j ? i78 : i78 - i72;
                    int i80 = i77;
                    int i81 = this.f2650q;
                    float f34 = f32 - i81;
                    i24 = i80;
                    i25 = i78;
                    canvas.drawRect(f33, f34, f33 + i72, f34 + (i81 * 2), this.S);
                    canvas.drawCircle(i25, f32, this.f2650q, this.S);
                } else {
                    i24 = i77;
                    i25 = i78;
                }
                if (this.f2632e0) {
                    calendar3 = calendar5;
                } else {
                    int i82 = this.f2642l + 1;
                    int i83 = this.f2644m;
                    if (i82 > 11) {
                        i83++;
                        i82 = 0;
                    }
                    calendar5.clear();
                    calendar3 = calendar5;
                    calendar3.set(i83, i82, i24);
                    if (calendar3.after(this.W)) {
                        this.Q.setAlpha(i12);
                    }
                }
                Paint paint3 = this.Q;
                if (this.P && paint3.getAlpha() != i12) {
                    this.R.setColor(this.Q.getColor());
                    paint3 = this.R;
                }
                if (this.G != 0 && i73 == this.M + 1 && (i24 <= this.f2657y || !g())) {
                    paint3.setColor(i15);
                }
                canvas.drawText(String.format(str4, Integer.valueOf(i24)), i25, i74, paint3);
                int i84 = i56 + 1;
                int i85 = i71;
                if (i84 == i85) {
                    i74 += this.f2646n;
                    i26 = i76 + 1;
                    i56 = 0;
                } else {
                    i56 = i84;
                    i26 = i76;
                }
                int i86 = i24 + 1;
                calendar4 = calendar3;
                i71 = i85;
                i13 = i13;
                i75 = i75;
                i76 = i26;
                i77 = i86;
                str3 = str4;
                iArr = iArr;
            }
            iArr2 = iArr;
            i16 = i75;
            str2 = str3;
            i18 = i71;
            i17 = i13;
            i19 = 11;
            calendar = calendar4;
        }
        if (iB <= 0 || this.f2637i0) {
            return;
        }
        Calendar calendar6 = Calendar.getInstance();
        calendar6.clear();
        calendar6.set(this.f2644m, this.f2642l, 1);
        int i87 = iB;
        calendar6.add(5, -i87);
        int iE = calendar6.get(5);
        if (this.f2632e0) {
            int i88 = this.f2644m;
            int i89 = this.f2642l - (!this.f0 ? 1 : 0);
            if (i89 < 0) {
                i88--;
                i89 = i19;
            }
            iE = (e(i89, i88, this.f2641k0) - i87) + 1;
        }
        int i90 = iE;
        int i91 = 0;
        while (i91 < i87) {
            if (this.f2638j) {
                i20 = 2;
                i21 = ((i18 - 1) - i91) * 2;
            } else {
                i20 = 2;
                i21 = i91 * 2;
            }
            int i92 = ((i21 + 1) * i72) + i17;
            int i93 = (this.f2646n * i20) / 3;
            this.Q.setColor(iArr2[(this.K + i91) % i18]);
            i16 = i16;
            this.Q.setAlpha(i16);
            if (this.G == 0 || i11 != 0) {
                i22 = i92;
                i23 = i93;
            } else if (i90 > this.f2654u || !h()) {
                i22 = i92;
                i23 = i93;
                float f35 = i22 - i72;
                int i94 = this.f2650q;
                float f36 = (i23 - f10) - i94;
                canvas.drawRect(f35, f36, f35 + (i72 * 2), f36 + (i94 * 2), this.S);
            } else if (i90 == this.f2654u) {
                float f37 = i93 - f10;
                float f38 = this.f2638j ? i92 - i72 : i92;
                int i95 = this.f2650q;
                float f39 = f37 - i95;
                i23 = i93;
                float f40 = f38;
                i22 = i92;
                canvas.drawRect(f40, f39, f38 + i72, f39 + (i95 * 2), this.S);
                canvas.drawCircle(i22, f37, this.f2650q, this.S);
            } else {
                i22 = i92;
                i23 = i93;
            }
            if (this.f2632e0) {
                calendar2 = calendar;
                c3 = 5;
            } else {
                int i96 = this.f2642l - 1;
                int i97 = this.f2644m;
                if (i96 < 0) {
                    i97--;
                    i96 = 11;
                }
                calendar.clear();
                calendar2 = calendar;
                calendar2.set(i97, i96, i90);
                Calendar calendar7 = Calendar.getInstance();
                calendar7.clear();
                c3 = 5;
                calendar7.set(this.V.get(1), this.V.get(2), this.V.get(5));
                if (calendar2.before(this.V)) {
                    this.Q.setAlpha(i12);
                }
            }
            Paint paint4 = this.Q;
            if (this.P && paint4.getAlpha() != i12) {
                this.R.setColor(this.Q.getColor());
                paint4 = this.R;
            }
            if (this.G != 0 && r14 == 0 && (i90 >= this.f2654u || !h())) {
                paint4.setColor(i15);
            }
            canvas.drawText(String.format(str2, Integer.valueOf(i90)), i22, i23, paint4);
            i90++;
            i91++;
            calendar = calendar2;
            str2 = str2;
            i87 = i87;
            i18 = i18;
        }
    }

    @Override // android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int i13;
        int i14;
        boolean z3 = this.f2647n0;
        g1 g1Var = this.f2628b0;
        if (!z3 && this.f2645m0 == -1 && (i14 = this.J) != -1) {
            g1Var.sendEventForVirtualView(b() + i14, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        } else if (!z3 && (i13 = this.f2645m0) != -1) {
            g1Var.sendEventForVirtualView(b() + i13, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        }
        if (z2) {
            g1Var.invalidateRoot();
        }
        super.onLayout(z2, i6, i10, i11, i12);
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        int i11 = this.f2648o;
        if (i11 != -1) {
            int size = View.MeasureSpec.getSize(i6);
            int mode = View.MeasureSpec.getMode(i6);
            if (mode == Integer.MIN_VALUE) {
                int iMin = Math.min(size, i11);
                this.f2648o = iMin;
                i6 = View.MeasureSpec.makeMeasureSpec(iMin, 1073741824);
            } else if (mode == 0) {
                i6 = View.MeasureSpec.makeMeasureSpec(i11, 1073741824);
            } else {
                if (mode != 1073741824) {
                    throw new IllegalArgumentException(android.support.v4.media.e.l("Unknown measure mode: ", mode));
                }
                this.f2648o = size;
            }
        }
        super.onMeasure(i6, i10);
    }

    @Override // android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        this.f2628b0.invalidateRoot();
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 1) {
            int iC = c(motionEvent.getX(), motionEvent.getY());
            if ((this.f2637i0 && iC < this.N) || (this.f2639j0 && iC > this.O)) {
                return true;
            }
            int i6 = 11;
            if (iC > 0) {
                int i10 = this.M;
                if (iC <= i10) {
                    int i11 = this.f2644m;
                    int i12 = this.f2642l;
                    if (this.f2629c0 != null) {
                        playSoundEffect(0);
                        ((SeslDatePicker) this.f2629c0).k(this, i11, i12, iC);
                    }
                    this.f2628b0.sendEventForVirtualView(b() + iC, 1);
                } else if (this.f2632e0) {
                    int i13 = this.f2644m;
                    int i14 = this.f2642l + (!this.f2643l0 ? 1 : 0);
                    if (i14 > 11) {
                        i13++;
                        i14 = 0;
                    }
                    j(i13, i14, iC - i10, false);
                } else {
                    Calendar calendar = Calendar.getInstance();
                    calendar.clear();
                    calendar.set(this.f2644m, this.f2642l, this.M);
                    calendar.add(5, iC - this.M);
                    j(calendar.get(1), calendar.get(2), calendar.get(5), false);
                }
            } else if (this.f2632e0) {
                int i15 = this.f2644m;
                int i16 = this.f2642l - (!this.f0 ? 1 : 0);
                if (i16 < 0) {
                    i15--;
                } else {
                    i6 = i16;
                }
                j(i15, i6, e(i6, i15, this.f2641k0) + iC, true);
            } else {
                Calendar calendar2 = Calendar.getInstance();
                calendar2.clear();
                calendar2.set(this.f2644m, this.f2642l, 1);
                calendar2.add(5, iC - 1);
                j(calendar2.get(1), calendar2.get(2), calendar2.get(5), true);
            }
        }
        return true;
    }

    @Override // android.view.View
    public final void setAccessibilityDelegate(View.AccessibilityDelegate accessibilityDelegate) {
        if (this.f2630d0) {
            return;
        }
        super.setAccessibilityDelegate(accessibilityDelegate);
    }
}
