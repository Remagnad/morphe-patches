package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final j f15792b = new j();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15791a = new v0("kotlin.Byte", hn.e.f13960b);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Byte.valueOf(cVar.x());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15791a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        byte bByteValue = ((Number) obj).byteValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).c(bByteValue);
    }
}
