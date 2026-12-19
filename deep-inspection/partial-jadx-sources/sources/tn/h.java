package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements xn.v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final xn.v f23386e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f23387h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f23388i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i f23389j;

    public h(i iVar, y yVar) {
        this.f23389j = iVar;
        if (yVar == null) {
            throw new IllegalArgumentException("delegate == null");
        }
        this.f23386e = yVar;
        this.f23387h = false;
        this.f23388i = 0L;
    }

    @Override // xn.v
    public final long C(xn.f fVar, long j10) throws IOException {
        try {
            long jC = this.f23386e.C(fVar, j10);
            if (jC > 0) {
                this.f23388i += jC;
            }
            return jC;
        } catch (IOException e3) {
            if (!this.f23387h) {
                this.f23387h = true;
                i iVar = this.f23389j;
                iVar.f23393b.i(false, iVar, e3);
            }
            throw e3;
        }
    }

    public final void N() throws IOException {
        this.f23386e.close();
    }

    /* JADX INFO: renamed from: U, reason: merged with bridge method [inline-methods] */
    public final String toString() {
        return h.class.getSimpleName() + "(" + this.f23386e.toString() + ")";
    }

    @Override // xn.v
    public final xn.x a() {
        return this.f23386e.a();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        N();
        if (this.f23387h) {
            return;
        }
        this.f23387h = true;
        i iVar = this.f23389j;
        iVar.f23393b.i(false, iVar, null);
    }
}
