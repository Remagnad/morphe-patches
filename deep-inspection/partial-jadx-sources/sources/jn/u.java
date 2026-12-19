package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final u f15844b = new u();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15843a = new v0("kotlin.Float", hn.e.f13963e);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Float.valueOf(cVar.C());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15843a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        float fFloatValue = ((Number) obj).floatValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).f(fFloatValue);
    }
}
