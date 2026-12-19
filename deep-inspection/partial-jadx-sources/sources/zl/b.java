package zl;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.samsung.context.sdk.samsunganalytics.BuildConfig;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.sec.android.app.launcher.R;
import gi.k;
import h0.e;
import hn.g;
import in.c;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import ki.d;
import s2.a0;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b implements c, in.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static e f26447a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static Bundle f26448b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Thread.UncaughtExceptionHandler f26449c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f26450d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static int f26451e = 1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int[] f26452f = {1};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int[] f26453g = {1, 0, 6};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static long f26454h;

    public b() {
    }

    public b(q.a aVar) {
        k.G(aVar);
    }

    public static a0 E(Context context) {
        k.m(context, "context");
        String string = context.getResources().getString(R.string.tts_button);
        k.l(string, "context.resources.getString(R.string.tts_button)");
        return new a0(string);
    }

    public static boolean F() {
        return d.f16556e;
    }

    public static boolean G() {
        return d.f16554c;
    }

    public static boolean H() {
        return d.f16555d;
    }

    public static int I() {
        Field fieldB = k9.c.B(Build.VERSION.class, "SEM_PLATFORM_INT");
        if (fieldB == null || !(k9.c.u(null, fieldB) instanceof Integer)) {
            return -1;
        }
        return ((Integer) k9.c.u(null, fieldB)).intValue();
    }

    /* JADX WARN: Code duplicated, block: B:13:0x003f  */
    /* JADX WARN: Code duplicated, block: B:8:0x0025  */
    public static int J(Context context, int i6, int i10) {
        float fraction;
        k.m(context, "context");
        Resources resources = context.getResources();
        int i11 = resources.getConfiguration().orientation;
        if (i10 == 1) {
            if (i11 == 2) {
                boolean z2 = ki.c.f16551a;
                if (ki.b.c()) {
                    fraction = resources.getFraction(R.fraction.panel_icon_size_when_single_column_land, i6, 1);
                } else {
                    fraction = resources.getFraction(R.fraction.panel_icon_size_when_single_column, i6, 1);
                }
            } else {
                fraction = resources.getFraction(R.fraction.panel_icon_size_when_single_column, i6, 1);
            }
        } else if (i11 == 2) {
            boolean z3 = ki.c.f16551a;
            if (ki.b.c()) {
                fraction = resources.getFraction(R.fraction.panel_icon_size_land, i6, 1);
            } else {
                fraction = resources.getFraction(R.fraction.panel_icon_size, i6, 1);
            }
        } else {
            fraction = resources.getFraction(R.fraction.panel_icon_size, i6, 1);
        }
        return (int) fraction;
    }

    public static int K(Context context) {
        k.m(context, "context");
        int identifier = context.getResources().getIdentifier("status_bar_height", "dimen", "android");
        if (identifier > 0) {
            return context.getResources().getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static String L() {
        Object objM0 = k9.c.m0(null, k9.c.D("com.samsung.sesl.feature.SemCscFeature", "hidden_getString", String.class, String.class), "CscFeature_Calendar_SetColorOfDays", "XXXXXXR");
        return objM0 instanceof String ? (String) objM0 : "XXXXXXR";
    }

    public static boolean M(Context context) {
        k.m(context, "context");
        return (context.getResources().getConfiguration().uiMode & 48) == 32;
    }

    public static boolean N() {
        Method methodU = k9.c.U("com.samsung.android.view.SemWindowManager", "isTableMode", new Class[0]);
        if (methodU == null) {
            return false;
        }
        Method methodU2 = k9.c.U("com.samsung.android.view.SemWindowManager", "getInstance", new Class[0]);
        Object obj = null;
        if (methodU2 != null) {
            Object objM0 = k9.c.m0(null, methodU2, new Object[0]);
            if (objM0.getClass().getName().equals("com.samsung.android.view.SemWindowManager")) {
                obj = objM0;
            }
        }
        Object objM1 = k9.c.m0(obj, methodU, new Object[0]);
        if (objM1 instanceof Boolean) {
            return ((Boolean) objM1).booleanValue();
        }
        return false;
    }

    public static Bundle O(e eVar) {
        String strValueOf;
        Bundle bundle = new Bundle();
        bundle.putString("serviceId", (String) eVar.f12593d);
        Context context = (Context) eVar.f12592c;
        bundle.putString("serviceVersion", k9.a.O(context));
        bundle.putString("serviceAgreeType", eVar.g());
        bundle.putString(Preferences.PREFS_KEY_DID, (String) eVar.f12596g);
        bundle.putString("trackingId", (String) eVar.f12597h);
        try {
            strValueOf = String.valueOf(BuildConfig.VERSION_CODE);
        } catch (Exception unused) {
            strValueOf = "";
        }
        bundle.putString("sdkVersion", strValueOf);
        bundle.putString("sdkType", "S");
        bundle.putString("pkgName", context.getPackageName());
        bundle.putBoolean("wifiOnly", eVar.f12591b);
        s.M("generated SR object");
        return bundle;
    }

    public static long P() {
        return en.d.a();
    }

    public static void Q() {
        try {
            synchronized (b.class) {
                f26448b = O(f26447a);
                oc.a.t().o(new am.a(f26447a, f26448b));
            }
        } catch (Exception e3) {
            s.o("failed to setConfiguration" + e3);
        }
    }

    public static final void R(int i6, View view) {
        k.m(view, "view");
        if (view.getLayoutParams() != null) {
            view.getLayoutParams().height = i6;
        }
    }

    public static final void S(View view, int i6) {
        k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams2).setMarginStart(i6);
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
            k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).setMarginStart(i6);
        }
    }

    public static final void T(View view, int i6) {
        k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams2).topMargin = i6;
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
            k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).topMargin = i6;
        }
    }

    public static final void U(View view, int i6) {
        k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        }
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        marginLayoutParams.topMargin = i6;
        view.setLayoutParams(marginLayoutParams);
    }

    public static final void V(int i6, View view) {
        k.m(view, "view");
        if (view.getLayoutParams() != null) {
            view.getLayoutParams().width = i6;
        }
    }

    public static int W(Context context, int i6) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(android.R.style.Animation.Activity, new int[]{i6});
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, -1);
        typedArrayObtainStyledAttributes.recycle();
        return resourceId;
    }

    @Override // in.c
    public abstract short A();

    @Override // in.c
    public abstract Object B(gn.a aVar);

    @Override // in.c
    public abstract float C();

    @Override // in.c
    public abstract double D();

    @Override // in.c
    public abstract boolean b();

    @Override // in.c
    public abstract char c();

    @Override // in.a
    public char d(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return c();
    }

    @Override // in.a
    public short e(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return A();
    }

    @Override // in.a
    public String g(hn.b bVar, int i6) {
        k.m(bVar, "descriptor");
        return q();
    }

    @Override // in.a
    public double h(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return D();
    }

    @Override // in.c
    public abstract int k();

    @Override // in.a
    public boolean n(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return b();
    }

    @Override // in.a
    public Object p(g gVar, int i6, gn.a aVar, Object obj) {
        k.m(gVar, "descriptor");
        k.m(aVar, "deserializer");
        return B(aVar);
    }

    @Override // in.c
    public abstract String q();

    @Override // in.c
    public abstract long r();

    @Override // in.a
    public long u(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return r();
    }

    @Override // in.a
    public int v(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return k();
    }

    @Override // in.c
    public abstract byte x();

    @Override // in.a
    public float y(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return C();
    }

    @Override // in.a
    public byte z(g gVar, int i6) {
        k.m(gVar, "descriptor");
        return x();
    }
}
