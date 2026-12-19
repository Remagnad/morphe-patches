package kn;

import java.util.Iterator;
import jn.i1;
import jn.v0;
import jn.w0;
import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements gn.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f16593a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final n f16594b = new n();

    static {
        hn.e eVar = hn.e.f13967i;
        if (!(!dn.n.s0("kotlinx.serialization.json.JsonLiteral"))) {
            throw new IllegalArgumentException("Blank serial names are prohibited".toString());
        }
        Iterator it = w0.f15849a.keySet().iterator();
        while (it.hasNext()) {
            String strB = ((kotlin.jvm.internal.e) ((bn.c) it.next())).b();
            gi.k.j(strB);
            String strG0 = dn.n.g0(strB);
            if (dn.n.k0("kotlinx.serialization.json.JsonLiteral", "kotlin.".concat(strG0), true) || dn.n.k0("kotlinx.serialization.json.JsonLiteral", strG0, true)) {
                throw new IllegalArgumentException(gi.k.b0("\n                The name of serial descriptor should uniquely identify associated serializer.\n                For serial name kotlinx.serialization.json.JsonLiteral there already exist " + dn.n.g0(strG0) + "Serializer.\n                Please refer to SerialDescriptor documentation for additional information.\n            "));
            }
        }
        f16593a = new v0("kotlinx.serialization.json.JsonLiteral", eVar);
    }

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        j jVarJ = gi.k.e(cVar).j();
        if (jVarJ instanceof m) {
            return (m) jVarJ;
        }
        throw t5.f.f("Unexpected JSON element, expected JsonLiteral, had " + a0.a(jVarJ.getClass()), -1, jVarJ.toString());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f16593a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        Double dValueOf;
        m mVar = (m) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(mVar, "value");
        gi.k.a(dVar);
        boolean z2 = mVar.f16592h;
        String str = mVar.f16591e;
        if (z2) {
            ((ln.m) dVar).n(str);
            return;
        }
        Long lF0 = dn.l.f0(str);
        if (lF0 != null) {
            ((ln.m) dVar).j(lF0.longValue());
            return;
        }
        mm.m mVarN0 = uh.a.n0(str);
        if (mVarN0 != null) {
            ((ln.m) dVar).h(i1.f15790a).j(mVarN0.f17979e);
            return;
        }
        gi.k.m(str, "<this>");
        try {
            dn.f fVar = dn.g.f9115a;
            fVar.getClass();
            dValueOf = fVar.f9114e.matcher(str).matches() ? Double.valueOf(Double.parseDouble(str)) : null;
        } catch (NumberFormatException unused) {
        }
        if (dValueOf != null) {
            ((ln.m) dVar).d(dValueOf.doubleValue());
            return;
        }
        Boolean boolB = ln.o.b(mVar.s());
        if (boolB != null) {
            ((ln.m) dVar).b(boolB.booleanValue());
        } else {
            ((ln.m) dVar).n(str);
        }
    }
}
