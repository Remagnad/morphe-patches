package hk;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.os.IBinder;
import android.provider.Settings;
import android.util.SparseIntArray;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public abstract class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f13924a = new SparseIntArray();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final SparseIntArray f13925b = new SparseIntArray();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final SparseIntArray f13926c = new SparseIntArray();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final SparseIntArray f13927d = new SparseIntArray();

    public static int a(Context context) {
        return context.getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_height_with_padding);
    }

    public static int b(Context context, boolean z2) {
        SparseIntArray sparseIntArray;
        boolean zJ = j(context);
        int i6 = context.getResources().getConfiguration().densityDpi;
        SparseIntArray sparseIntArray2 = f13927d;
        SparseIntArray sparseIntArray3 = f13925b;
        SparseIntArray sparseIntArray4 = f13926c;
        SparseIntArray sparseIntArray5 = f13924a;
        if (z2) {
            sparseIntArray = zJ ? sparseIntArray2 : sparseIntArray3;
        } else {
            sparseIntArray = zJ ? sparseIntArray4 : sparseIntArray5;
        }
        int i10 = sparseIntArray.get(i6);
        if (i10 == 0) {
            if (zn.a.f26468t == null) {
                zn.a.f26468t = new zh.a(2);
            }
            zh.a aVar = zn.a.f26468t;
            if (gi.k.f12237e == null) {
                gi.k.f12237e = new bk.a(10);
            }
            bk.a aVar2 = gi.k.f12237e;
            aVar2.getClass();
            Object objInvokeStaticMethod = aVar2.invokeStaticMethod("checkService", new Class[]{String.class}, "window");
            bk.b bVar = new bk.b(aVar.c(objInvokeStaticMethod == null ? null : (IBinder) objInvokeStaticMethod));
            Point point = new Point();
            bVar.invokeNormalMethod(bVar.f3877h, "getBaseDisplaySize", new Class[]{Integer.TYPE, Point.class}, 0, point);
            i10 = z2 ? point.x : point.y;
            if (!z2) {
                sparseIntArray2 = zJ ? sparseIntArray4 : sparseIntArray5;
            } else if (!zJ) {
                sparseIntArray2 = sparseIntArray3;
            }
            sparseIntArray2.put(i6, i10);
        }
        int iE = e(context);
        if (iE <= 0) {
            iE = context.getResources().getDimensionPixelSize(R.dimen.setting_handle_bottom_margin);
        }
        return ((i10 - iE) - (f(context) + a(context))) - context.getResources().getDimensionPixelSize(R.dimen.settings_handle_bottom_margin);
    }

    public static int c(Context context) {
        return b(context, xj.a.f25723i && context.getResources().getConfiguration().orientation == 2);
    }

    public static int d(Context context, int i6) {
        return b(context, xj.a.f25723i && i6 == 2);
    }

    public static int e(Context context) {
        int identifier;
        Resources resources = context.getResources();
        Resources resources2 = context.getResources();
        int identifier2 = resources2.getIdentifier("config_showNavigationBar", "bool", "android");
        if ((identifier2 <= 0 ? false : resources2.getBoolean(identifier2)) && (identifier = resources.getIdentifier("navigation_bar_height", "dimen", "android")) > 0) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static int f(Context context) {
        int identifier = context.getResources().getIdentifier("status_bar_height", "dimen", "android");
        if (identifier > 0) {
            return context.getResources().getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static int g(Context context) {
        int identifier;
        Resources resources = context.getResources();
        if ((Settings.Global.getInt(context.getContentResolver(), "task_bar", -1) == 1) && (identifier = resources.getIdentifier("task_bar_height", "dimen", "android")) > 0) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static boolean h(Resources resources) {
        int identifier = resources.getIdentifier("config_showNavigationBar", "bool", "android");
        return identifier > 0 && resources.getBoolean(identifier);
    }

    public static boolean i(Context context) {
        return context.getResources().getConfiguration().semDesktopModeEnabled == 1 && !zn.a.L(context);
    }

    public static boolean j(Context context) {
        return k(context.getResources().getConfiguration());
    }

    public static boolean k(Configuration configuration) {
        return hi.a.D0(configuration) == 5;
    }

    public static boolean l(Context context) {
        return (context.getResources().getConfiguration().uiMode & 48) == 32;
    }

    public static boolean m(Context context) {
        return android.support.v4.media.e.i(context) == 1;
    }

    public static int n(Context context, float f10) {
        return (int) (((f10 * c(context)) / 100.0f) + 0.5f);
    }

    public static float o(Context context, int i6) {
        return (i6 * 100.0f) / c(context);
    }
}
