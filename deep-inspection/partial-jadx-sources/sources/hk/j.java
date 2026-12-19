package hk;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.util.Log;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public abstract class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static int f13888a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f13889b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f13890c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f13891d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f13892e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static boolean f13893f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static boolean f13894g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static boolean f13895h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static boolean f13896i = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static boolean f13897j = false;

    public static int a(Context context) {
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.trigger_layout_height);
        if (l()) {
            dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.trigger_layout_height_top_main);
            if (y.j(context)) {
                dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.trigger_layout_height_sub_display);
            }
        }
        return f(context) + dimensionPixelSize;
    }

    public static int b(Context context) {
        return f(context) + ((l() && y.j(context)) ? context.getResources().getDimensionPixelSize(R.dimen.default_edge_height_sub_display) : context.getResources().getDimensionPixelSize(R.dimen.default_edge_height));
    }

    public static int c(Context context) {
        return f(context) + ((l() && y.j(context)) ? context.getResources().getDimensionPixelSize(R.dimen.default_wide_edge_width_sub_display) : context.getResources().getDimensionPixelSize(R.dimen.default_wide_edge_width));
    }

    public static boolean d() {
        return f13892e;
    }

    public static int e(Context context) {
        return f(context) + (l() ? context.getResources().getDimensionPixelSize(R.dimen.default_edge_height_land_top_main) : context.getResources().getDimensionPixelSize(R.dimen.default_edge_height_land));
    }

    public static int f(Context context) {
        return context.getResources().getDimensionPixelSize(R.dimen.panel_shadow_oneline_width) * 2;
    }

    public static int g(Context context) {
        int i6;
        float f10;
        float f11;
        int i10;
        int i11 = (-f(context)) / 2;
        if (!xj.a.f25724j || y.j(context)) {
            return f.b().a().getResources().getDimensionPixelSize(R.dimen.phone_floating_end_margin) + i11;
        }
        Rect rect = p.f13903a;
        int i12 = f13888a;
        if (i12 == 1 && (i10 = rect.right) != 0) {
            f10 = i10;
            f11 = f.b().f13878c;
        } else {
            if (i12 != 0 || (i6 = rect.left) == 0) {
                return i11 + f.b().a().getResources().getDimensionPixelSize(R.dimen.tab_floating_end_margin);
            }
            f10 = i6;
            f11 = f.b().f13878c;
        }
        return i11 + ((int) (f10 / f11));
    }

    public static boolean h(Context context) {
        if (!context.getSharedPreferences("cocktailbar_shared_prefs", 0).getBoolean("edge_first_use_help", true)) {
            return false;
        }
        Log.i("Edge.CocktailUtils", " Edge First Use Help enabled");
        return true;
    }

    public static boolean i(Context context, yj.b bVar) {
        if (!"com.sec.android.app.quicktool".equals(bVar.f())) {
            return true;
        }
        if (tm.a.f23325j == null) {
            tm.a.f23325j = Boolean.valueOf(context.getPackageManager().hasSystemFeature("android.hardware.sensor.compass"));
        }
        return tm.a.f23325j.booleanValue();
    }

    public static boolean j(Context context) {
        if (hi.a.o0(context) && !f13893f && f13894g) {
            return context.getResources().getConfiguration().semDesktopModeEnabled == 1 && !f13895h;
        }
        return true;
    }

    public static boolean k(Context context) {
        boolean z2 = !hi.a.o0(context);
        boolean z3 = !zn.a.I(context);
        boolean zI = y.i(context);
        if (!z2 && !z3 && !zI) {
            return false;
        }
        oc.a.r().getClass();
        oc.a.C(context, "Edge.CocktailUtils", "isStopService : " + z2 + " " + z3 + " " + zI);
        return true;
    }

    public static boolean l() {
        return xj.a.f25726l || xj.a.f25727m;
    }

    public static SharedPreferences.Editor m(Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("cocktailbar_shared_prefs", 0).edit();
        editorEdit.putBoolean("setting_migrated", true);
        return editorEdit;
    }

    public static void n() {
        f13893f = false;
    }

    public static void o() {
        f13894g = true;
    }

    public static void p(Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("cocktailbar_shared_prefs", 0).edit();
        editorEdit.putBoolean("edge_first_use_help", false);
        editorEdit.apply();
    }

    public static void q() {
        f13892e = false;
    }

    public static void r(boolean z2) {
        f13897j = z2;
    }

    public static void s(Context context, boolean z2) {
        SALogging sALoggingHelper = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getSALoggingHelper();
        if (z2) {
            sALoggingHelper.loggingForStartDeX(SALogging.Constants.Event.START_NEW_DEX);
        }
        f13895h = z2;
    }
}
