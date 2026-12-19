package gn;

import jc.q1;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends jn.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final hn.b f12575a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final bn.c f12576b;

    public e(bn.c cVar) {
        this.f12576b = cVar;
        this.f12575a = new hn.b(zn.a.f("kotlinx.serialization.Polymorphic", hn.c.f13957a, new hn.g[0], new q1(22, this)), cVar);
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f12575a;
    }

    public final String toString() {
        return "kotlinx.serialization.PolymorphicSerializer(baseClass: " + this.f12576b + ')';
    }
}
