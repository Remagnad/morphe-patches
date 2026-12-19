package xn;

import java.io.EOFException;
import java.io.IOException;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final h f25782e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Inflater f25783h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f25784i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f25785j;

    public l(q qVar, Inflater inflater) {
        this.f25782e = qVar;
        this.f25783h = inflater;
    }

    @Override // xn.v
    public final long C(f fVar, long j10) throws IOException {
        boolean z2;
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (this.f25785j) {
            throw new IllegalStateException("closed");
        }
        if (j10 == 0) {
            return 0L;
        }
        do {
            Inflater inflater = this.f25783h;
            boolean zNeedsInput = inflater.needsInput();
            h hVar = this.f25782e;
            if (zNeedsInput) {
                int i6 = this.f25784i;
                if (i6 != 0) {
                    int remaining = i6 - inflater.getRemaining();
                    this.f25784i -= remaining;
                    hVar.J(remaining);
                }
                if (inflater.getRemaining() != 0) {
                    throw new IllegalStateException("?");
                }
                if (hVar.q()) {
                    z2 = true;
                } else {
                    r rVar = hVar.f().f25769e;
                    int i10 = rVar.f25803c;
                    int i11 = rVar.f25802b;
                    int i12 = i10 - i11;
                    this.f25784i = i12;
                    inflater.setInput(rVar.f25801a, i11, i12);
                    z2 = false;
                }
            } else {
                z2 = false;
            }
            try {
                r rVarI0 = fVar.i0(1);
                int iInflate = inflater.inflate(rVarI0.f25801a, rVarI0.f25803c, (int) Math.min(j10, 8192 - rVarI0.f25803c));
                if (iInflate > 0) {
                    rVarI0.f25803c += iInflate;
                    long j11 = iInflate;
                    fVar.f25770h += j11;
                    return j11;
                }
                if (!inflater.finished() && !inflater.needsDictionary()) {
                }
                int i13 = this.f25784i;
                if (i13 != 0) {
                    int remaining2 = i13 - inflater.getRemaining();
                    this.f25784i -= remaining2;
                    hVar.J(remaining2);
                }
                if (rVarI0.f25802b != rVarI0.f25803c) {
                    return -1L;
                }
                fVar.f25769e = rVarI0.a();
                s.X(rVarI0);
                return -1L;
            } catch (DataFormatException e3) {
                throw new IOException(e3);
            }
        } while (!z2);
        throw new EOFException("source exhausted prematurely");
    }

    @Override // xn.v
    public final x a() {
        return this.f25782e.a();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f25785j) {
            return;
        }
        this.f25783h.end();
        this.f25785j = true;
        this.f25782e.close();
    }
}
