package sn;

import java.io.IOException;
import java.net.ProtocolException;
import java.util.concurrent.TimeUnit;
import nn.p;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final p f22643k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f22644l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f22645m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ g f22646n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(g gVar, p pVar) {
        super(gVar);
        this.f22646n = gVar;
        this.f22644l = -1L;
        this.f22645m = true;
        this.f22643k = pVar;
    }

    @Override // sn.a, xn.v
    public final long C(xn.f fVar, long j10) throws ProtocolException {
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (this.f22637h) {
            throw new IllegalStateException("closed");
        }
        if (!this.f22645m) {
            return -1L;
        }
        long j11 = this.f22644l;
        if (j11 == 0 || j11 == -1) {
            g gVar = this.f22646n;
            if (j11 != -1) {
                gVar.f22655c.M();
            }
            try {
                this.f22644l = gVar.f22655c.W();
                String strTrim = gVar.f22655c.M().trim();
                if (this.f22644l < 0 || !(strTrim.isEmpty() || strTrim.startsWith(";"))) {
                    throw new ProtocolException("expected chunk size and optional extensions but was \"" + this.f22644l + strTrim + "\"");
                }
                if (this.f22644l == 0) {
                    this.f22645m = false;
                    rn.f.d(gVar.f22653a.f18481n, this.f22643k, gVar.h());
                    N(null, true);
                }
                if (!this.f22645m) {
                    return -1L;
                }
            } catch (NumberFormatException e3) {
                throw new ProtocolException(e3.getMessage());
            }
        }
        long jC = super.C(fVar, Math.min(j10, this.f22644l));
        if (jC != -1) {
            this.f22644l -= jC;
            return jC;
        }
        ProtocolException protocolException = new ProtocolException("unexpected end of stream");
        N(protocolException, false);
        throw protocolException;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        boolean zR;
        if (this.f22637h) {
            return;
        }
        if (this.f22645m) {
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
