package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d1 f15766b = new d1();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15765a = new v0("kotlin.String", hn.e.f13967i);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return cVar.q();
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15765a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        String str = (String) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(str, "value");
        ((ln.m) dVar).n(str);
    }
}
