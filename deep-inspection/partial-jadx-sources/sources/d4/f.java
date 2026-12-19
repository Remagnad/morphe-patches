package d4;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class f extends l {
    public f(List list) {
        super(list);
    }

    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        return Integer.valueOf(l(aVar, f10));
    }

    public final int l(n4.a aVar, float f10) {
        Integer num;
        if (aVar.f18032b == null || aVar.f18033c == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        fe.g gVar = this.f8288e;
        Object obj = aVar.f18032b;
        return (gVar == null || (num = (Integer) gVar.f(aVar.f18037g, aVar.f18038h.floatValue(), (Integer) obj, (Integer) aVar.f18033c, f10, e(), this.f8287d)) == null) ? k9.a.y(m4.e.b(f10, 0.0f, 1.0f), ((Integer) obj).intValue(), ((Integer) aVar.f18033c).intValue()) : num.intValue();
    }
}
