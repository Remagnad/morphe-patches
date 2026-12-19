package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c1 f15760b = new c1();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15759a = new v0("kotlin.Short", hn.e.f13966h);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Short.valueOf(cVar.A());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15759a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        short sShortValue = ((Number) obj).shortValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).m(sShortValue);
    }
}
