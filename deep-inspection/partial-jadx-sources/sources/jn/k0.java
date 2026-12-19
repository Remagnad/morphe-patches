package jn;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15796e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ gn.b f15797h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ gn.b f15798i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k0(gn.b bVar, gn.b bVar2, int i6) {
        super(1);
        this.f15796e = i6;
        this.f15797h = bVar;
        this.f15798i = bVar2;
    }

    public final void a(hn.a aVar) {
        int i6 = this.f15796e;
        gn.b bVar = this.f15798i;
        gn.b bVar2 = this.f15797h;
        switch (i6) {
            case 0:
                gi.k.m(aVar, "$receiver");
                hn.a.a(aVar, "key", bVar2.getDescriptor());
                hn.a.a(aVar, "value", bVar.getDescriptor());
                break;
            default:
                gi.k.m(aVar, "$receiver");
                hn.a.a(aVar, "first", bVar2.getDescriptor());
                hn.a.a(aVar, "second", bVar.getDescriptor());
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f15796e) {
            case 0:
                a((hn.a) obj);
                break;
            default:
                a((hn.a) obj);
                break;
        }
        return nVar;
    }
}
