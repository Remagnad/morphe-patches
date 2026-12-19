package jn;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f0 extends a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final gn.b f15776a;

    public f0(gn.b bVar) {
        this.f15776a = bVar;
    }

    @Override // jn.a
    public void f(in.a aVar, int i6, Object obj, boolean z2) {
        i(i6, obj, aVar.p(getDescriptor(), i6, this.f15776a, null));
    }

    public abstract void i(int i6, Object obj, Object obj2);

    @Override // gn.b
    public void serialize(in.d dVar, Object obj) {
        gi.k.m(dVar, "encoder");
        int iD = d(obj);
        hn.g descriptor = getDescriptor();
        gi.k.m(descriptor, "descriptor");
        ln.m mVarA = ((ln.m) dVar).a(descriptor);
        Iterator itC = c(obj);
        for (int i6 = 0; i6 < iD; i6++) {
            mVarA.k(getDescriptor(), i6, this.f15776a, itC.next());
        }
        mVarA.o(getDescriptor());
    }
}
