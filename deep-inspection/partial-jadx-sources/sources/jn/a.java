package jn;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements gn.b {
    public abstract Object a();

    public abstract int b(Object obj);

    public abstract Iterator c(Object obj);

    public abstract int d(Object obj);

    @Override // gn.a
    public Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return e(cVar);
    }

    public final Object e(in.c cVar) {
        gi.k.m(cVar, "decoder");
        Object objA = a();
        int iB = b(objA);
        in.a aVarI = cVar.i(getDescriptor());
        aVarI.t();
        while (true) {
            int iA = aVarI.a(getDescriptor());
            if (iA == -1) {
                aVarI.f(getDescriptor());
                return h(objA);
            }
            f(aVarI, iA + iB, objA, true);
        }
    }

    public abstract void f(in.a aVar, int i6, Object obj, boolean z2);

    public abstract Object g(Object obj);

    public abstract Object h(Object obj);
}
