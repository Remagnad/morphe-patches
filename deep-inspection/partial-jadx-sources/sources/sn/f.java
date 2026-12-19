package sn;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f22652k;

    public f(g gVar) {
        super(gVar);
    }

    @Override // sn.a, xn.v
    public final long C(xn.f fVar, long j10) {
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (this.f22637h) {
            throw new IllegalStateException("closed");
        }
        if (this.f22652k) {
            return -1L;
        }
        long jC = super.C(fVar, j10);
        if (jC != -1) {
            return jC;
        }
        this.f22652k = true;
        N(null, true);
        return -1L;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        if (this.f22637h) {
            return;
        }
        if (!this.f22652k) {
            N(null, false);
        }
        this.f22637h = true;
    }
}
