package androidx.appcompat.widget;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.TypedArray;
import android.graphics.Insets;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.provider.Settings;
import android.util.AttributeSet;
import android.util.Log;
import android.view.Display;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class y1 implements k.d0 {
    public static final boolean G;
    public Rect B;
    public boolean C;
    public final b0 D;
    public boolean E;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f1361e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ListAdapter f1362h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public l1 f1363i;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1366l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f1367m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f1369o;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public v1 f1372r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public View f1373s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public AdapterView.OnItemClickListener f1374t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public AdapterView.OnItemSelectedListener f1375u;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final Handler f1379z;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f1364j = -2;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1365k = -2;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f1368n = PluginSubScreen.BIOMETRIC_TYPE_FINGERPRINT;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f1370p = 0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f1371q = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final r1 f1376v = new r1(this, 2);
    public final x1 w = new x1(0, this);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final w1 f1377x = new w1(this);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final r1 f1378y = new r1(this, 1);
    public final Rect A = new Rect();
    public boolean F = false;

    static {
        G = zl.b.I() >= 140500;
    }

    public y1(Context context, AttributeSet attributeSet, int i6, int i10) {
        this.f1361e = context;
        this.f1379z = new Handler(context.getMainLooper());
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.a.f8219o, i6, i10);
        this.f1366l = typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, 0);
        int dimensionPixelOffset = typedArrayObtainStyledAttributes.getDimensionPixelOffset(1, 0);
        this.f1367m = dimensionPixelOffset;
        if (dimensionPixelOffset != 0) {
            this.f1369o = true;
        }
        typedArrayObtainStyledAttributes.recycle();
        b0 b0Var = new b0(context, attributeSet, i6, i10);
        this.D = b0Var;
        b0Var.setInputMethodMode(1);
    }

    @Override // k.d0
    public final boolean a() {
        return this.D.isShowing();
    }

    public final int b() {
        return this.f1366l;
    }

    public final void c(int i6) {
        this.f1366l = i6;
    }

    @Override // k.d0
    public final void dismiss() {
        b0 b0Var = this.D;
        b0Var.dismiss();
        b0Var.setContentView(null);
        this.f1363i = null;
        this.f1379z.removeCallbacks(this.f1376v);
    }

    public final void f(Drawable drawable) {
        this.D.setBackgroundDrawable(drawable);
    }

    public final void g(int i6) {
        this.f1367m = i6;
        this.f1369o = true;
    }

    public final Drawable getBackground() {
        return this.D.getBackground();
    }

    @Override // k.d0
    public final l1 h() {
        return this.f1363i;
    }

    public final int k() {
        if (this.f1369o) {
            return this.f1367m;
        }
        return 0;
    }

    public void n(ListAdapter listAdapter) {
        v1 v1Var = this.f1372r;
        if (v1Var == null) {
            this.f1372r = new v1(0, this);
        } else {
            ListAdapter listAdapter2 = this.f1362h;
            if (listAdapter2 != null) {
                listAdapter2.unregisterDataSetObserver(v1Var);
            }
        }
        this.f1362h = listAdapter;
        if (listAdapter != null) {
            listAdapter.registerDataSetObserver(this.f1372r);
        }
        l1 l1Var = this.f1363i;
        if (l1Var != null) {
            l1Var.setAdapter(this.f1362h);
        }
    }

    public l1 o(Context context, boolean z2) {
        return new l1(context, z2);
    }

    public final void p(int i6) {
        Drawable background = this.D.getBackground();
        if (background == null) {
            this.f1365k = i6;
            return;
        }
        Rect rect = this.A;
        background.getPadding(rect);
        this.f1365k = rect.left + rect.right + i6;
    }

    /* JADX WARN: Code duplicated, block: B:189:0x0349  */
    /* JADX WARN: Code duplicated, block: B:191:0x0359  */
    /* JADX WARN: Code duplicated, block: B:194:0x036f  */
    /* JADX WARN: Code duplicated, block: B:195:0x0373  */
    /* JADX WARN: Code duplicated, block: B:198:0x0390  */
    /* JADX WARN: Code duplicated, block: B:201:0x03b8  */
    /* JADX WARN: Code duplicated, block: B:204:0x03d4  */
    /* JADX WARN: Code duplicated, block: B:207:0x03f3 A[Catch: ClassNotFoundException -> 0x03fb, TRY_LEAVE, TryCatch #2 {ClassNotFoundException -> 0x03fb, blocks: (B:205:0x03dd, B:207:0x03f3), top: B:225:0x03dd }] */
    /* JADX WARN: Code duplicated, block: B:213:0x0407  */
    /* JADX WARN: Code duplicated, block: B:227:0x0326 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public final void q() {
        int i6;
        int iMakeMeasureSpec;
        int paddingBottom;
        int i10;
        int i11;
        l1 l1Var;
        Object objNewInstance;
        Object objM0;
        boolean z2;
        int i12;
        Constructor constructorY;
        Method methodD;
        int i13;
        int color;
        Method methodD2;
        float dimensionPixelSize;
        Method methodD3;
        View contentView;
        Method methodD4;
        l1 l1Var2;
        Object objM1;
        Method methodC;
        Activity activity;
        int dimensionPixelSize2;
        int i14;
        l1 l1Var3 = this.f1363i;
        Context context = this.f1361e;
        int i15 = 0;
        b0 b0Var = this.D;
        if (l1Var3 == null) {
            l1 l1VarO = o(context, !this.C);
            this.f1363i = l1VarO;
            l1VarO.setAdapter(this.f1362h);
            this.f1363i.setOnItemClickListener(this.f1374t);
            this.f1363i.setFocusable(true);
            this.f1363i.setFocusableInTouchMode(true);
            this.f1363i.setOnItemSelectedListener(new s1(i15, this));
            this.f1363i.setOnScrollListener(this.f1377x);
            AdapterView.OnItemSelectedListener onItemSelectedListener = this.f1375u;
            if (onItemSelectedListener != null) {
                this.f1363i.setOnItemSelectedListener(onItemSelectedListener);
            }
            b0Var.setContentView(this.f1363i);
        }
        Drawable background = b0Var.getBackground();
        Rect rect = this.A;
        if (background != null) {
            background.getPadding(rect);
            i6 = rect.top + rect.bottom;
        } else {
            rect.setEmpty();
            i6 = 0;
        }
        boolean z3 = b0Var.getInputMethodMode() == 2;
        View view = this.f1373s;
        int iA = t1.a(b0Var, view, this.f1367m, z3);
        if (!G && this.E) {
            Point point = new Point();
            DisplayManager displayManager = (DisplayManager) context.getSystemService("display");
            if (displayManager == null) {
                Log.w("ListPopupWindow", "displayManager is null, can not update height");
            } else {
                Display display = displayManager.getDisplay(0);
                if (display == null) {
                    Log.w("ListPopupWindow", "display is null, can not update height");
                } else {
                    if (zl.b.N()) {
                        Context baseContext = context;
                        while (true) {
                            if (!(baseContext instanceof ContextWrapper)) {
                                activity = null;
                                break;
                            } else {
                                if (baseContext instanceof Activity) {
                                    activity = (Activity) baseContext;
                                    break;
                                }
                                baseContext = ((ContextWrapper) baseContext).getBaseContext();
                            }
                        }
                        if (activity == null || !activity.isInMultiWindowMode()) {
                            int[] iArr = new int[2];
                            view.getLocationOnScreen(iArr);
                            display.getRealSize(point);
                            if (gi.k.V()) {
                                if (context.getResources().getConfiguration().orientation == 2) {
                                    int i16 = point.y;
                                    int i17 = point.x;
                                    i15 = i16 > i17 ? i17 / 2 : i16 / 2;
                                }
                            } else if (gi.k.W() && context.getResources().getConfiguration().orientation == 1) {
                                int i18 = point.y;
                                int i19 = point.x;
                                i15 = i18 > i19 ? i18 / 2 : i19 / 2;
                            }
                            StringBuilder sbF = b3.f("center = ", i15, " , anchor top = ");
                            sbF.append(iArr[1]);
                            Log.e("ListPopupWindow", sbF.toString());
                            if (i15 != 0) {
                                int dimensionPixelSize3 = context.getResources().getDimensionPixelSize(R.dimen.sesl_menu_popup_top_margin);
                                int dimensionPixelSize4 = context.getResources().getDimensionPixelSize(R.dimen.sesl_menu_popup_bottom_margin);
                                int i20 = iArr[1];
                                if (i15 > i20) {
                                    i14 = ((i15 - i20) - dimensionPixelSize3) - dimensionPixelSize4;
                                } else {
                                    WindowManager windowManager = (WindowManager) context.getSystemService("window");
                                    if (windowManager != null) {
                                        Insets insets = windowManager.getCurrentWindowMetrics().getWindowInsets().getInsets(WindowInsets.Type.systemBars());
                                        dimensionPixelSize2 = insets.bottom;
                                        Log.d("ListPopupWindow", "systemBar insets = " + insets);
                                    } else {
                                        int identifier = context.getResources().getIdentifier("navigation_bar_height", "dimen", "android");
                                        dimensionPixelSize2 = identifier > 0 ? context.getResources().getDimensionPixelSize(identifier) : 0;
                                    }
                                    Log.d("ListPopupWindow", "navigationBarHeight = " + dimensionPixelSize2);
                                    int i21 = iArr[1];
                                    int i22 = i21 - i15;
                                    i14 = i22 > (i15 - dimensionPixelSize2) / 2 ? (i22 - dimensionPixelSize3) - dimensionPixelSize4 : (((point.y - i21) - dimensionPixelSize3) - dimensionPixelSize4) - dimensionPixelSize2;
                                }
                            }
                        }
                    }
                    if (i14 > 0 && i14 < iA) {
                        iA = i14;
                    }
                }
            }
            i14 = -2;
            if (i14 > 0) {
                iA = i14;
            }
        }
        int i23 = this.f1364j;
        if (i23 == -1) {
            paddingBottom = iA + i6;
        } else {
            int i24 = this.f1365k;
            if (i24 != -2) {
                iMakeMeasureSpec = i24 != -1 ? View.MeasureSpec.makeMeasureSpec(i24, 1073741824) : View.MeasureSpec.makeMeasureSpec(context.getResources().getDisplayMetrics().widthPixels - (rect.left + rect.right), 1073741824);
            } else {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(context.getResources().getDisplayMetrics().widthPixels - (rect.left + rect.right), Integer.MIN_VALUE);
            }
            int iA2 = this.f1363i.a(iMakeMeasureSpec, iA + 0);
            paddingBottom = iA2 + (iA2 > 0 ? this.f1363i.getPaddingBottom() + this.f1363i.getPaddingTop() + i6 + 0 : 0);
        }
        boolean z9 = b0Var.getInputMethodMode() == 2;
        c1.o.d(b0Var, this.f1368n);
        b0Var.b(!z9);
        if (b0Var.isShowing()) {
            View view2 = this.f1373s;
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (y0.n0.b(view2)) {
                int width = this.f1365k;
                if (width == -1) {
                    width = -1;
                } else if (width == -2) {
                    width = this.f1373s.getWidth();
                }
                if (i23 == -1) {
                    i23 = z9 ? paddingBottom : -1;
                    if (z9) {
                        b0Var.setWidth(this.f1365k == -1 ? -1 : 0);
                        b0Var.setHeight(0);
                    } else {
                        b0Var.setWidth(this.f1365k == -1 ? -1 : 0);
                        b0Var.setHeight(-1);
                    }
                } else if (i23 == -2) {
                    i23 = paddingBottom;
                }
                b0Var.setOutsideTouchable(true);
                int height = this.f1367m;
                if (this.F) {
                    height = (height - paddingBottom) - this.f1373s.getHeight();
                }
                this.D.update(this.f1373s, this.f1366l, height, width < 0 ? -1 : width, i23 < 0 ? -1 : i23);
                return;
            }
            return;
        }
        int width2 = this.f1365k;
        if (width2 == -1) {
            i11 = -2;
            i10 = -1;
        } else {
            if (width2 == -2) {
                width2 = this.f1373s.getWidth();
            }
            i10 = width2;
            i11 = -2;
        }
        if (i23 == -1) {
            i23 = -1;
        } else if (i23 == i11) {
            i23 = paddingBottom;
        }
        if (b0Var.getContentView() != null && context != null) {
            if (!(Settings.System.getString(context.getContentResolver(), "current_sec_active_themepackage") != null)) {
                Method methodC2 = k9.c.C(Settings.System.class, "hidden_SEM_ACCESSIBILITY_REDUCE_TRANSPARENCY", new Class[0]);
                if (methodC2 != null) {
                    objNewInstance = null;
                    objM0 = k9.c.m0(null, methodC2, new Object[0]);
                } else {
                    objNewInstance = null;
                    objM0 = null;
                }
                String str = objM0 instanceof String ? (String) objM0 : "not_supported";
                if (str.equals("not_supported")) {
                    i12 = 1;
                } else {
                    z2 = true;
                    if (Settings.System.getInt(context.getContentResolver(), str, 0) == 1) {
                        i12 = 1;
                    } else {
                        i12 = 1;
                    }
                    if (!z2 && ((b0Var.f966e ? 1 : 0) ^ i12) != 0) {
                        Class[] clsArr = new Class[i12];
                        clsArr[0] = Integer.TYPE;
                        constructorY = k9.c.y("android.view.SemBlurInfo$Builder", clsArr);
                        if (constructorY != null) {
                            try {
                                Object[] objArr = new Object[i12];
                                objArr[0] = 0;
                                objNewInstance = constructorY.newInstance(objArr);
                            } catch (IllegalAccessException e3) {
                                Log.e("SeslSemBlurInfoReflector", "semCreateBlurBuilder IllegalAccessException", e3);
                            } catch (InstantiationException e10) {
                                Log.e("SeslSemBlurInfoReflector", "semCreateBlurBuilder InstantiationException", e10);
                            } catch (InvocationTargetException e11) {
                                Log.e("SeslSemBlurInfoReflector", "semCreateBlurBuilder InvocationTargetException", e11);
                            }
                        }
                        if (objNewInstance != null) {
                            Class cls = Integer.TYPE;
                            methodD = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_setRadius", cls);
                            if (methodD != null) {
                                methodD.setAccessible(true);
                                k9.c.m0(objNewInstance, methodD, 120);
                            }
                            if (k9.a.a0(context)) {
                                i13 = R.color.sesl_popup_menu_blur_background;
                            } else {
                                i13 = R.color.sesl_popup_menu_blur_background_dark;
                            }
                            color = context.getResources().getColor(i13, context.getTheme());
                            methodD2 = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_setBackgroundColor", cls);
                            if (methodD2 != null) {
                                methodD2.setAccessible(true);
                                k9.c.m0(objNewInstance, methodD2, Integer.valueOf(color));
                            }
                            dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.sesl_menu_popup_corner_radius);
                            methodD3 = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_setBackgroundCornerRadius", Float.TYPE);
                            if (methodD3 != null) {
                                methodD3.setAccessible(true);
                                k9.c.m0(objNewInstance, methodD3, Float.valueOf(dimensionPixelSize));
                            }
                            contentView = b0Var.getContentView();
                            methodD4 = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_build", new Class[0]);
                            if (methodD4 != null) {
                                methodD4.setAccessible(true);
                                objM1 = k9.c.m0(objNewInstance, methodD4, new Object[0]);
                                try {
                                    methodC = k9.c.C(View.class, "hidden_semSetBlurInfo", Class.forName("android.view.SemBlurInfo"));
                                    if (methodC != null) {
                                        k9.c.m0(contentView, methodC, objM1);
                                    }
                                } catch (ClassNotFoundException e12) {
                                    Log.e("SeslViewReflector", "semSetBlurInfo ClassNotFoundException", e12);
                                }
                            }
                            l1Var2 = this.f1363i;
                            if (l1Var2 != null) {
                                l1Var2.setOverScrollMode(2);
                            }
                        }
                    }
                }
                z2 = false;
                if (!z2) {
                    Class[] clsArr2 = new Class[i12];
                    clsArr2[0] = Integer.TYPE;
                    constructorY = k9.c.y("android.view.SemBlurInfo$Builder", clsArr2);
                    if (constructorY != null) {
                        Object[] objArr2 = new Object[i12];
                        objArr2[0] = 0;
                        objNewInstance = constructorY.newInstance(objArr2);
                    }
                    if (objNewInstance != null) {
                        Class cls2 = Integer.TYPE;
                        methodD = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_setRadius", cls2);
                        if (methodD != null) {
                            methodD.setAccessible(true);
                            k9.c.m0(objNewInstance, methodD, 120);
                        }
                        if (k9.a.a0(context)) {
                            i13 = R.color.sesl_popup_menu_blur_background;
                        } else {
                            i13 = R.color.sesl_popup_menu_blur_background_dark;
                        }
                        color = context.getResources().getColor(i13, context.getTheme());
                        methodD2 = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_setBackgroundColor", cls2);
                        if (methodD2 != null) {
                            methodD2.setAccessible(true);
                            k9.c.m0(objNewInstance, methodD2, Integer.valueOf(color));
                        }
                        dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.sesl_menu_popup_corner_radius);
                        methodD3 = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_setBackgroundCornerRadius", Float.TYPE);
                        if (methodD3 != null) {
                            methodD3.setAccessible(true);
                            k9.c.m0(objNewInstance, methodD3, Float.valueOf(dimensionPixelSize));
                        }
                        contentView = b0Var.getContentView();
                        methodD4 = k9.c.D("android.view.SemBlurInfo$Builder", "hidden_build", new Class[0]);
                        if (methodD4 != null) {
                            methodD4.setAccessible(true);
                            objM1 = k9.c.m0(objNewInstance, methodD4, new Object[0]);
                            methodC = k9.c.C(View.class, "hidden_semSetBlurInfo", Class.forName("android.view.SemBlurInfo"));
                            if (methodC != null) {
                                k9.c.m0(contentView, methodC, objM1);
                            }
                        }
                        l1Var2 = this.f1363i;
                        if (l1Var2 != null) {
                            l1Var2.setOverScrollMode(2);
                        }
                    }
                }
            }
        }
        b0Var.setWidth(i10);
        b0Var.setHeight(i23);
        u1.b(b0Var, true);
        b0Var.setOutsideTouchable(true);
        b0Var.setTouchInterceptor(this.w);
        u1.a(b0Var, this.B);
        c1.n.a(b0Var, this.f1373s, this.f1366l, this.f1367m, this.f1370p);
        this.f1363i.setSelection(-1);
        if ((!this.C || this.f1363i.isInTouchMode()) && (l1Var = this.f1363i) != null) {
            l1Var.setListSelectionHidden(true);
            l1Var.requestLayout();
        }
        if (this.C) {
            return;
        }
        this.f1379z.post(this.f1378y);
    }
}
