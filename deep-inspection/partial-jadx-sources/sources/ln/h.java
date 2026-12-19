package ln;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f17342e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f17343f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final kn.d f17344g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(kn.b bVar, kn.d dVar) {
        super(bVar);
        gi.k.m(bVar, "json");
        gi.k.m(dVar, "value");
        this.f17344g = dVar;
        this.f17342e = dVar.size();
        this.f17343f = -1;
    }

    @Override // jn.o0
    public final String K(hn.g gVar, int i6) {
        gi.k.m(gVar, "desc");
        return String.valueOf(i6);
    }

    @Override // ln.a
    public final kn.j O(String str) {
        gi.k.m(str, "tag");
        Object obj = this.f17344g.f16572e.get(Integer.parseInt(str));
        gi.k.l(obj, "get(...)");
        return (kn.j) obj;
    }

    @Override // ln.a
    public final kn.j Q() {
        return this.f17344g;
    }

    @Override // in.a
    public final int a(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
        int i6 = this.f17343f;
        if (i6 >= this.f17342e - 1) {
            return -1;
        }
        int i10 = i6 + 1;
        this.f17343f = i10;
        return i10;
    }
}
