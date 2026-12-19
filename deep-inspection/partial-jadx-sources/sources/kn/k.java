package kn;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final k f16590b = new k();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final hn.h f16589a = zn.a.f("kotlinx.serialization.json.JsonElement", hn.c.f13958b, new hn.g[0], dn.i.f9118j);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return gi.k.e(cVar).j();
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f16589a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        j jVar = (j) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(jVar, "value");
        gi.k.a(dVar);
        if (jVar instanceof v) {
            ((ln.m) dVar).l(w.f16604b, jVar);
        } else if (jVar instanceof r) {
            ((ln.m) dVar).l(t.f16602b, jVar);
        } else if (jVar instanceof d) {
            ((ln.m) dVar).l(f.f16577b, jVar);
        }
    }
}
