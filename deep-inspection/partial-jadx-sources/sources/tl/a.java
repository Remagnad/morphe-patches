package tl;

import android.content.Context;
import android.graphics.Insets;
import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.WindowMetrics;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23314a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f23315b;

    public a(Context context) {
        k.m(context, "context");
        this.f23315b = context;
    }

    public final Rect a() {
        int i6 = this.f23314a;
        Context context = this.f23315b;
        switch (i6) {
            case 0:
                DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
                return new Rect(0, 0, displayMetrics.widthPixels, displayMetrics.heightPixels);
            default:
                Object systemService = context.getSystemService("window");
                k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
                WindowMetrics maximumWindowMetrics = ((WindowManager) systemService).getMaximumWindowMetrics();
                k.l(maximumWindowMetrics, "windowManager.maximumWindowMetrics");
                Rect rect = new Rect(maximumWindowMetrics.getBounds());
                Insets insets = maximumWindowMetrics.getWindowInsets().getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                k.l(insets, "maximumWindowMetrics.win…displayCutout()\n        )");
                rect.left += insets.left;
                rect.top += insets.top;
                rect.right -= insets.right;
                rect.bottom -= insets.bottom;
                return rect;
        }
    }
}
