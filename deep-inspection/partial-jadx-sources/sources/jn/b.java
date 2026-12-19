package jn;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b implements gn.b {
    public final gn.a a(in.a aVar, String str) {
        gi.k.m(aVar, "decoder");
        mn.a aVarL = aVar.l();
        aVarL.getClass();
        bn.c cVar = ((gn.e) this).f12576b;
        gi.k.m(cVar, "baseClass");
        Map map = (Map) aVarL.f17985c.get(cVar);
        gn.b bVar = map != null ? (gn.b) map.get(str) : null;
        if (!(bVar instanceof gn.b)) {
            bVar = null;
        }
        if (bVar != null) {
            return bVar;
        }
        Object obj = aVarL.f17986d.get(cVar);
        if (!uh.a.K(1, obj)) {
            obj = null;
        }
        um.c cVar2 = (um.c) obj;
        return cVar2 != null ? (gn.a) cVar2.invoke(str) : null;
    }

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        gn.e eVar = (gn.e) this;
        hn.b bVar = eVar.f12575a;
        in.a aVarI = cVar.i(bVar);
        aVarI.t();
        Object objP = null;
        String strG = null;
        while (true) {
            int iA = aVarI.a(bVar);
            if (iA == -1) {
                if (objP == null) {
                    throw new IllegalArgumentException(android.support.v4.media.e.q("Polymorphic value has not been read for class ", strG).toString());
                }
                aVarI.f(bVar);
                return objP;
            }
            if (iA == 0) {
                strG = aVarI.g(bVar, iA);
            } else {
                if (iA != 1) {
                    StringBuilder sb2 = new StringBuilder("Invalid index in polymorphic deserialization of ");
                    if (strG == null) {
                        strG = "unknown class";
                    }
                    sb2.append(strG);
                    sb2.append("\n Expected 0, 1 or DECODE_DONE(-1), but found ");
                    sb2.append(iA);
                    throw new gn.g(sb2.toString());
                }
                if (strG == null) {
                    throw new IllegalArgumentException("Cannot read polymorphic value before its type token".toString());
                }
                gn.a aVarA = a(aVarI, strG);
                if (aVarA == null) {
                    uh.a.m0(strG, eVar.f12576b);
                    throw null;
                }
                objP = aVarI.p(bVar, iA, aVarA, null);
            }
        }
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        gi.k.m(dVar, "encoder");
        gi.k.m(obj, "value");
        gn.b bVarY = gi.k.y(this, dVar, obj);
        hn.b bVar = ((gn.e) this).f12575a;
        ln.m mVarA = ((ln.m) dVar).a(bVar);
        String strA = bVarY.getDescriptor().a();
        gi.k.m(bVar, "descriptor");
        gi.k.m(strA, "value");
        mVarA.e(bVar, 0);
        mVarA.n(strA);
        mVarA.k(bVar, 1, bVarY, obj);
        mVarA.o(bVar);
    }
}
