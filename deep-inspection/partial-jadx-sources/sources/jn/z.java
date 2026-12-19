package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class z implements v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ gn.b f15858a;

    public z(gn.b bVar) {
        this.f15858a = bVar;
    }

    @Override // jn.v
    public final gn.b[] childSerializers() {
        return new gn.b[]{this.f15858a};
    }

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        throw new IllegalStateException("unsupported".toString());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        throw new IllegalStateException("unsupported".toString());
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        gi.k.m(dVar, "encoder");
        throw new IllegalStateException("unsupported".toString());
    }

    @Override // jn.v
    public final gn.b[] typeParametersSerializers() {
        return uh.a.f24094m;
    }
}
