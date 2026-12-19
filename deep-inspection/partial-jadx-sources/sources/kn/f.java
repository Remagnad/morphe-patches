package kn;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final f f16577b = new f();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final e f16576a = e.f16574c;

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        gi.k.e(cVar);
        return new d((List) new jn.d(k.f16590b, 0).deserialize(cVar));
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f16576a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        d dVar2 = (d) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(dVar2, "value");
        gi.k.a(dVar);
        new jn.d(k.f16590b, 0).serialize(dVar, dVar2);
    }
}
