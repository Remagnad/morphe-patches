package d4;

import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PointF;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class n extends l {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PointF f8304i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float[] f8305j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PathMeasure f8306k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public m f8307l;

    public n(List list) {
        super(list);
        this.f8304i = new PointF();
        this.f8305j = new float[2];
        this.f8306k = new PathMeasure();
    }

    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        PointF pointF;
        m mVar = (m) aVar;
        Path path = mVar.f8302q;
        if (path == null) {
            return (PointF) aVar.f18032b;
        }
        fe.g gVar = this.f8288e;
        if (gVar != null && (pointF = (PointF) gVar.f(mVar.f18037g, mVar.f18038h.floatValue(), (PointF) mVar.f18032b, (PointF) mVar.f18033c, e(), f10, this.f8287d)) != null) {
            return pointF;
        }
        m mVar2 = this.f8307l;
        PathMeasure pathMeasure = this.f8306k;
        if (mVar2 != mVar) {
            pathMeasure.setPath(path, false);
            this.f8307l = mVar;
        }
        float length = pathMeasure.getLength() * f10;
        float[] fArr = this.f8305j;
        pathMeasure.getPosTan(length, fArr, null);
        PointF pointF2 = this.f8304i;
        pointF2.set(fArr[0], fArr[1]);
        return pointF2;
    }
}
