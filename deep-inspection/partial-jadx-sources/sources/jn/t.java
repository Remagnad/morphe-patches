package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final t f15841c = new t();

    public t() {
        super(u.f15844b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        float[] fArr = (float[]) obj;
        gi.k.m(fArr, "$this$collectionSize");
        return fArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        s sVar = (s) obj;
        gi.k.m(sVar, "builder");
        float fY = aVar.y(this.f15845b, i6);
        sVar.b(sVar.d() + 1);
        float[] fArr = sVar.f15839a;
        int i10 = sVar.f15840b;
        sVar.f15840b = i10 + 1;
        fArr[i10] = fY;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        float[] fArr = (float[]) obj;
        gi.k.m(fArr, "$this$toBuilder");
        return new s(fArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new float[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        float[] fArr = (float[]) obj;
        gi.k.m(fArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            mVar.g(this.f15845b, i10, fArr[i10]);
        }
    }
}
