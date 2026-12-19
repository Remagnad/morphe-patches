package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class y implements xn.v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final xn.f f23463e = new xn.f();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final xn.f f23464h = new xn.f();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f23465i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f23466j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f23467k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ z f23468l;

    public y(z zVar, long j10) {
        this.f23468l = zVar;
        this.f23465i = j10;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0084  */
    /* JADX WARN: Code duplicated, block: B:37:0x008c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x008e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x008f  */
    @Override // xn.v
    public final long C(xn.f fVar, long j10) throws d0 {
        b bVar;
        long jC;
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        while (true) {
            synchronized (this.f23468l) {
                this.f23468l.f23477i.i();
                try {
                    z zVar = this.f23468l;
                    bVar = zVar.f23479k;
                    if (bVar == null) {
                        bVar = null;
                    }
                    if (this.f23466j) {
                        throw new IOException("stream closed");
                    }
                    if (!zVar.f23473e.isEmpty()) {
                        this.f23468l.getClass();
                    }
                    xn.f fVar2 = this.f23464h;
                    long j11 = fVar2.f25770h;
                    if (j11 > 0) {
                        jC = fVar2.C(fVar, Math.min(j10, j11));
                        z zVar2 = this.f23468l;
                        long j12 = zVar2.f23469a + jC;
                        zVar2.f23469a = j12;
                        if (bVar != null || j12 < zVar2.f23472d.f23443t.c() / 2) {
                            break;
                            break;
                        }
                        z zVar3 = this.f23468l;
                        zVar3.f23472d.f0(zVar3.f23471c, zVar3.f23469a);
                        this.f23468l.f23469a = 0L;
                        break;
                    }
                    if (this.f23467k || bVar != null) {
                        jC = -1;
                        break;
                    }
                    this.f23468l.g();
                    this.f23468l.f23477i.o();
                } catch (Throwable th2) {
                    this.f23468l.f23477i.o();
                    throw th2;
                }
            }
            if (jC != -1) {
                this.f23468l.f23472d.c0(jC);
                return jC;
            }
            if (bVar == null) {
                return -1L;
            }
            throw new d0(bVar);
        }
        this.f23468l.f23477i.o();
        if (jC != -1) {
            this.f23468l.f23472d.c0(jC);
            return jC;
        }
        if (bVar == null) {
            return -1L;
        }
        throw new d0(bVar);
    }

    @Override // xn.v
    public final xn.x a() {
        return this.f23468l.f23477i;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        long j10;
        synchronized (this.f23468l) {
            this.f23466j = true;
            xn.f fVar = this.f23464h;
            j10 = fVar.f25770h;
            fVar.N();
            if (!this.f23468l.f23473e.isEmpty()) {
                this.f23468l.getClass();
            }
            this.f23468l.notifyAll();
        }
        if (j10 > 0) {
            this.f23468l.f23472d.c0(j10);
        }
        this.f23468l.a();
    }
}
