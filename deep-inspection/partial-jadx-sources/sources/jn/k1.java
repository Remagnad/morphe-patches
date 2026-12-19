package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class k1 implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final k1 f15799b = new k1();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ r f15800a = new r();

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        this.f15800a.deserialize(cVar);
        return mm.n.f17980a;
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15800a.getDescriptor();
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        mm.n nVar = (mm.n) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(nVar, "value");
        this.f15800a.serialize(dVar, nVar);
    }
}
