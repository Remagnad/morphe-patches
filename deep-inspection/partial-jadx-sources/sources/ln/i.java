package ln;

import java.util.List;
import kn.r;
import nm.u;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends g {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final List f17345i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f17346j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17347k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final r f17348l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(kn.b bVar, r rVar) {
        super(bVar, rVar, null, null);
        gi.k.m(bVar, "json");
        gi.k.m(rVar, "value");
        this.f17348l = rVar;
        List listW0 = nm.m.W0(rVar.keySet());
        this.f17345i = listW0;
        this.f17346j = listW0.size() * 2;
        this.f17347k = -1;
    }

    @Override // jn.o0
    public final String K(hn.g gVar, int i6) {
        gi.k.m(gVar, "desc");
        return (String) this.f17345i.get(i6 / 2);
    }

    @Override // ln.g, ln.a
    public final kn.j O(String str) {
        gi.k.m(str, "tag");
        return this.f17347k % 2 == 0 ? new kn.m(str, true) : (kn.j) u.s0(this.f17348l, str);
    }

    @Override // ln.g, ln.a
    public final kn.j Q() {
        return this.f17348l;
    }

    @Override // ln.g
    /* JADX INFO: renamed from: S */
    public final r Q() {
        return this.f17348l;
    }

    @Override // ln.g, in.a
    public final int a(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
        int i6 = this.f17347k;
        if (i6 >= this.f17346j - 1) {
            return -1;
        }
        int i10 = i6 + 1;
        this.f17347k = i10;
        return i10;
    }

    @Override // ln.g, ln.a, in.a
    public final void f(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
    }
}
