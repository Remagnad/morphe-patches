package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends u0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final i f15787c = new i();

    public i() {
        super(j.f15792b);
    }

    @Override // jn.a
    public final int d(Object obj) {
        byte[] bArr = (byte[]) obj;
        gi.k.m(bArr, "$this$collectionSize");
        return bArr.length;
    }

    @Override // jn.f0, jn.a
    public final void f(in.a aVar, int i6, Object obj, boolean z2) {
        h hVar = (h) obj;
        gi.k.m(hVar, "builder");
        byte bZ = aVar.z(this.f15845b, i6);
        hVar.b(hVar.d() + 1);
        byte[] bArr = hVar.f15783a;
        int i10 = hVar.f15784b;
        hVar.f15784b = i10 + 1;
        bArr[i10] = bZ;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        byte[] bArr = (byte[]) obj;
        gi.k.m(bArr, "$this$toBuilder");
        return new h(bArr);
    }

    @Override // jn.u0
    public final Object j() {
        return new byte[0];
    }

    @Override // jn.u0
    public final void k(ln.m mVar, Object obj, int i6) {
        byte[] bArr = (byte[]) obj;
        gi.k.m(bArr, "content");
        for (int i10 = 0; i10 < i6; i10++) {
            byte b3 = bArr[i10];
            t0 t0Var = this.f15845b;
            gi.k.m(t0Var, "descriptor");
            mVar.e(t0Var, i10);
            mVar.c(b3);
        }
    }
}
