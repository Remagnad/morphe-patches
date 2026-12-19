package d4;

import android.graphics.Path;
import android.graphics.PointF;

/* JADX INFO: loaded from: classes.dex */
public final class m extends n4.a {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Path f8302q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final n4.a f8303r;

    public m(a4.j jVar, n4.a aVar) {
        super(jVar, (PointF) aVar.f18032b, (PointF) aVar.f18033c, aVar.f18034d, aVar.f18035e, aVar.f18036f, aVar.f18037g, aVar.f18038h);
        this.f8303r = aVar;
        d();
    }

    public final void d() {
        Object obj;
        Object obj2 = this.f18033c;
        Object obj3 = this.f18032b;
        boolean z2 = (obj2 == null || obj3 == null || !((PointF) obj3).equals(((PointF) obj2).x, ((PointF) obj2).y)) ? false : true;
        if (obj3 == null || (obj = this.f18033c) == null || z2) {
            return;
        }
        PointF pointF = (PointF) obj3;
        PointF pointF2 = (PointF) obj;
        n4.a aVar = this.f8303r;
        PointF pointF3 = aVar.f18045o;
        PointF pointF4 = aVar.f18046p;
        m4.f fVar = m4.g.f17430a;
        Path path = new Path();
        path.moveTo(pointF.x, pointF.y);
        if (pointF3 == null || pointF4 == null || (pointF3.length() == 0.0f && pointF4.length() == 0.0f)) {
            path.lineTo(pointF2.x, pointF2.y);
        } else {
            float f10 = pointF3.x + pointF.x;
            float f11 = pointF.y + pointF3.y;
            float f12 = pointF2.x;
            float f13 = f12 + pointF4.x;
            float f14 = pointF2.y;
            path.cubicTo(f10, f11, f13, f14 + pointF4.y, f12, f14);
        }
        this.f8302q = path;
    }
}
