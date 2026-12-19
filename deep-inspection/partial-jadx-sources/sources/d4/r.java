package d4;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class r extends l {
    public r(List list) {
        super(list);
    }

    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        Object obj;
        fe.g gVar = this.f8288e;
        Object obj2 = aVar.f18032b;
        if (gVar == null) {
            return (f10 != 1.0f || (obj = aVar.f18033c) == null) ? (f4.b) obj2 : (f4.b) obj;
        }
        float f11 = aVar.f18037g;
        Float f12 = aVar.f18038h;
        float fFloatValue = f12 == null ? Float.MAX_VALUE : f12.floatValue();
        f4.b bVar = (f4.b) obj2;
        Object obj3 = aVar.f18033c;
        return (f4.b) gVar.f(f11, fFloatValue, bVar, obj3 == null ? bVar : (f4.b) obj3, f10, d(), this.f8287d);
    }
}
