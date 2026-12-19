package xn;

import java.io.IOException;
import java.io.InputStream;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25757e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f25758h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25759i;

    public b(InputStream inputStream, x xVar) {
        this.f25758h = xVar;
        this.f25759i = inputStream;
    }

    @Override // xn.v
    public final long C(f fVar, long j10) throws IOException {
        boolean z2 = false;
        int i6 = this.f25757e;
        Object obj = this.f25758h;
        Object obj2 = this.f25759i;
        switch (i6) {
            case 0:
                d dVar = (d) obj2;
                dVar.i();
                try {
                    try {
                        long jC = ((v) obj).C(fVar, j10);
                        dVar.k(true);
                        return jC;
                    } catch (IOException e3) {
                        throw ((d) obj2).j(e3);
                    }
                } catch (Throwable th2) {
                    dVar.k(false);
                    throw th2;
                }
            default:
                if (j10 < 0) {
                    throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
                }
                if (j10 == 0) {
                    return 0L;
                }
                try {
                    ((x) obj).f();
                    r rVarI0 = fVar.i0(1);
                    int i10 = ((InputStream) obj2).read(rVarI0.f25801a, rVarI0.f25803c, (int) Math.min(j10, 8192 - rVarI0.f25803c));
                    if (i10 == -1) {
                        return -1L;
                    }
                    rVarI0.f25803c += i10;
                    long j11 = i10;
                    fVar.f25770h += j11;
                    return j11;
                } catch (AssertionError e10) {
                    Logger logger = m.f25786a;
                    if (e10.getCause() != null && e10.getMessage() != null && e10.getMessage().contains("getsockname failed")) {
                        z2 = true;
                    }
                    if (z2) {
                        throw new IOException(e10);
                    }
                    throw e10;
                }
        }
    }

    @Override // xn.v
    public final x a() {
        switch (this.f25757e) {
            case 0:
                return (d) this.f25759i;
            default:
                return (x) this.f25758h;
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        int i6 = this.f25757e;
        Object obj = this.f25759i;
        switch (i6) {
            case 0:
                d dVar = (d) obj;
                dVar.i();
                try {
                    try {
                        ((v) this.f25758h).close();
                        dVar.k(true);
                        return;
                    } catch (IOException e3) {
                        throw ((d) obj).j(e3);
                    }
                } catch (Throwable th2) {
                    dVar.k(false);
                    throw th2;
                }
            default:
                ((InputStream) obj).close();
                return;
        }
    }

    public final String toString() {
        switch (this.f25757e) {
            case 0:
                return "AsyncTimeout.source(" + ((v) this.f25758h) + ")";
            default:
                return "source(" + ((InputStream) this.f25759i) + ")";
        }
    }

    public b(nn.v vVar, b bVar) {
        this.f25759i = vVar;
        this.f25758h = bVar;
    }
}
