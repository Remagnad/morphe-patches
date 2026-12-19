package jn;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u0 extends f0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final t0 f15845b;

    public u0(gn.b bVar) {
        super(bVar);
        this.f15845b = new t0(bVar.getDescriptor());
    }

    @Override // jn.a
    public final Object a() {
        return (s0) g(j());
    }

    @Override // jn.a
    public final int b(Object obj) {
        s0 s0Var = (s0) obj;
        gi.k.m(s0Var, "$this$builderSize");
        return s0Var.d();
    }

    @Override // jn.a
    public final Iterator c(Object obj) {
        throw new IllegalStateException("This method lead to boxing and must not be used, use writeContents instead".toString());
    }

    @Override // jn.a, gn.a
    public final Object deserialize(in.c cVar) {
        gi.k.m(cVar, "decoder");
        return e(cVar);
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15845b;
    }

    @Override // jn.a
    public final Object h(Object obj) {
        s0 s0Var = (s0) obj;
        gi.k.m(s0Var, "$this$toResult");
        return s0Var.a();
    }

    @Override // jn.f0
    public final void i(int i6, Object obj, Object obj2) {
        gi.k.m((s0) obj, "$this$insert");
        throw new IllegalStateException("This method lead to boxing and must not be used, use Builder.append instead".toString());
    }

    public abstract Object j();

    public abstract void k(ln.m mVar, Object obj, int i6);

    @Override // jn.f0, gn.b
    public final void serialize(in.d dVar, Object obj) {
        gi.k.m(dVar, "encoder");
        int iD = d(obj);
        t0 t0Var = this.f15845b;
        gi.k.m(t0Var, "descriptor");
        ln.m mVarA = ((ln.m) dVar).a(t0Var);
        k(mVarA, obj, iD);
        mVarA.o(t0Var);
    }
}
