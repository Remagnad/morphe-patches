package tn;

import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class v implements xn.v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final xn.h f23448e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23449h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte f23450i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23451j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23452k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public short f23453l;

    public v(xn.h hVar) {
        this.f23448e = hVar;
    }

    @Override // xn.v
    public final long C(xn.f fVar, long j10) {
        int i6;
        int iN;
        do {
            int i10 = this.f23452k;
            xn.h hVar = this.f23448e;
            if (i10 != 0) {
                long jC = hVar.C(fVar, Math.min(j10, i10));
                if (jC == -1) {
                    return -1L;
                }
                this.f23452k = (int) (((long) this.f23452k) - jC);
                return jC;
            }
            hVar.J(this.f23453l);
            this.f23453l = (short) 0;
            if ((this.f23450i & 4) != 0) {
                return -1L;
            }
            i6 = this.f23451j;
            int iG = ((hVar.G() & 255) << 16) | ((hVar.G() & 255) << 8) | (hVar.G() & 255);
            this.f23452k = iG;
            this.f23449h = iG;
            byte bG = (byte) (hVar.G() & 255);
            this.f23450i = (byte) (hVar.G() & 255);
            Logger logger = w.f23454k;
            if (logger.isLoggable(Level.FINE)) {
                logger.fine(g.a(true, this.f23451j, this.f23449h, bG, this.f23450i));
            }
            iN = hVar.n() & Integer.MAX_VALUE;
            this.f23451j = iN;
            if (bG != 9) {
                g.b("%s != TYPE_CONTINUATION", Byte.valueOf(bG));
                throw null;
            }
        } while (iN == i6);
        g.b("TYPE_CONTINUATION streamId changed", new Object[0]);
        throw null;
    }

    @Override // xn.v
    public final xn.x a() {
        return this.f23448e.a();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }
}
