package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final n f15811b = new n();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v0 f15810a = new v0("kotlin.Char", hn.e.f13961c);

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return Character.valueOf(cVar.c());
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f15810a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        char cCharValue = ((Character) obj).charValue();
        gi.k.m(dVar, "encoder");
        ((ln.m) dVar).n(String.valueOf(cCharValue));
    }
}
