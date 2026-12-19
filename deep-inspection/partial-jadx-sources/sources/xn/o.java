package xn;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final h f25789e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final f f25790h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public r f25791i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f25792j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f25793k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f25794l;

    public o(h hVar) {
        this.f25789e = hVar;
        f fVarF = hVar.f();
        this.f25790h = fVarF;
        r rVar = fVarF.f25769e;
        this.f25791i = rVar;
        this.f25792j = rVar != null ? rVar.f25802b : -1;
    }

    @Override // xn.v
    public final long C(f fVar, long j10) {
        r rVar;
        r rVar2;
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (this.f25793k) {
            throw new IllegalStateException("closed");
        }
        r rVar3 = this.f25791i;
        f fVar2 = this.f25790h;
        if (rVar3 != null && (rVar3 != (rVar2 = fVar2.f25769e) || this.f25792j != rVar2.f25802b)) {
            throw new IllegalStateException("Peek source is invalid because upstream source was used");
        }
        if (j10 == 0) {
            return 0L;
        }
        if (!this.f25789e.K(this.f25794l + 1)) {
            return -1L;
        }
        if (this.f25791i == null && (rVar = fVar2.f25769e) != null) {
            this.f25791i = rVar;
            this.f25792j = rVar.f25802b;
        }
        long jMin = Math.min(j10, fVar2.f25770h - this.f25794l);
        this.f25790h.U(fVar, this.f25794l, jMin);
        this.f25794l += jMin;
        return jMin;
    }

    @Override // xn.v
    public final x a() {
        return this.f25789e.a();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        this.f25793k = true;
    }
}
