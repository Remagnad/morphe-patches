package n4;

import a4.j;
import android.graphics.PointF;
import android.view.animation.Interpolator;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f18031a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f18032b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f18033c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Interpolator f18034d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Interpolator f18035e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Interpolator f18036f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f18037g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Float f18038h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f18039i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f18040j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18041k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f18042l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f18043m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f18044n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public PointF f18045o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public PointF f18046p;

    public a(j jVar, Object obj, Object obj2, Interpolator interpolator, float f10, Float f11) {
        this.f18039i = -3987645.8f;
        this.f18040j = -3987645.8f;
        this.f18041k = 784923401;
        this.f18042l = 784923401;
        this.f18043m = Float.MIN_VALUE;
        this.f18044n = Float.MIN_VALUE;
        this.f18045o = null;
        this.f18046p = null;
        this.f18031a = jVar;
        this.f18032b = obj;
        this.f18033c = obj2;
        this.f18034d = interpolator;
        this.f18035e = null;
        this.f18036f = null;
        this.f18037g = f10;
        this.f18038h = f11;
    }

    public final float a() {
        j jVar = this.f18031a;
        if (jVar == null) {
            return 1.0f;
        }
        if (this.f18044n == Float.MIN_VALUE) {
            if (this.f18038h == null) {
                this.f18044n = 1.0f;
            } else {
                this.f18044n = ((this.f18038h.floatValue() - this.f18037g) / (jVar.f95l - jVar.f94k)) + b();
            }
        }
        return this.f18044n;
    }

    public final float b() {
        j jVar = this.f18031a;
        if (jVar == null) {
            return 0.0f;
        }
        if (this.f18043m == Float.MIN_VALUE) {
            float f10 = jVar.f94k;
            this.f18043m = (this.f18037g - f10) / (jVar.f95l - f10);
        }
        return this.f18043m;
    }

    public final boolean c() {
        return this.f18034d == null && this.f18035e == null && this.f18036f == null;
    }

    public final String toString() {
        return "Keyframe{startValue=" + this.f18032b + ", endValue=" + this.f18033c + ", startFrame=" + this.f18037g + ", endFrame=" + this.f18038h + ", interpolator=" + this.f18034d + '}';
    }

    public a(j jVar, Object obj, Object obj2, Interpolator interpolator, Interpolator interpolator2, float f10) {
        this.f18039i = -3987645.8f;
        this.f18040j = -3987645.8f;
        this.f18041k = 784923401;
        this.f18042l = 784923401;
        this.f18043m = Float.MIN_VALUE;
        this.f18044n = Float.MIN_VALUE;
        this.f18045o = null;
        this.f18046p = null;
        this.f18031a = jVar;
        this.f18032b = obj;
        this.f18033c = obj2;
        this.f18034d = null;
        this.f18035e = interpolator;
        this.f18036f = interpolator2;
        this.f18037g = f10;
        this.f18038h = null;
    }

    public a(j jVar, PointF pointF, PointF pointF2, Interpolator interpolator, Interpolator interpolator2, Interpolator interpolator3, float f10, Float f11) {
        this.f18039i = -3987645.8f;
        this.f18040j = -3987645.8f;
        this.f18041k = 784923401;
        this.f18042l = 784923401;
        this.f18043m = Float.MIN_VALUE;
        this.f18044n = Float.MIN_VALUE;
        this.f18045o = null;
        this.f18046p = null;
        this.f18031a = jVar;
        this.f18032b = pointF;
        this.f18033c = pointF2;
        this.f18034d = interpolator;
        this.f18035e = interpolator2;
        this.f18036f = interpolator3;
        this.f18037g = f10;
        this.f18038h = f11;
    }

    public a(Object obj) {
        this.f18039i = -3987645.8f;
        this.f18040j = -3987645.8f;
        this.f18041k = 784923401;
        this.f18042l = 784923401;
        this.f18043m = Float.MIN_VALUE;
        this.f18044n = Float.MIN_VALUE;
        this.f18045o = null;
        this.f18046p = null;
        this.f18031a = null;
        this.f18032b = obj;
        this.f18033c = obj;
        this.f18034d = null;
        this.f18035e = null;
        this.f18036f = null;
        this.f18037g = Float.MIN_VALUE;
        this.f18038h = Float.valueOf(Float.MAX_VALUE);
    }
}
