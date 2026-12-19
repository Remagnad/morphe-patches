package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends d0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f15803c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final hn.h f15804d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(gn.b bVar, gn.b bVar2, int i6) {
        super(bVar, bVar2);
        this.f15803c = i6;
        int i10 = 0;
        int i11 = 1;
        if (i6 == 1) {
            super(bVar, bVar2);
            this.f15804d = zn.a.e("kotlin.Pair", new hn.g[0], new k0(bVar, bVar2, i11));
        } else {
            this.f15804d = zn.a.f("kotlin.collections.Map.Entry", hn.l.f13982c, new hn.g[0], new k0(bVar, bVar2, i10));
        }
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15804d;
    }
}
