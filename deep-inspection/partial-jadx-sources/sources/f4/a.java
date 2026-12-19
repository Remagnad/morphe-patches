package f4;

import android.graphics.PointF;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PointF f10305a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final PointF f10306b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final PointF f10307c;

    public a() {
        this.f10305a = new PointF();
        this.f10306b = new PointF();
        this.f10307c = new PointF();
    }

    public final String toString() {
        PointF pointF = this.f10307c;
        PointF pointF2 = this.f10305a;
        PointF pointF3 = this.f10306b;
        return String.format("v=%.2f,%.2f cp1=%.2f,%.2f cp2=%.2f,%.2f", Float.valueOf(pointF.x), Float.valueOf(pointF.y), Float.valueOf(pointF2.x), Float.valueOf(pointF2.y), Float.valueOf(pointF3.x), Float.valueOf(pointF3.y));
    }

    public a(PointF pointF, PointF pointF2, PointF pointF3) {
        this.f10305a = pointF;
        this.f10306b = pointF2;
        this.f10307c = pointF3;
    }
}
