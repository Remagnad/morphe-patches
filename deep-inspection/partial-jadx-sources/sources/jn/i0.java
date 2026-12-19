package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final i0 f15789b = new i0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15788a = new v0("kotlin.Long", hn.e.f13965g);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Long.valueOf(cVar.r());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15788a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        long jLongValue = ((Number) obj).longValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).j(jLongValue);
    }
}
