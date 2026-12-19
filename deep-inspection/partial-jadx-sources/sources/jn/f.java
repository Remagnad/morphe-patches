package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f f15775c = new f();

    public f() {
        super(g.f15779b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        boolean[] zArr = (boolean[]) obj;
        gi.k.m(zArr, "$this$collectionSize");
        return zArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        e eVar = (e) obj;
        gi.k.m(eVar, "builder");
        boolean zN = aVar.n(this.f15845b, i6);
        eVar.b(eVar.d() + 1);
        boolean[] zArr = eVar.f15767a;
        int i10 = eVar.f15768b;
        eVar.f15768b = i10 + 1;
        zArr[i10] = zN;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        boolean[] zArr = (boolean[]) obj;
        gi.k.m(zArr, "$this$toBuilder");
        return new e(zArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new boolean[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        boolean[] zArr = (boolean[]) obj;
        gi.k.m(zArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            boolean z2 = zArr[i10];
            t0 t0Var = this.f15845b;
            gi.k.m(t0Var, "descriptor");
            mVar.e(t0Var, i10);
            mVar.b(z2);
        }
    }
}
