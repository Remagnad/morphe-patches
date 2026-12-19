package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c0 f15758b = new c0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15757a = new v0("kotlin.Int", hn.e.f13964f);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Integer.valueOf(cVar.k());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15757a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        int iIntValue = ((Number) obj).intValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).i(iIntValue);
    }
}
