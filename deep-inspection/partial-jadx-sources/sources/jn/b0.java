package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b0 f15754c = new b0();

    public b0() {
        super(c0.f15758b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        int[] iArr = (int[]) obj;
        gi.k.m(iArr, "$this$collectionSize");
        return iArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        a0 a0Var = (a0) obj;
        gi.k.m(a0Var, "builder");
        int iV = aVar.v(this.f15845b, i6);
        a0Var.b(a0Var.d() + 1);
        int[] iArr = a0Var.f15750a;
        int i10 = a0Var.f15751b;
        a0Var.f15751b = i10 + 1;
        iArr[i10] = iV;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        int[] iArr = (int[]) obj;
        gi.k.m(iArr, "$this$toBuilder");
        return new a0(iArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new int[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        int[] iArr = (int[]) obj;
        gi.k.m(iArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            int i11 = iArr[i10];
            t0 t0Var = this.f15845b;
            gi.k.m(t0Var, "descriptor");
            mVar.e(t0Var, i10);
            mVar.i(i11);
        }
    }
}
