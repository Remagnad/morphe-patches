package xn;

import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f25795e = new f();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final u f25796h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f25797i;

    public p(u uVar) {
        this.f25796h = uVar;
    }

    @Override // xn.g
    public final g D(String str) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        f fVar = this.f25795e;
        fVar.getClass();
        fVar.o0(0, str.length(), str);
        N();
        return this;
    }

    @Override // xn.g
    public final g I(long j10) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        this.f25795e.l0(j10);
        N();
        return this;
    }

    public final g N() {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        f fVar = this.f25795e;
        long j10 = fVar.f25770h;
        if (j10 == 0) {
            j10 = 0;
        } else {
            r rVar = fVar.f25769e.f25807g;
            int i6 = rVar.f25803c;
            if (i6 < 8192 && rVar.f25805e) {
                j10 -= (long) (i6 - rVar.f25802b);
            }
        }
        if (j10 > 0) {
            this.f25796h.R(fVar, j10);
        }
        return this;
    }

    @Override // xn.g
    public final g P(byte[] bArr) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        f fVar = this.f25795e;
        fVar.getClass();
        fVar.j0(bArr, 0, bArr.length);
        N();
        return this;
    }

    @Override // xn.u
    public final void R(f fVar, long j10) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        this.f25795e.R(fVar, j10);
        N();
    }

    public final g U(byte[] bArr, int i6, int i10) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        this.f25795e.j0(bArr, i6, i10);
        N();
        return this;
    }

    @Override // xn.u
    public final x a() {
        return this.f25796h.a();
    }

    @Override // xn.u, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws Throwable {
        u uVar = this.f25796h;
        if (this.f25797i) {
            return;
        }
        f fVar = this.f25795e;
        long j10 = fVar.f25770h;
        if (j10 > 0) {
            uVar.R(fVar, j10);
        }
        th = null;
        try {
            uVar.close();
        } catch (Throwable th2) {
            if (th == null) {
                th = th2;
            }
        }
        this.f25797i = true;
        if (th == null) {
            return;
        }
        Charset charset = y.f25819a;
        throw th;
    }

    @Override // xn.g, xn.u, java.io.Flushable
    public final void flush() {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        f fVar = this.f25795e;
        long j10 = fVar.f25770h;
        u uVar = this.f25796h;
        if (j10 > 0) {
            uVar.R(fVar, j10);
        }
        uVar.flush();
    }

    @Override // java.nio.channels.Channel
    public final boolean isOpen() {
        return !this.f25797i;
    }

    @Override // xn.g
    public final g j(int i6) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        this.f25795e.n0(i6);
        N();
        return this;
    }

    @Override // xn.g
    public final g o(int i6) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        this.f25795e.m0(i6);
        N();
        return this;
    }

    @Override // xn.g
    public final g r(int i6) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        this.f25795e.k0(i6);
        N();
        return this;
    }

    public final String toString() {
        return "buffer(" + this.f25796h + ")";
    }

    @Override // java.nio.channels.WritableByteChannel
    public final int write(ByteBuffer byteBuffer) {
        if (this.f25797i) {
            throw new IllegalStateException("closed");
        }
        int iWrite = this.f25795e.write(byteBuffer);
        N();
        return iWrite;
    }
}
