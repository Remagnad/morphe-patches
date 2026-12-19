package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final q f15822b = new q();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15821a = new v0("kotlin.Double", hn.e.f13962d);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Double.valueOf(cVar.D());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15821a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        double dDoubleValue = ((Number) obj).doubleValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).d(dDoubleValue);
    }
}
