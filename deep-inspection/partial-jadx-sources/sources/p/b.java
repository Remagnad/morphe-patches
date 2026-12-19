package p;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final double f19573a = Math.cos(Math.toRadians(45.0d));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ int f19574b = 0;

    public static float a(float f10, float f11, boolean z2) {
        if (!z2) {
            return f10 * 1.5f;
        }
        return (float) (((1.0d - f19573a) * ((double) f11)) + ((double) (f10 * 1.5f)));
    }
}
