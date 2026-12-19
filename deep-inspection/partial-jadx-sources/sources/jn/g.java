package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final g f15779b = new g();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15778a = new v0("kotlin.Boolean", hn.e.f13959a);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Boolean.valueOf(cVar.b());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15778a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).b(zBooleanValue);
    }
}
