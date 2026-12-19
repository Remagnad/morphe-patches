package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class b1 extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b1 f15755c = new b1();

    public b1() {
        super(c1.f15760b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        short[] sArr = (short[]) obj;
        gi.k.m(sArr, "$this$collectionSize");
        return sArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        a1 a1Var = (a1) obj;
        gi.k.m(a1Var, "builder");
        short sE = aVar.e(this.f15845b, i6);
        a1Var.b(a1Var.d() + 1);
        short[] sArr = a1Var.f15752a;
        int i10 = a1Var.f15753b;
        a1Var.f15753b = i10 + 1;
        sArr[i10] = sE;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        short[] sArr = (short[]) obj;
        gi.k.m(sArr, "$this$toBuilder");
        return new a1(sArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new short[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        short[] sArr = (short[]) obj;
        gi.k.m(sArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            short s10 = sArr[i10];
            t0 t0Var = this.f15845b;
            gi.k.m(t0Var, "descriptor");
            mVar.e(t0Var, i10);
            mVar.m(s10);
        }
    }
}
