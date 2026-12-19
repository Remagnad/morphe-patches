package h4;

import android.graphics.PointF;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f12703a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public PointF f12704b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f12705c;

    public k(PointF pointF, boolean z2, List list) {
        this.f12704b = pointF;
        this.f12705c = z2;
        this.f12703a = new ArrayList(list);
    }

    public final void a(float f10, float f11) {
        if (this.f12704b == null) {
            this.f12704b = new PointF();
        }
        this.f12704b.set(f10, f11);
    }

    public final String toString() {
        return "ShapeData{numCurves=" + this.f12703a.size() + "closed=" + this.f12705c + '}';
    }

    public k() {
        this.f12703a = new ArrayList();
    }
}
