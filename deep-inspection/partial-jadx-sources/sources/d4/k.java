package d4;

import android.graphics.PointF;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class k extends l {
    public k(List list) {
        super(list);
    }

    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        return Integer.valueOf(l(aVar, f10));
    }

    public final int l(n4.a aVar, float f10) {
        Integer num;
        Object obj = aVar.f18032b;
        if (obj == null || aVar.f18033c == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        fe.g gVar = this.f8288e;
        if (gVar != null && (num = (Integer) gVar.f(aVar.f18037g, aVar.f18038h.floatValue(), (Integer) obj, (Integer) aVar.f18033c, f10, e(), this.f8287d)) != null) {
            return num.intValue();
        }
        if (aVar.f18041k == 784923401) {
            aVar.f18041k = ((Integer) obj).intValue();
        }
        int i6 = aVar.f18041k;
        if (aVar.f18042l == 784923401) {
            aVar.f18042l = ((Integer) aVar.f18033c).intValue();
        }
        int i10 = aVar.f18042l;
        PointF pointF = m4.e.f17428a;
        return (int) ((f10 * (i10 - i6)) + i6);
    }
}
