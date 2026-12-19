package sn;

import java.io.IOException;
import java.net.ProtocolException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f22651k;

    public e(g gVar, long j10) {
        super(gVar);
        this.f22651k = j10;
        if (j10 == 0) {
            N(null, true);
        }
    }

    @Override // sn.a, xn.v
    public final long C(xn.f fVar, long j10) throws ProtocolException {
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (this.f22637h) {
            throw new IllegalStateException("closed");
        }
        long j11 = this.f22651k;
        if (j11 == 0) {
            return -1L;
        }
        long jC = super.C(fVar, Math.min(j11, j10));
        if (jC == -1) {
            ProtocolException protocolException = new ProtocolException("unexpected end of stream");
            N(protocolException, false);
            throw protocolException;
        }
        long j12 = this.f22651k - jC;
        this.f22651k = j12;
        if (j12 == 0) {
            N(null, true);
        }
        return jC;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        boolean zR;
        if (this.f22637h) {
            return;
        }
        if (this.f22651k != 0) {
            try {
                zR = on.c.r(this, 100, TimeUnit.MILLISECONDS);
            } catch (IOException unused) {
                zR = false;
            }
            if (!zR) {
                N(null, false);
            }
        }
        this.f22637h = true;
    }
}
