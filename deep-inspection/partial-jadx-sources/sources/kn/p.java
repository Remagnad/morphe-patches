package kn;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final p f16596b = new p();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final hn.h f16595a = zn.a.f("kotlinx.serialization.json.JsonNull", hn.j.f13979a, new hn.g[0], dn.i.f9117i);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        gi.k.e(cVar);
        cVar.o();
        return o.INSTANCE;
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f16595a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        gi.k.m(dVar, "encoder");
        gi.k.m((o) obj, "value");
        gi.k.a(dVar);
        ((ln.m) dVar).f17363e.b("null");
    }
}
