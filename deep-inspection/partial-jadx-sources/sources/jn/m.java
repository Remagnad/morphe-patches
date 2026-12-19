package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final m f15805c = new m();

    public m() {
        super(n.f15811b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        char[] cArr = (char[]) obj;
        gi.k.m(cArr, "$this$collectionSize");
        return cArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        l lVar = (l) obj;
        gi.k.m(lVar, "builder");
        char cD = aVar.d(this.f15845b, i6);
        lVar.b(lVar.d() + 1);
        char[] cArr = lVar.f15801a;
        int i10 = lVar.f15802b;
        lVar.f15802b = i10 + 1;
        cArr[i10] = cD;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        char[] cArr = (char[]) obj;
        gi.k.m(cArr, "$this$toBuilder");
        return new l(cArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new char[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        char[] cArr = (char[]) obj;
        gi.k.m(cArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            char c3 = cArr[i10];
            t0 t0Var = this.f15845b;
            gi.k.m(t0Var, "descriptor");
            mVar.e(t0Var, i10);
            mVar.n(String.valueOf(c3));
        }
    }
}
