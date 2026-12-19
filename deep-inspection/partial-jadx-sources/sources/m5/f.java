package m5;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class f extends InputStream {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f17455e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final InputStream f17456h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte[] f17457i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17458j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f17459k;

    public f(c cVar, InputStream inputStream, byte[] bArr, int i6, int i10) {
        this.f17455e = cVar;
        this.f17456h = inputStream;
        this.f17457i = bArr;
        this.f17458j = i6;
        this.f17459k = i10;
    }

    public final void N() {
        byte[] bArr = this.f17457i;
        if (bArr != null) {
            this.f17457i = null;
            c cVar = this.f17455e;
            if (cVar != null) {
                cVar.b(bArr);
            }
        }
    }

    @Override // java.io.InputStream
    public final int available() {
        return this.f17457i != null ? this.f17459k - this.f17458j : this.f17456h.available();
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        N();
        this.f17456h.close();
    }

    @Override // java.io.InputStream
    public final void mark(int i6) {
        if (this.f17457i == null) {
            this.f17456h.mark(i6);
        }
    }

    @Override // java.io.InputStream
    public final boolean markSupported() {
        return this.f17457i == null && this.f17456h.markSupported();
    }

    @Override // java.io.InputStream
    public final int read() {
        byte[] bArr = this.f17457i;
        if (bArr == null) {
            return this.f17456h.read();
        }
        int i6 = this.f17458j;
        int i10 = i6 + 1;
        this.f17458j = i10;
        int i11 = bArr[i6] & 255;
        if (i10 >= this.f17459k) {
            N();
        }
        return i11;
    }

    @Override // java.io.InputStream
    public final void reset() throws IOException {
        if (this.f17457i == null) {
            this.f17456h.reset();
        }
    }

    @Override // java.io.InputStream
    public final long skip(long j10) {
        long j11;
        if (this.f17457i != null) {
            int i6 = this.f17458j;
            long j12 = this.f17459k - i6;
            if (j12 > j10) {
                this.f17458j = i6 + ((int) j10);
                return j10;
            }
            N();
            j11 = j12 + 0;
            j10 -= j12;
        } else {
            j11 = 0;
        }
        return j10 > 0 ? j11 + this.f17456h.skip(j10) : j11;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr) {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i6, int i10) {
        byte[] bArr2 = this.f17457i;
        if (bArr2 != null) {
            int i11 = this.f17458j;
            int i12 = this.f17459k;
            int i13 = i12 - i11;
            if (i10 > i13) {
                i10 = i13;
            }
            System.arraycopy(bArr2, i11, bArr, i6, i10);
            int i14 = this.f17458j + i10;
            this.f17458j = i14;
            if (i14 >= i12) {
                N();
            }
            return i10;
        }
        return this.f17456h.read(bArr, i6, i10);
    }
}
