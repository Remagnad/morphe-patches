package e6;

import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final LinearInterpolator f9219a = new LinearInterpolator();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final o1.b f9220b = new o1.b();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final o1.a f9221c = new o1.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final o1.c f9222d = new o1.c();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final DecelerateInterpolator f9223e = new DecelerateInterpolator();

    public static float a(float f10, float f11, float f12, float f13, float f14) {
        if (f14 < f12) {
            return f10;
        }
        return f14 > f13 ? f11 : com.honeyspace.ui.common.parser.a.c(f11, f10, (f14 - f12) / (f13 - f12), f10);
    }

    public static int b(float f10, int i6, int i10) {
        return Math.round(f10 * (i10 - i6)) + i6;
    }
}
