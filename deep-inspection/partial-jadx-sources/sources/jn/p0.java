package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 implements gn.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y0 f15819a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final gn.b f15820b;

    public p0(gn.b bVar) {
        this.f15820b = bVar;
        this.f15819a = new y0(bVar.getDescriptor());
    }

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        if (cVar.s()) {
            return cVar.B(this.f15820b);
        }
        cVar.o();
        return null;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj == null || (gi.k.d(kotlin.jvm.internal.a0.a(p0.class), kotlin.jvm.internal.a0.a(obj.getClass())) ^ true) || (gi.k.d(this.f15820b, ((p0) obj).f15820b) ^ true)) ? false : true;
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15819a;
    }

    public final int hashCode() {
        return this.f15820b.hashCode();
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        gi.k.m(dVar, "encoder");
        if (obj == null) {
            ((ln.m) dVar).f17363e.b("null");
        } else {
            ((ln.m) dVar).l(this.f15820b, obj);
        }
    }
}
