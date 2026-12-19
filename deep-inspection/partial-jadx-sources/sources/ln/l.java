package ln;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(StringBuilder sb2, kn.b bVar) {
        super(sb2, bVar);
        gi.k.m(sb2, "sb");
        gi.k.m(bVar, "json");
    }

    @Override // ln.k
    public final void c(byte b3) {
        b(String.valueOf(b3 & 255));
    }

    @Override // ln.k
    public final void e(int i6) {
        b(String.valueOf(((long) i6) & 4294967295L));
    }

    @Override // ln.k
    public final void f(long j10) {
        b(mm.m.a(j10));
    }

    @Override // ln.k
    public final void g(short s10) {
        b(String.valueOf(s10 & 65535));
    }
}
