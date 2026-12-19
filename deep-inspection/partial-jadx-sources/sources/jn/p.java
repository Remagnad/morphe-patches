package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final p f15818c = new p();

    public p() {
        super(q.f15822b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        double[] dArr = (double[]) obj;
        gi.k.m(dArr, "$this$collectionSize");
        return dArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        o oVar = (o) obj;
        gi.k.m(oVar, "builder");
        double dH = aVar.h(this.f15845b, i6);
        oVar.b(oVar.d() + 1);
        double[] dArr = oVar.f15814a;
        int i10 = oVar.f15815b;
        oVar.f15815b = i10 + 1;
        dArr[i10] = dH;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        double[] dArr = (double[]) obj;
        gi.k.m(dArr, "$this$toBuilder");
        return new o(dArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new double[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        double[] dArr = (double[]) obj;
        gi.k.m(dArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            double d3 = dArr[i10];
            t0 t0Var = this.f15845b;
            gi.k.m(t0Var, "descriptor");
            mVar.e(t0Var, i10);
            mVar.d(d3);
        }
    }
}
