package o4;

import android.graphics.Path;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.BounceInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.PathInterpolator;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final PathInterpolator f18545a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final PathInterpolator f18546b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final PathInterpolator f18547c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final PathInterpolator f18548d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final LinearInterpolator f18549e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final PathInterpolator f18550f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final PathInterpolator f18551g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final PathInterpolator f18552h;

    static {
        Path path = new Path();
        path.moveTo(0.0f, 0.0f);
        path.cubicTo(0.05f, 0.0f, 0.133333f, 0.06f, 0.166666f, 0.4f);
        path.cubicTo(0.208333f, 0.82f, 0.25f, 1.0f, 1.0f, 1.0f);
        f18545a = new PathInterpolator(path);
        new PathInterpolator(0.3f, 0.0f, 0.8f, 0.15f);
        new PathInterpolator(0.05f, 0.7f, 0.1f, 1.0f);
        f18546b = new PathInterpolator(0.2f, 0.0f, 0.0f, 1.0f);
        f18547c = new PathInterpolator(0.3f, 0.0f, 1.0f, 1.0f);
        f18548d = new PathInterpolator(0.0f, 0.0f, 0.0f, 1.0f);
        new PathInterpolator(0.4f, 0.0f, 0.2f, 1.0f);
        new PathInterpolator(0.4f, 0.0f, 1.0f, 1.0f);
        PathInterpolator pathInterpolator = new PathInterpolator(0.0f, 0.0f, 0.2f, 1.0f);
        f18549e = new LinearInterpolator();
        f18550f = pathInterpolator;
        new PathInterpolator(0.8f, 0.0f, 0.6f, 1.0f);
        new PathInterpolator(0.8f, 0.0f, 1.0f, 1.0f);
        f18551g = new PathInterpolator(0.4f, 0.0f, 1.0f, 1.0f);
        f18552h = new PathInterpolator(0.0f, 0.0f, 0.8f, 1.0f);
        new AccelerateInterpolator();
        new AccelerateDecelerateInterpolator();
        new DecelerateInterpolator(2.5f);
        new PathInterpolator(0.4f, 0.0f, 0.6f, 1.0f);
        new PathInterpolator(0.4f, 0.0f, 0.2f, 1.4f);
        new PathInterpolator(0.4f, 0.0f, 0.2f, 1.1f);
        new PathInterpolator(0.3f, 0.0f, 0.5f, 1.0f);
        new BounceInterpolator();
        new PathInterpolator(0.4f, 0.0f, 0.2f, 1.0f);
        new PathInterpolator(0.3f, 0.0f, 0.1f, 1.0f);
        new PathInterpolator(0.9f, 0.0f, 0.7f, 1.0f);
    }
}
