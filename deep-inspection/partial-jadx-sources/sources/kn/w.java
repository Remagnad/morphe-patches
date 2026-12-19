package kn;

import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final w f16604b = new w();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final hn.h f16603a = zn.a.f("kotlinx.serialization.json.JsonPrimitive", hn.e.f13967i, new hn.g[0], dn.i.f9117i);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        j jVarJ = gi.k.e(cVar).j();
        if (jVarJ instanceof v) {
            return (v) jVarJ;
        }
        throw t5.f.f("Unexpected JSON element, expected JsonPrimitive, had " + a0.a(jVarJ.getClass()), -1, jVarJ.toString());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f16603a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        v vVar = (v) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(vVar, "value");
        gi.k.a(dVar);
        if (vVar instanceof o) {
            ((ln.m) dVar).l(p.f16596b, o.INSTANCE);
        } else {
            ((ln.m) dVar).l(n.f16594b, (m) vVar);
        }
    }
}
