package re;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Insets;
import android.graphics.Rect;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.WindowMetrics;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static b f21652f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f21653a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Rect f21654b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21655c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f21656d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f21657e;

    public b(Context context) {
        k.l(Insets.NONE, "NONE");
        k.l(Insets.NONE, "NONE");
        k.l(Insets.NONE, "NONE");
        Configuration configuration = new Configuration(context.getApplicationContext().getResources().getConfiguration());
        Rect rect = new Rect();
        this.f21654b = rect;
        this.f21655c = context.getResources().getDisplayMetrics().widthPixels;
        this.f21656d = context.getResources().getDisplayMetrics().heightPixels;
        this.f21657e = 1;
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        this.f21653a = configuration.densityDpi / 420.0f;
        WindowMetrics currentWindowMetrics = ((WindowManager) systemService).getCurrentWindowMetrics();
        rect.set(currentWindowMetrics.getBounds());
        k.l(currentWindowMetrics.getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars()), "windowInsets.getInsetsIg…Insets.Type.systemBars())");
        k.l(currentWindowMetrics.getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.displayCutout()), "windowInsets.getInsetsIg…layCutout()\n            )");
        k.l(currentWindowMetrics.getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout()), "windowInsets.getInsetsIg…layCutout()\n            )");
        this.f21657e = configuration.orientation;
    }
}
