package sn;

import java.net.ProtocolException;
import xn.j;
import xn.u;
import xn.x;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f22647e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f22648h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f22649i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g f22650j;

    public d(g gVar, long j10) {
        this.f22650j = gVar;
        this.f22647e = new j(gVar.f22656d.a());
        this.f22649i = j10;
    }

    @Override // xn.u
    public final void R(xn.f fVar, long j10) throws ProtocolException {
        if (this.f22648h) {
            throw new IllegalStateException("closed");
        }
        long j11 = fVar.f25770h;
        byte[] bArr = on.c.f19545a;
        if ((0 | j10) < 0 || 0 > j11 || j11 - 0 < j10) {
            throw new ArrayIndexOutOfBoundsException();
        }
        if (j10 <= this.f22649i) {
            this.f22650j.f22656d.R(fVar, j10);
            this.f22649i -= j10;
        } else {
            throw new ProtocolException("expected " + this.f22649i + " bytes but received " + j10);
        }
    }

    @Override // xn.u
    public final x a() {
        return this.f22647e;
    }

    @Override // xn.u, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws ProtocolException {
        if (this.f22648h) {
            return;
        }
        this.f22648h = true;
        if (this.f22649i > 0) {
            throw new ProtocolException("unexpected end of stream");
        }
        g gVar = this.f22650j;
        gVar.getClass();
        j jVar = this.f22647e;
        x xVar = jVar.f25776e;
        jVar.f25776e = x.f25815d;
        xVar.a();
        xVar.b();
        gVar.f22657e = 3;
    }

    @Override // xn.u, java.io.Flushable
    public final void flush() {
        if (this.f22648h) {
            return;
        }
        this.f22650j.f22656d.flush();
    }
}
