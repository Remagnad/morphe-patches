package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final h0 f15785c = new h0();

    public h0() {
        super(i0.f15789b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        long[] jArr = (long[]) obj;
        gi.k.m(jArr, "$this$collectionSize");
        return jArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        g0 g0Var = (g0) obj;
        gi.k.m(g0Var, "builder");
        long jU = aVar.u(this.f15845b, i6);
        g0Var.b(g0Var.d() + 1);
        long[] jArr = g0Var.f15780a;
        int i10 = g0Var.f15781b;
        g0Var.f15781b = i10 + 1;
        jArr[i10] = jU;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        long[] jArr = (long[]) obj;
        gi.k.m(jArr, "$this$toBuilder");
        return new g0(jArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new long[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        long[] jArr = (long[]) obj;
        gi.k.m(jArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            long j10 = jArr[i10];
            t0 t0Var = this.f15845b;
            gi.k.m(t0Var, "descriptor");
            mVar.e(t0Var, i10);
            mVar.j(j10);
        }
    }
}
