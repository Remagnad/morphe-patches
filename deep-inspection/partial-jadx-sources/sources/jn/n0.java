package jn;

import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class n0 extends a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final gn.b f15812a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final gn.b f15813b;

    public n0(gn.b bVar, gn.b bVar2) {
        this.f15812a = bVar;
        this.f15813b = bVar2;
    }

    @Override // jn.a
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public final void f(in.a aVar, int i6, Map map, boolean z2) {
        int iA;
        gi.k.m(map, "builder");
        w wVar = ((x) this).f15851d;
        Object objP = aVar.p(wVar, i6, this.f15812a, null);
        if (z2) {
            iA = aVar.a(wVar);
            if (!(iA == i6 + 1)) {
                throw new IllegalArgumentException(android.support.v4.media.e.m("Value must follow key in a map, index for key: ", i6, ", returned index for value: ", iA).toString());
            }
        } else {
            iA = i6 + 1;
        }
        boolean zContainsKey = map.containsKey(objP);
        gn.b bVar = this.f15813b;
        map.put(objP, (!zContainsKey || (bVar.getDescriptor().e() instanceof hn.f)) ? aVar.p(wVar, iA, bVar, null) : aVar.p(wVar, iA, bVar, zn.a.y(map, objP)));
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        gi.k.m(dVar, "encoder");
        d(obj);
        w wVar = ((x) this).f15851d;
        gi.k.m(wVar, "descriptor");
        ln.m mVarA = ((ln.m) dVar).a(wVar);
        Iterator itC = c(obj);
        int i6 = 0;
        while (itC.hasNext()) {
            Map.Entry entry = (Map.Entry) itC.next();
            Object key = entry.getKey();
            Object value = entry.getValue();
            int i10 = i6 + 1;
            mVarA.k(wVar, i6, this.f15812a, key);
            i6 = i10 + 1;
            mVarA.k(wVar, i10, this.f15813b, value);
        }
        mVarA.o(wVar);
    }
}
