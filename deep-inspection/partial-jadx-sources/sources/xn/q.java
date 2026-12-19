package xn;

import com.android.systemui.shared.system.QuickStepContract;
import java.io.EOFException;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f25798e = new f();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final v f25799h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f25800i;

    public q(v vVar) {
        if (vVar == null) {
            throw new NullPointerException("source == null");
        }
        this.f25799h = vVar;
    }

    @Override // xn.v
    public final long C(f fVar, long j10) {
        if (fVar == null) {
            throw new IllegalArgumentException("sink == null");
        }
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        f fVar2 = this.f25798e;
        if (fVar2.f25770h == 0 && this.f25799h.C(fVar2, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1) {
            return -1L;
        }
        return fVar2.C(fVar, Math.min(j10, fVar2.f25770h));
    }

    @Override // xn.h
    public final String E(Charset charset) {
        if (charset == null) {
            throw new IllegalArgumentException("charset == null");
        }
        f fVar = this.f25798e;
        fVar.getClass();
        v vVar = this.f25799h;
        if (vVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        while (vVar.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) != -1) {
        }
        return fVar.E(charset);
    }

    @Override // xn.h
    public final byte G() throws EOFException {
        T(1L);
        return this.f25798e.G();
    }

    @Override // xn.h
    public final void J(long j10) throws EOFException {
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        while (j10 > 0) {
            f fVar = this.f25798e;
            if (fVar.f25770h == 0 && this.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1) {
                throw new EOFException();
            }
            long jMin = Math.min(j10, fVar.f25770h);
            fVar.J(jMin);
            j10 -= jMin;
        }
    }

    @Override // xn.h
    public final boolean K(long j10) {
        f fVar;
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        do {
            fVar = this.f25798e;
            if (fVar.f25770h >= j10) {
                return true;
            }
        } while (this.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) != -1);
        return false;
    }

    @Override // xn.h
    public final String M() {
        return w(Long.MAX_VALUE);
    }

    public final long N(byte b3, long j10, long j11) {
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        long jMax = 0;
        if (j11 < 0) {
            throw new IllegalArgumentException(String.format("fromIndex=%s toIndex=%s", 0L, Long.valueOf(j11)));
        }
        while (jMax < j11) {
            long jZ = this.f25798e.Z(b3, jMax, j11);
            if (jZ != -1) {
                return jZ;
            }
            f fVar = this.f25798e;
            long j12 = fVar.f25770h;
            if (j12 >= j11 || this.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1) {
                break;
            }
            jMax = Math.max(jMax, j12);
        }
        return -1L;
    }

    @Override // xn.h
    public final short S() throws EOFException {
        T(2L);
        return this.f25798e.S();
    }

    @Override // xn.h
    public final void T(long j10) throws EOFException {
        if (!K(j10)) {
            throw new EOFException();
        }
    }

    public final q U() {
        return new q(new o(this));
    }

    @Override // xn.h
    public final long W() throws EOFException {
        f fVar;
        T(1L);
        int i6 = 0;
        while (true) {
            int i10 = i6 + 1;
            boolean zK = K(i10);
            fVar = this.f25798e;
            if (!zK) {
                break;
            }
            byte bY = fVar.Y(i6);
            if ((bY < 48 || bY > 57) && ((bY < 97 || bY > 102) && (bY < 65 || bY > 70))) {
                if (i6 != 0) {
                    break;
                }
                throw new NumberFormatException(String.format("Expected leading [0-9a-fA-F] character but was %#x", Byte.valueOf(bY)));
            }
            i6 = i10;
        }
        return fVar.W();
    }

    @Override // xn.h
    public final e X() {
        return new e(this, 1);
    }

    public final void Y(byte[] bArr) throws EOFException {
        f fVar = this.f25798e;
        int i6 = 0;
        try {
            T(bArr.length);
            fVar.getClass();
            while (i6 < bArr.length) {
                int iB0 = fVar.b0(bArr, i6, bArr.length - i6);
                if (iB0 == -1) {
                    throw new EOFException();
                }
                i6 += iB0;
            }
        } catch (EOFException e3) {
            while (true) {
                long j10 = fVar.f25770h;
                if (j10 <= 0) {
                    throw e3;
                }
                int iB1 = fVar.b0(bArr, i6, (int) j10);
                if (iB1 == -1) {
                    throw new AssertionError();
                }
                i6 += iB1;
            }
        }
    }

    @Override // xn.v
    public final x a() {
        return this.f25799h.a();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable, java.nio.channels.Channel
    public final void close() {
        if (this.f25800i) {
            return;
        }
        this.f25800i = true;
        this.f25799h.close();
        this.f25798e.N();
    }

    @Override // xn.h
    public final f f() {
        return this.f25798e;
    }

    @Override // xn.h
    public final i g(long j10) throws EOFException {
        T(j10);
        return this.f25798e.g(j10);
    }

    @Override // java.nio.channels.Channel
    public final boolean isOpen() {
        return !this.f25800i;
    }

    @Override // xn.h
    public final boolean k(i iVar) {
        byte[] bArr = iVar.f25773e;
        int length = bArr.length;
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        if (length < 0 || bArr.length - 0 < length) {
            return false;
        }
        for (int i6 = 0; i6 < length; i6++) {
            long j10 = ((long) i6) + 0;
            if (!K(1 + j10)) {
                return false;
            }
            if (this.f25798e.Y(j10) != iVar.f25773e[0 + i6]) {
                return false;
            }
        }
        return true;
    }

    @Override // xn.h
    public final int n() throws EOFException {
        T(4L);
        return this.f25798e.n();
    }

    @Override // xn.h
    public final boolean q() {
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        f fVar = this.f25798e;
        return fVar.q() && this.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1;
    }

    @Override // java.nio.channels.ReadableByteChannel
    public final int read(ByteBuffer byteBuffer) {
        f fVar = this.f25798e;
        if (fVar.f25770h == 0 && this.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1) {
            return -1;
        }
        return fVar.read(byteBuffer);
    }

    @Override // xn.h
    public final long s(i iVar) {
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        long jMax = 0;
        while (true) {
            f fVar = this.f25798e;
            long jA0 = fVar.a0(jMax, iVar);
            if (jA0 != -1) {
                return jA0;
            }
            long j10 = fVar.f25770h;
            if (this.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) == -1) {
                return -1L;
            }
            jMax = Math.max(jMax, j10);
        }
    }

    @Override // xn.h
    public final int t(n nVar) throws EOFException {
        f fVar;
        if (this.f25800i) {
            throw new IllegalStateException("closed");
        }
        do {
            fVar = this.f25798e;
            int iH0 = fVar.h0(nVar, true);
            if (iH0 == -1) {
                return -1;
            }
            if (iH0 != -2) {
                fVar.J(nVar.f25787e[iH0].j());
                return iH0;
            }
        } while (this.f25799h.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) != -1);
        return -1;
    }

    public final String toString() {
        return "buffer(" + this.f25799h + ")";
    }

    @Override // xn.h
    public final String w(long j10) throws EOFException {
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("limit < 0: ", j10));
        }
        long j11 = j10 == Long.MAX_VALUE ? Long.MAX_VALUE : j10 + 1;
        long jN = N((byte) 10, 0L, j11);
        f fVar = this.f25798e;
        if (jN != -1) {
            return fVar.g0(jN);
        }
        if (j11 < Long.MAX_VALUE && K(j11) && fVar.Y(j11 - 1) == 13 && K(1 + j11) && fVar.Y(j11) == 10) {
            return fVar.g0(j11);
        }
        f fVar2 = new f();
        fVar.U(fVar2, 0L, Math.min(32L, fVar.f25770h));
        StringBuilder sb2 = new StringBuilder("\\n not found: limit=");
        sb2.append(Math.min(fVar.f25770h, j10));
        sb2.append(" content=");
        try {
            sb2.append(new i(fVar2.c0(fVar2.f25770h)).f());
            sb2.append((char) 8230);
            throw new EOFException(sb2.toString());
        } catch (EOFException e3) {
            throw new AssertionError(e3);
        }
    }
}
