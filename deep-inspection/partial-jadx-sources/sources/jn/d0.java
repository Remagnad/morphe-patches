package jn;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d0 implements gn.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final gn.b f15763a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final gn.b f15764b;

    public d0(gn.b bVar, gn.b bVar2) {
        this.f15763a = bVar;
        this.f15764b = bVar2;
    }

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        l0 l0Var = (l0) this;
        hn.h hVar = l0Var.f15804d;
        in.a aVarI = cVar.i(hVar);
        aVarI.t();
        Object objP = f1.f15777a;
        Object objP2 = objP;
        while (true) {
            int iA = aVarI.a(hVar);
            if (iA == -1) {
                aVarI.f(hVar);
                Object obj = f1.f15777a;
                if (objP == obj) {
                    throw new gn.g("Element 'key' is missing");
                }
                if (objP2 == obj) {
                    throw new gn.g("Element 'value' is missing");
                }
                switch (l0Var.f15803c) {
                    case 0:
                        return new j0(objP, objP2);
                    default:
                        return new mm.f(objP, objP2);
                }
            }
            if (iA == 0) {
                objP = aVarI.p(hVar, 0, this.f15763a, null);
            } else {
                if (iA != 1) {
                    throw new gn.g(android.support.v4.media.e.l("Invalid index: ", iA));
                }
                objP2 = aVarI.p(hVar, 1, this.f15764b, null);
            }
        }
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        Object key;
        Object value;
        gi.k.m(dVar, "encoder");
        l0 l0Var = (l0) this;
        hn.h hVar = l0Var.f15804d;
        ln.m mVarA = ((ln.m) dVar).a(hVar);
        int i6 = l0Var.f15803c;
        switch (i6) {
            case 0:
                Map.Entry entry = (Map.Entry) obj;
                gi.k.m(entry, "$this$key");
                key = entry.getKey();
                break;
            default:
                mm.f fVar = (mm.f) obj;
                gi.k.m(fVar, "$this$key");
                key = fVar.f17966e;
                break;
        }
        mVarA.k(hVar, 0, this.f15763a, key);
        switch (i6) {
            case 0:
                Map.Entry entry2 = (Map.Entry) obj;
                gi.k.m(entry2, "$this$value");
                value = entry2.getValue();
                break;
            default:
                mm.f fVar2 = (mm.f) obj;
                gi.k.m(fVar2, "$this$value");
                value = fVar2.f17967h;
                break;
        }
        mVarA.k(hVar, 1, this.f15764b, value);
        mVarA.o(hVar);
    }
}
