package jn;

import jc.q1;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 implements gn.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final hn.h f15771a = zn.a.e("kotlin.Triple", new hn.g[0], new q1(25, this));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final gn.b f15772b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final gn.b f15773c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final gn.b f15774d;

    public e1(gn.b bVar, gn.b bVar2, gn.b bVar3) {
        this.f15772b = bVar;
        this.f15773c = bVar2;
        this.f15774d = bVar3;
    }

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        hn.h hVar = this.f15771a;
        in.a aVarI = cVar.i(hVar);
        aVarI.t();
        Object objP = f1.f15777a;
        Object objP2 = objP;
        Object objP3 = objP2;
        while (true) {
            int iA = aVarI.a(hVar);
            if (iA == -1) {
                aVarI.f(hVar);
                Object obj = f1.f15777a;
                if (objP == obj) {
                    throw new gn.g("Element 'first' is missing");
                }
                if (objP2 == obj) {
                    throw new gn.g("Element 'second' is missing");
                }
                if (objP3 != obj) {
                    return new mm.k(objP, objP2, objP3);
                }
                throw new gn.g("Element 'third' is missing");
            }
            if (iA == 0) {
                objP = aVarI.p(hVar, 0, this.f15772b, null);
            } else if (iA == 1) {
                objP2 = aVarI.p(hVar, 1, this.f15773c, null);
            } else {
                if (iA != 2) {
                    throw new gn.g(android.support.v4.media.e.l("Unexpected index ", iA));
                }
                objP3 = aVarI.p(hVar, 2, this.f15774d, null);
            }
        }
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15771a;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        mm.k kVar = (mm.k) obj;
        gi.k.m(dVar, "encoder");
        gi.k.m(kVar, "value");
        hn.h hVar = this.f15771a;
        ln.m mVarA = ((ln.m) dVar).a(hVar);
        mVarA.k(hVar, 0, this.f15772b, kVar.f17976e);
        mVarA.k(hVar, 1, this.f15773c, kVar.f17977h);
        mVarA.k(hVar, 2, this.f15774d, kVar.f17978i);
        mVarA.o(hVar);
    }
}
