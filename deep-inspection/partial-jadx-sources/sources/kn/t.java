package kn;

import java.util.Map;
import jn.d1;
import jn.v0;
import jn.x;

/* JADX INFO: loaded from: classes2.dex */
public final class t implements gn.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final t f16602b = new t();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final s f16601a = s.f16599c;

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        gi.k.e(cVar);
        v0 v0Var = d1.f15765a;
        hn.h hVar = k.f16589a;
        return new r((Map) new x(d1.f15766b, k.f16590b, 1).deserialize(cVar));
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return f16601a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        r rVar = (r) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(rVar, "value");
        gi.k.a(dVar);
        v0 v0Var = d1.f15765a;
        hn.h hVar = k.f16589a;
        new x(d1.f15766b, k.f16590b, 1).serialize(dVar, rVar);
    }
}
