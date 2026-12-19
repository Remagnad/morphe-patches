package d4;

import android.graphics.PointF;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class i extends l {
    public i(List list) {
        super(list);
    }

    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        return Float.valueOf(m(aVar, f10));
    }

    public final float l() {
        return m(b(), d());
    }

    public final float m(n4.a aVar, float f10) {
        Float f11;
        if (aVar.f18032b == null || aVar.f18033c == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        fe.g gVar = this.f8288e;
        Object obj = aVar.f18032b;
        if (gVar != null && (f11 = (Float) gVar.f(aVar.f18037g, aVar.f18038h.floatValue(), (Float) obj, (Float) aVar.f18033c, f10, e(), this.f8287d)) != null) {
            return f11.floatValue();
        }
        if (aVar.f18039i == -3987645.8f) {
            aVar.f18039i = ((Float) obj).floatValue();
        }
        float f12 = aVar.f18039i;
        if (aVar.f18040j == -3987645.8f) {
            aVar.f18040j = ((Float) aVar.f18033c).floatValue();
        }
        float f13 = aVar.f18040j;
        PointF pointF = m4.e.f17428a;
        return com.honeyspace.ui.common.parser.a.c(f13, f12, f10, f12);
    }
}
