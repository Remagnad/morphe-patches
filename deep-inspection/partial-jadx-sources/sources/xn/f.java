package xn;

import androidx.appcompat.widget.b3;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import java.io.EOFException;
import java.nio.ByteBuffer;
import java.nio.channels.ByteChannel;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements h, g, Cloneable, ByteChannel {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final byte[] f25768i = {48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 97, 98, 99, 100, 101, 102};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r f25769e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f25770h;

    @Override // xn.v
    public final long C(f fVar, long j10) {
        if (fVar == null) {
            throw new IllegalArgumentException("sink == null");
        }
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("byteCount < 0: ", j10));
        }
        long j11 = this.f25770h;
        if (j11 == 0) {
            return -1L;
        }
        if (j10 > j11) {
            j10 = j11;
        }
        fVar.R(this, j10);
        return j10;
    }

    @Override // xn.g
    public final g D(String str) {
        o0(0, str.length(), str);
        return this;
    }

    @Override // xn.h
    public final String E(Charset charset) {
        try {
            return d0(this.f25770h, charset);
        } catch (EOFException e3) {
            throw new AssertionError(e3);
        }
    }

    @Override // xn.h
    public final byte G() {
        long j10 = this.f25770h;
        if (j10 == 0) {
            throw new IllegalStateException("size == 0");
        }
        r rVar = this.f25769e;
        int i6 = rVar.f25802b;
        int i10 = rVar.f25803c;
        int i11 = i6 + 1;
        byte b3 = rVar.f25801a[i6];
        this.f25770h = j10 - 1;
        if (i11 == i10) {
            this.f25769e = rVar.a();
            s.X(rVar);
        } else {
            rVar.f25802b = i11;
        }
        return b3;
    }

    @Override // xn.g
    public final /* bridge */ /* synthetic */ g I(long j10) {
        l0(j10);
        return this;
    }

    @Override // xn.h
    public final void J(long j10) throws EOFException {
        while (j10 > 0) {
            r rVar = this.f25769e;
            if (rVar == null) {
                throw new EOFException();
            }
            int iMin = (int) Math.min(j10, rVar.f25803c - rVar.f25802b);
            long j11 = iMin;
            this.f25770h -= j11;
            j10 -= j11;
            r rVar2 = this.f25769e;
            int i6 = rVar2.f25802b + iMin;
            rVar2.f25802b = i6;
            if (i6 == rVar2.f25803c) {
                this.f25769e = rVar2.a();
                s.X(rVar2);
            }
        }
    }

    @Override // xn.h
    public final boolean K(long j10) {
        return this.f25770h >= j10;
    }

    @Override // xn.h
    public final String M() {
        return w(Long.MAX_VALUE);
    }

    public final void N() {
        try {
            J(this.f25770h);
        } catch (EOFException e3) {
            throw new AssertionError(e3);
        }
    }

    @Override // xn.g
    public final g P(byte[] bArr) {
        j0(bArr, 0, bArr.length);
        return this;
    }

    @Override // xn.u
    public final void R(f fVar, long j10) {
        r rVarG0;
        if (fVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        if (fVar == this) {
            throw new IllegalArgumentException("source == this");
        }
        y.a(fVar.f25770h, 0L, j10);
        while (j10 > 0) {
            r rVar = fVar.f25769e;
            int i6 = rVar.f25803c - rVar.f25802b;
            if (j10 < i6) {
                r rVar2 = this.f25769e;
                r rVar3 = rVar2 != null ? rVar2.f25807g : null;
                if (rVar3 != null && rVar3.f25805e) {
                    if ((((long) rVar3.f25803c) + j10) - ((long) (rVar3.f25804d ? 0 : rVar3.f25802b)) <= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) {
                        rVar.d(rVar3, (int) j10);
                        fVar.f25770h -= j10;
                        this.f25770h += j10;
                        return;
                    }
                }
                int i10 = (int) j10;
                if (i10 <= 0 || i10 > i6) {
                    throw new IllegalArgumentException();
                }
                if (i10 >= 1024) {
                    rVarG0 = rVar.c();
                } else {
                    rVarG0 = s.g0();
                    System.arraycopy(rVar.f25801a, rVar.f25802b, rVarG0.f25801a, 0, i10);
                }
                rVarG0.f25803c = rVarG0.f25802b + i10;
                rVar.f25802b += i10;
                rVar.f25807g.b(rVarG0);
                fVar.f25769e = rVarG0;
            }
            r rVar4 = fVar.f25769e;
            long j11 = rVar4.f25803c - rVar4.f25802b;
            fVar.f25769e = rVar4.a();
            r rVar5 = this.f25769e;
            if (rVar5 == null) {
                this.f25769e = rVar4;
                rVar4.f25807g = rVar4;
                rVar4.f25806f = rVar4;
            } else {
                rVar5.f25807g.b(rVar4);
                r rVar6 = rVar4.f25807g;
                if (rVar6 == rVar4) {
                    throw new IllegalStateException();
                }
                if (rVar6.f25805e) {
                    int i11 = rVar4.f25803c - rVar4.f25802b;
                    if (i11 <= (8192 - rVar6.f25803c) + (rVar6.f25804d ? 0 : rVar6.f25802b)) {
                        rVar4.d(rVar6, i11);
                        rVar4.a();
                        s.X(rVar4);
                    }
                }
            }
            fVar.f25770h -= j11;
            this.f25770h += j11;
            j10 -= j11;
        }
    }

    @Override // xn.h
    public final short S() {
        long j10 = this.f25770h;
        if (j10 < 2) {
            throw new IllegalStateException("size < 2: " + this.f25770h);
        }
        r rVar = this.f25769e;
        int i6 = rVar.f25802b;
        int i10 = rVar.f25803c;
        if (i10 - i6 < 2) {
            return (short) ((G() & 255) | ((G() & 255) << 8));
        }
        int i11 = i6 + 1;
        byte[] bArr = rVar.f25801a;
        int i12 = i11 + 1;
        int i13 = ((bArr[i6] & 255) << 8) | (bArr[i11] & 255);
        this.f25770h = j10 - 2;
        if (i12 == i10) {
            this.f25769e = rVar.a();
            s.X(rVar);
        } else {
            rVar.f25802b = i12;
        }
        return (short) i13;
    }

    @Override // xn.h
    public final void T(long j10) throws EOFException {
        if (this.f25770h < j10) {
            throw new EOFException();
        }
    }

    public final void U(f fVar, long j10, long j11) {
        if (fVar == null) {
            throw new IllegalArgumentException("out == null");
        }
        y.a(this.f25770h, j10, j11);
        if (j11 == 0) {
            return;
        }
        fVar.f25770h += j11;
        r rVar = this.f25769e;
        while (true) {
            long j12 = rVar.f25803c - rVar.f25802b;
            if (j10 < j12) {
                break;
            }
            j10 -= j12;
            rVar = rVar.f25806f;
        }
        while (j11 > 0) {
            r rVarC = rVar.c();
            int i6 = (int) (((long) rVarC.f25802b) + j10);
            rVarC.f25802b = i6;
            rVarC.f25803c = Math.min(i6 + ((int) j11), rVarC.f25803c);
            r rVar2 = fVar.f25769e;
            if (rVar2 == null) {
                rVarC.f25807g = rVarC;
                rVarC.f25806f = rVarC;
                fVar.f25769e = rVarC;
            } else {
                rVar2.f25807g.b(rVarC);
            }
            j11 -= (long) (rVarC.f25803c - rVarC.f25802b);
            rVar = rVar.f25806f;
            j10 = 0;
        }
    }

    @Override // xn.h
    public final long W() {
        int i6;
        int i10;
        if (this.f25770h == 0) {
            throw new IllegalStateException("size == 0");
        }
        int i11 = 0;
        boolean z2 = false;
        long j10 = 0;
        do {
            r rVar = this.f25769e;
            byte[] bArr = rVar.f25801a;
            int i12 = rVar.f25802b;
            int i13 = rVar.f25803c;
            while (i12 < i13) {
                byte b3 = bArr[i12];
                if (b3 < 48 || b3 > 57) {
                    if (b3 >= 97 && b3 <= 102) {
                        i6 = b3 - 97;
                    } else {
                        if (b3 < 65 || b3 > 70) {
                            if (i11 != 0) {
                                z2 = true;
                                break;
                            }
                            throw new NumberFormatException("Expected leading [0-9a-fA-F] character but was 0x" + Integer.toHexString(b3));
                        }
                        i6 = b3 - 65;
                    }
                    i10 = i6 + 10;
                } else {
                    i10 = b3 - 48;
                }
                if (((-1152921504606846976L) & j10) != 0) {
                    f fVar = new f();
                    fVar.l0(j10);
                    fVar.k0(b3);
                    throw new NumberFormatException("Number too large: ".concat(fVar.e0()));
                }
                j10 = (j10 << 4) | ((long) i10);
                i12++;
                i11++;
            }
            if (i12 == i13) {
                this.f25769e = rVar.a();
                s.X(rVar);
            } else {
                rVar.f25802b = i12;
            }
            if (z2) {
                break;
            }
        } while (this.f25769e != null);
        this.f25770h -= (long) i11;
        return j10;
    }

    @Override // xn.h
    public final e X() {
        return new e(this, 0);
    }

    public final byte Y(long j10) {
        int i6;
        y.a(this.f25770h, j10, 1L);
        long j11 = this.f25770h;
        if (j11 - j10 <= j10) {
            long j12 = j10 - j11;
            r rVar = this.f25769e;
            do {
                rVar = rVar.f25807g;
                int i10 = rVar.f25803c;
                i6 = rVar.f25802b;
                j12 += (long) (i10 - i6);
            } while (j12 < 0);
            return rVar.f25801a[i6 + ((int) j12)];
        }
        r rVar2 = this.f25769e;
        while (true) {
            int i11 = rVar2.f25803c;
            int i12 = rVar2.f25802b;
            long j13 = i11 - i12;
            if (j10 < j13) {
                return rVar2.f25801a[i12 + ((int) j10)];
            }
            j10 -= j13;
            rVar2 = rVar2.f25806f;
        }
    }

    public final long Z(byte b3, long j10, long j11) {
        r rVar;
        long j12 = 0;
        if (j10 < 0 || j11 < j10) {
            throw new IllegalArgumentException(String.format("size=%s fromIndex=%s toIndex=%s", Long.valueOf(this.f25770h), Long.valueOf(j10), Long.valueOf(j11)));
        }
        long j13 = this.f25770h;
        long j14 = j11 > j13 ? j13 : j11;
        if (j10 == j14 || (rVar = this.f25769e) == null) {
            return -1L;
        }
        if (j13 - j10 < j10) {
            while (j13 > j10) {
                rVar = rVar.f25807g;
                j13 -= (long) (rVar.f25803c - rVar.f25802b);
            }
        } else {
            while (true) {
                long j15 = ((long) (rVar.f25803c - rVar.f25802b)) + j12;
                if (j15 >= j10) {
                    break;
                }
                rVar = rVar.f25806f;
                j12 = j15;
            }
            j13 = j12;
        }
        r rVar2 = rVar;
        long j16 = j10;
        while (j13 < j14) {
            byte[] bArr = rVar2.f25801a;
            int iMin = (int) Math.min(rVar2.f25803c, (((long) rVar2.f25802b) + j14) - j13);
            for (int i6 = (int) ((((long) rVar2.f25802b) + j16) - j13); i6 < iMin; i6++) {
                if (bArr[i6] == b3) {
                    return ((long) (i6 - rVar2.f25802b)) + j13;
                }
            }
            j13 += (long) (rVar2.f25803c - rVar2.f25802b);
            rVar2 = rVar2.f25806f;
            j16 = j13;
        }
        return -1L;
    }

    @Override // xn.v
    public final x a() {
        return x.f25815d;
    }

    public final long a0(long j10, i iVar) {
        int i6;
        int i10;
        long j11 = 0;
        if (j10 < 0) {
            throw new IllegalArgumentException("fromIndex < 0");
        }
        r rVar = this.f25769e;
        if (rVar == null) {
            return -1L;
        }
        long j12 = this.f25770h;
        if (j12 - j10 < j10) {
            while (j12 > j10) {
                rVar = rVar.f25807g;
                j12 -= (long) (rVar.f25803c - rVar.f25802b);
            }
        } else {
            while (true) {
                long j13 = ((long) (rVar.f25803c - rVar.f25802b)) + j11;
                if (j13 >= j10) {
                    break;
                }
                rVar = rVar.f25806f;
                j11 = j13;
            }
            j12 = j11;
        }
        byte[] bArr = iVar.f25773e;
        if (bArr.length == 2) {
            byte b3 = bArr[0];
            byte b10 = bArr[1];
            while (j12 < this.f25770h) {
                byte[] bArr2 = rVar.f25801a;
                i6 = (int) ((((long) rVar.f25802b) + j10) - j12);
                int i11 = rVar.f25803c;
                while (i6 < i11) {
                    byte b11 = bArr2[i6];
                    if (b11 == b3 || b11 == b10) {
                        i10 = rVar.f25802b;
                        return ((long) (i6 - i10)) + j12;
                    }
                    i6++;
                }
                j12 += (long) (rVar.f25803c - rVar.f25802b);
                rVar = rVar.f25806f;
                j10 = j12;
            }
            return -1L;
        }
        while (j12 < this.f25770h) {
            byte[] bArr3 = rVar.f25801a;
            i6 = (int) ((((long) rVar.f25802b) + j10) - j12);
            int i12 = rVar.f25803c;
            while (i6 < i12) {
                byte b12 = bArr3[i6];
                for (byte b13 : bArr) {
                    if (b12 == b13) {
                        i10 = rVar.f25802b;
                        return ((long) (i6 - i10)) + j12;
                    }
                }
                i6++;
            }
            j12 += (long) (rVar.f25803c - rVar.f25802b);
            rVar = rVar.f25806f;
            j10 = j12;
        }
        return -1L;
    }

    public final int b0(byte[] bArr, int i6, int i10) {
        y.a(bArr.length, i6, i10);
        r rVar = this.f25769e;
        if (rVar == null) {
            return -1;
        }
        int iMin = Math.min(i10, rVar.f25803c - rVar.f25802b);
        System.arraycopy(rVar.f25801a, rVar.f25802b, bArr, i6, iMin);
        int i11 = rVar.f25802b + iMin;
        rVar.f25802b = i11;
        this.f25770h -= (long) iMin;
        if (i11 == rVar.f25803c) {
            this.f25769e = rVar.a();
            s.X(rVar);
        }
        return iMin;
    }

    public final byte[] c0(long j10) throws EOFException {
        y.a(this.f25770h, 0L, j10);
        if (j10 > 2147483647L) {
            throw new IllegalArgumentException(i4.e.h("byteCount > Integer.MAX_VALUE: ", j10));
        }
        int i6 = (int) j10;
        byte[] bArr = new byte[i6];
        int i10 = 0;
        while (i10 < i6) {
            int iB0 = b0(bArr, i10, i6 - i10);
            if (iB0 == -1) {
                throw new EOFException();
            }
            i10 += iB0;
        }
        return bArr;
    }

    public final Object clone() {
        f fVar = new f();
        if (this.f25770h != 0) {
            r rVarC = this.f25769e.c();
            fVar.f25769e = rVarC;
            rVarC.f25807g = rVarC;
            rVarC.f25806f = rVarC;
            r rVar = this.f25769e;
            while (true) {
                rVar = rVar.f25806f;
                if (rVar == this.f25769e) {
                    break;
                }
                fVar.f25769e.f25807g.b(rVar.c());
            }
            fVar.f25770h = this.f25770h;
        }
        return fVar;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable, java.nio.channels.Channel, xn.u
    public final void close() {
    }

    public final String d0(long j10, Charset charset) {
        y.a(this.f25770h, 0L, j10);
        if (charset == null) {
            throw new IllegalArgumentException("charset == null");
        }
        if (j10 > 2147483647L) {
            throw new IllegalArgumentException(i4.e.h("byteCount > Integer.MAX_VALUE: ", j10));
        }
        if (j10 == 0) {
            return "";
        }
        r rVar = this.f25769e;
        int i6 = rVar.f25802b;
        if (((long) i6) + j10 > rVar.f25803c) {
            return new String(c0(j10), charset);
        }
        String str = new String(rVar.f25801a, i6, (int) j10, charset);
        int i10 = (int) (((long) rVar.f25802b) + j10);
        rVar.f25802b = i10;
        this.f25770h -= j10;
        if (i10 == rVar.f25803c) {
            this.f25769e = rVar.a();
            s.X(rVar);
        }
        return str;
    }

    public final String e0() {
        try {
            return d0(this.f25770h, y.f25819a);
        } catch (EOFException e3) {
            throw new AssertionError(e3);
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        long j10 = this.f25770h;
        if (j10 != fVar.f25770h) {
            return false;
        }
        long j11 = 0;
        if (j10 == 0) {
            return true;
        }
        r rVar = this.f25769e;
        r rVar2 = fVar.f25769e;
        int i6 = rVar.f25802b;
        int i10 = rVar2.f25802b;
        while (j11 < this.f25770h) {
            long jMin = Math.min(rVar.f25803c - i6, rVar2.f25803c - i10);
            int i11 = 0;
            while (i11 < jMin) {
                int i12 = i6 + 1;
                int i13 = i10 + 1;
                if (rVar.f25801a[i6] != rVar2.f25801a[i10]) {
                    return false;
                }
                i11++;
                i6 = i12;
                i10 = i13;
            }
            if (i6 == rVar.f25803c) {
                rVar = rVar.f25806f;
                i6 = rVar.f25802b;
            }
            if (i10 == rVar2.f25803c) {
                rVar2 = rVar2.f25806f;
                i10 = rVar2.f25802b;
            }
            j11 += jMin;
        }
        return true;
    }

    @Override // xn.h
    public final f f() {
        return this;
    }

    public final String f0(long j10) {
        return d0(j10, y.f25819a);
    }

    @Override // xn.g, xn.u, java.io.Flushable
    public final void flush() {
    }

    @Override // xn.h
    public final i g(long j10) {
        return new i(c0(j10));
    }

    public final String g0(long j10) throws EOFException {
        if (j10 > 0) {
            long j11 = j10 - 1;
            if (Y(j11) == 13) {
                String strF0 = f0(j11);
                J(2L);
                return strF0;
            }
        }
        String strF1 = f0(j10);
        J(1L);
        return strF1;
    }

    public final int h0(n nVar, boolean z2) {
        int i6;
        byte[] bArr;
        int i10;
        int i11;
        byte[] bArr2;
        int i12;
        r rVar;
        r rVar2 = this.f25769e;
        if (rVar2 == null) {
            if (z2) {
                return -2;
            }
            return nVar.indexOf(i.f25772k);
        }
        int i13 = rVar2.f25802b;
        int i14 = rVar2.f25803c;
        int[] iArr = nVar.f25788h;
        byte[] bArr3 = rVar2.f25801a;
        r rVar3 = rVar2;
        int i15 = 0;
        int i16 = -1;
        loop0: while (true) {
            int i17 = i15 + 1;
            int i18 = iArr[i15];
            int i19 = i17 + 1;
            int i20 = iArr[i17];
            if (i20 != -1) {
                i16 = i20;
            }
            if (rVar3 == null) {
                break;
            }
            if (i18 >= 0) {
                int i21 = i13 + 1;
                int i22 = bArr3[i13] & 255;
                int i23 = i19 + i18;
                while (i19 != i23) {
                    if (i22 == iArr[i19]) {
                        i6 = iArr[i19 + i18];
                        if (i21 == i14) {
                            rVar3 = rVar3.f25806f;
                            i11 = rVar3.f25802b;
                            i10 = rVar3.f25803c;
                            bArr = rVar3.f25801a;
                            if (rVar3 == rVar2) {
                                rVar3 = null;
                            }
                        } else {
                            bArr = bArr3;
                            i10 = i14;
                            i11 = i21;
                        }
                    } else {
                        i19++;
                    }
                }
                return i16;
            }
            int i24 = (i18 * (-1)) + i19;
            while (true) {
                int i25 = i13 + 1;
                int i26 = i19 + 1;
                if ((bArr3[i13] & 255) != iArr[i19]) {
                    return i16;
                }
                boolean z3 = i26 == i24;
                if (i25 == i14) {
                    r rVar4 = rVar3.f25806f;
                    i12 = rVar4.f25802b;
                    int i27 = rVar4.f25803c;
                    bArr2 = rVar4.f25801a;
                    if (rVar4 != rVar2) {
                        rVar = rVar4;
                        i14 = i27;
                    } else {
                        if (!z3) {
                            break loop0;
                        }
                        i14 = i27;
                        rVar = null;
                    }
                } else {
                    r rVar5 = rVar3;
                    bArr2 = bArr3;
                    i12 = i25;
                    rVar = rVar5;
                }
                if (z3) {
                    i6 = iArr[i26];
                    int i28 = i12;
                    i10 = i14;
                    i11 = i28;
                    byte[] bArr4 = bArr2;
                    rVar3 = rVar;
                    bArr = bArr4;
                    break;
                }
                i13 = i12;
                bArr3 = bArr2;
                i19 = i26;
                rVar3 = rVar;
            }
            if (i6 >= 0) {
                return i6;
            }
            byte[] bArr5 = bArr;
            i15 = -i6;
            i13 = i11;
            i14 = i10;
            bArr3 = bArr5;
        }
        if (z2) {
            return -2;
        }
        return i16;
    }

    public final int hashCode() {
        r rVar = this.f25769e;
        if (rVar == null) {
            return 0;
        }
        int i6 = 1;
        do {
            int i10 = rVar.f25803c;
            for (int i11 = rVar.f25802b; i11 < i10; i11++) {
                i6 = (i6 * 31) + rVar.f25801a[i11];
            }
            rVar = rVar.f25806f;
        } while (rVar != this.f25769e);
        return i6;
    }

    public final r i0(int i6) {
        if (i6 < 1 || i6 > 8192) {
            throw new IllegalArgumentException();
        }
        r rVar = this.f25769e;
        if (rVar == null) {
            r rVarG0 = s.g0();
            this.f25769e = rVarG0;
            rVarG0.f25807g = rVarG0;
            rVarG0.f25806f = rVarG0;
            return rVarG0;
        }
        r rVar2 = rVar.f25807g;
        if (rVar2.f25803c + i6 <= 8192 && rVar2.f25805e) {
            return rVar2;
        }
        r rVarG1 = s.g0();
        rVar2.b(rVarG1);
        return rVarG1;
    }

    @Override // java.nio.channels.Channel
    public final boolean isOpen() {
        return true;
    }

    @Override // xn.g
    public final /* bridge */ /* synthetic */ g j(int i6) {
        n0(i6);
        return this;
    }

    public final void j0(byte[] bArr, int i6, int i10) {
        if (bArr == null) {
            throw new IllegalArgumentException("source == null");
        }
        long j10 = i10;
        y.a(bArr.length, i6, j10);
        int i11 = i10 + i6;
        while (i6 < i11) {
            r rVarI0 = i0(1);
            int iMin = Math.min(i11 - i6, 8192 - rVarI0.f25803c);
            System.arraycopy(bArr, i6, rVarI0.f25801a, rVarI0.f25803c, iMin);
            i6 += iMin;
            rVarI0.f25803c += iMin;
        }
        this.f25770h += j10;
    }

    @Override // xn.h
    public final boolean k(i iVar) {
        byte[] bArr = iVar.f25773e;
        int length = bArr.length;
        if (length < 0 || this.f25770h - 0 < length || bArr.length - 0 < length) {
            return false;
        }
        for (int i6 = 0; i6 < length; i6++) {
            if (Y(((long) i6) + 0) != iVar.f25773e[0 + i6]) {
                return false;
            }
        }
        return true;
    }

    public final void k0(int i6) {
        r rVarI0 = i0(1);
        int i10 = rVarI0.f25803c;
        rVarI0.f25803c = i10 + 1;
        rVarI0.f25801a[i10] = (byte) i6;
        this.f25770h++;
    }

    public final f l0(long j10) {
        if (j10 == 0) {
            k0(48);
            return this;
        }
        int iNumberOfTrailingZeros = (Long.numberOfTrailingZeros(Long.highestOneBit(j10)) / 4) + 1;
        r rVarI0 = i0(iNumberOfTrailingZeros);
        int i6 = rVarI0.f25803c;
        int i10 = i6 + iNumberOfTrailingZeros;
        while (true) {
            i10--;
            if (i10 < i6) {
                rVarI0.f25803c += iNumberOfTrailingZeros;
                this.f25770h += (long) iNumberOfTrailingZeros;
                return this;
            }
            rVarI0.f25801a[i10] = f25768i[(int) (15 & j10)];
            j10 >>>= 4;
        }
    }

    public final void m0(int i6) {
        r rVarI0 = i0(4);
        int i10 = rVarI0.f25803c;
        int i11 = i10 + 1;
        byte b3 = (byte) ((i6 >>> 24) & ScoverState.TYPE_NFC_SMART_COVER);
        byte[] bArr = rVarI0.f25801a;
        bArr[i10] = b3;
        int i12 = i11 + 1;
        bArr[i11] = (byte) ((i6 >>> 16) & ScoverState.TYPE_NFC_SMART_COVER);
        int i13 = i12 + 1;
        bArr[i12] = (byte) ((i6 >>> 8) & ScoverState.TYPE_NFC_SMART_COVER);
        bArr[i13] = (byte) (i6 & ScoverState.TYPE_NFC_SMART_COVER);
        rVarI0.f25803c = i13 + 1;
        this.f25770h += 4;
    }

    @Override // xn.h
    public final int n() {
        long j10 = this.f25770h;
        if (j10 < 4) {
            throw new IllegalStateException("size < 4: " + this.f25770h);
        }
        r rVar = this.f25769e;
        int i6 = rVar.f25802b;
        int i10 = rVar.f25803c;
        if (i10 - i6 < 4) {
            return (G() & 255) | ((G() & 255) << 24) | ((G() & 255) << 16) | ((G() & 255) << 8);
        }
        int i11 = i6 + 1;
        byte[] bArr = rVar.f25801a;
        int i12 = i11 + 1;
        int i13 = ((bArr[i6] & 255) << 24) | ((bArr[i11] & 255) << 16);
        int i14 = i12 + 1;
        int i15 = i13 | ((bArr[i12] & 255) << 8);
        int i16 = i14 + 1;
        int i17 = i15 | (bArr[i14] & 255);
        this.f25770h = j10 - 4;
        if (i16 == i10) {
            this.f25769e = rVar.a();
            s.X(rVar);
        } else {
            rVar.f25802b = i16;
        }
        return i17;
    }

    public final void n0(int i6) {
        r rVarI0 = i0(2);
        int i10 = rVarI0.f25803c;
        int i11 = i10 + 1;
        byte b3 = (byte) ((i6 >>> 8) & ScoverState.TYPE_NFC_SMART_COVER);
        byte[] bArr = rVarI0.f25801a;
        bArr[i10] = b3;
        bArr[i11] = (byte) (i6 & ScoverState.TYPE_NFC_SMART_COVER);
        rVarI0.f25803c = i11 + 1;
        this.f25770h += 2;
    }

    @Override // xn.g
    public final /* bridge */ /* synthetic */ g o(int i6) {
        m0(i6);
        return this;
    }

    public final void o0(int i6, int i10, String str) {
        char cCharAt;
        if (str == null) {
            throw new IllegalArgumentException("string == null");
        }
        if (i6 < 0) {
            throw new IllegalArgumentException(android.support.v4.media.e.l("beginIndex < 0: ", i6));
        }
        if (i10 < i6) {
            throw new IllegalArgumentException(android.support.v4.media.e.m("endIndex < beginIndex: ", i10, " < ", i6));
        }
        if (i10 > str.length()) {
            StringBuilder sbF = b3.f("endIndex > string.length: ", i10, " > ");
            sbF.append(str.length());
            throw new IllegalArgumentException(sbF.toString());
        }
        while (i6 < i10) {
            char cCharAt2 = str.charAt(i6);
            if (cCharAt2 < 128) {
                r rVarI0 = i0(1);
                int i11 = rVarI0.f25803c - i6;
                int iMin = Math.min(i10, 8192 - i11);
                int i12 = i6 + 1;
                byte[] bArr = rVarI0.f25801a;
                bArr[i6 + i11] = (byte) cCharAt2;
                while (true) {
                    i6 = i12;
                    if (i6 >= iMin || (cCharAt = str.charAt(i6)) >= 128) {
                        break;
                    }
                    i12 = i6 + 1;
                    bArr[i6 + i11] = (byte) cCharAt;
                }
                int i13 = rVarI0.f25803c;
                int i14 = (i11 + i6) - i13;
                rVarI0.f25803c = i13 + i14;
                this.f25770h += (long) i14;
            } else {
                if (cCharAt2 < 2048) {
                    k0((cCharAt2 >> 6) | 192);
                    k0((cCharAt2 & '?') | 128);
                } else if (cCharAt2 < 55296 || cCharAt2 > 57343) {
                    k0((cCharAt2 >> '\f') | 224);
                    k0(((cCharAt2 >> 6) & 63) | 128);
                    k0((cCharAt2 & '?') | 128);
                } else {
                    int i15 = i6 + 1;
                    char cCharAt3 = i15 < i10 ? str.charAt(i15) : (char) 0;
                    if (cCharAt2 > 56319 || cCharAt3 < 56320 || cCharAt3 > 57343) {
                        k0(63);
                        i6 = i15;
                    } else {
                        int i16 = (((cCharAt2 & 10239) << 10) | (9215 & cCharAt3)) + AppTransitionParams.TransitionParams.FLAG_WIDGET;
                        k0((i16 >> 18) | 240);
                        k0(((i16 >> 12) & 63) | 128);
                        k0(((i16 >> 6) & 63) | 128);
                        k0((i16 & 63) | 128);
                        i6 += 2;
                    }
                }
                i6++;
            }
        }
    }

    public final void p0(int i6) {
        if (i6 < 128) {
            k0(i6);
            return;
        }
        if (i6 < 2048) {
            k0((i6 >> 6) | 192);
            k0((i6 & 63) | 128);
            return;
        }
        if (i6 < 65536) {
            if (i6 >= 55296 && i6 <= 57343) {
                k0(63);
                return;
            }
            k0((i6 >> 12) | 224);
            k0(((i6 >> 6) & 63) | 128);
            k0((i6 & 63) | 128);
            return;
        }
        if (i6 > 1114111) {
            throw new IllegalArgumentException("Unexpected code point: " + Integer.toHexString(i6));
        }
        k0((i6 >> 18) | 240);
        k0(((i6 >> 12) & 63) | 128);
        k0(((i6 >> 6) & 63) | 128);
        k0((i6 & 63) | 128);
    }

    @Override // xn.h
    public final boolean q() {
        return this.f25770h == 0;
    }

    @Override // xn.g
    public final /* bridge */ /* synthetic */ g r(int i6) {
        k0(i6);
        return this;
    }

    @Override // java.nio.channels.ReadableByteChannel
    public final int read(ByteBuffer byteBuffer) {
        r rVar = this.f25769e;
        if (rVar == null) {
            return -1;
        }
        int iMin = Math.min(byteBuffer.remaining(), rVar.f25803c - rVar.f25802b);
        byteBuffer.put(rVar.f25801a, rVar.f25802b, iMin);
        int i6 = rVar.f25802b + iMin;
        rVar.f25802b = i6;
        this.f25770h -= (long) iMin;
        if (i6 == rVar.f25803c) {
            this.f25769e = rVar.a();
            s.X(rVar);
        }
        return iMin;
    }

    @Override // xn.h
    public final long s(i iVar) {
        return a0(0L, iVar);
    }

    @Override // xn.h
    public final int t(n nVar) {
        int iH0 = h0(nVar, false);
        if (iH0 == -1) {
            return -1;
        }
        try {
            J(nVar.f25787e[iH0].j());
            return iH0;
        } catch (EOFException unused) {
            throw new AssertionError();
        }
    }

    public final String toString() {
        long j10 = this.f25770h;
        if (j10 <= 2147483647L) {
            int i6 = (int) j10;
            return (i6 == 0 ? i.f25772k : new t(this, i6)).toString();
        }
        throw new IllegalArgumentException("size > Integer.MAX_VALUE: " + this.f25770h);
    }

    @Override // xn.h
    public final String w(long j10) throws EOFException {
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("limit < 0: ", j10));
        }
        long j11 = j10 != Long.MAX_VALUE ? j10 + 1 : Long.MAX_VALUE;
        long jZ = Z((byte) 10, 0L, j11);
        if (jZ != -1) {
            return g0(jZ);
        }
        if (j11 < this.f25770h && Y(j11 - 1) == 13 && Y(j11) == 10) {
            return g0(j11);
        }
        f fVar = new f();
        U(fVar, 0L, Math.min(32L, this.f25770h));
        StringBuilder sb2 = new StringBuilder("\\n not found: limit=");
        sb2.append(Math.min(this.f25770h, j10));
        sb2.append(" content=");
        try {
            sb2.append(new i(fVar.c0(fVar.f25770h)).f());
            sb2.append((char) 8230);
            throw new EOFException(sb2.toString());
        } catch (EOFException e3) {
            throw new AssertionError(e3);
        }
    }

    @Override // java.nio.channels.WritableByteChannel
    public final int write(ByteBuffer byteBuffer) {
        if (byteBuffer == null) {
            throw new IllegalArgumentException("source == null");
        }
        int iRemaining = byteBuffer.remaining();
        int i6 = iRemaining;
        while (i6 > 0) {
            r rVarI0 = i0(1);
            int iMin = Math.min(i6, 8192 - rVarI0.f25803c);
            byteBuffer.get(rVarI0.f25801a, rVarI0.f25803c, iMin);
            i6 -= iMin;
            rVarI0.f25803c += iMin;
        }
        this.f25770h += (long) iRemaining;
        return iRemaining;
    }
}
