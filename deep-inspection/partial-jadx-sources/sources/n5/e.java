package n5;

import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import j5.m;
import j5.n;
import java.io.IOException;
import java.io.OutputStream;
import java.math.BigDecimal;
import java.math.BigInteger;
import m5.h;
import m5.i;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends a {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final OutputStream f18074q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final byte f18075r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public byte[] f18076s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f18077t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f18078u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f18079v;
    public char[] w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f18080x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final boolean f18081y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final byte[] f18073z = (byte[]) m5.b.f17438b.clone();
    public static final byte[] A = {110, 117, 108, 108};
    public static final byte[] B = {116, 114, 117, 101};
    public static final byte[] C = {102, 97, 108, 115, 101};

    public e(m5.c cVar, int i6, OutputStream outputStream, char c3) {
        super(cVar, i6);
        this.f18074q = outputStream;
        this.f18075r = (byte) c3;
        if (c3 != '\"') {
            this.f18058l = m5.b.a(c3);
        }
        this.f18081y = true;
        m5.c.a(cVar.f17451f);
        p5.a aVar = cVar.f17449d;
        aVar.getClass();
        int i10 = p5.a.f19691c[1];
        i10 = i10 <= 0 ? 0 : i10;
        byte[] bArr = (byte[]) aVar.f19693a.getAndSet(1, null);
        bArr = (bArr == null || bArr.length < i10) ? new byte[i10] : bArr;
        cVar.f17451f = bArr;
        this.f18076s = bArr;
        int length = bArr.length;
        this.f18078u = length;
        this.f18079v = length >> 3;
        m5.c.a(cVar.f17453h);
        char[] cArrA = cVar.f17449d.a(1, 0);
        cVar.f17453h = cArrA;
        this.w = cArrA;
        this.f18080x = cArrA.length;
        if (r0(j5.d.ESCAPE_NON_ASCII)) {
            this.f18059m = 127;
        }
    }

    public final void A0() throws IOException {
        if (this.f18077t + 4 >= this.f18078u) {
            u0();
        }
        System.arraycopy(A, 0, this.f18076s, this.f18077t, 4);
        this.f18077t += 4;
    }

    public final void B0(String str) throws IOException {
        int i6 = this.f18077t;
        int i10 = this.f18078u;
        if (i6 >= i10) {
            u0();
        }
        byte[] bArr = this.f18076s;
        int i11 = this.f18077t;
        this.f18077t = i11 + 1;
        byte b3 = this.f18075r;
        bArr[i11] = b3;
        l0(str);
        if (this.f18077t >= i10) {
            u0();
        }
        byte[] bArr2 = this.f18076s;
        int i12 = this.f18077t;
        this.f18077t = i12 + 1;
        bArr2[i12] = b3;
    }

    public final void C0(int i6, int i10, String str) throws IOException {
        int iV0;
        int iV1;
        char cCharAt;
        int i11 = i10 + i6;
        int i12 = this.f18077t;
        byte[] bArr = this.f18076s;
        int[] iArr = this.f18058l;
        while (i6 < i11 && (cCharAt = str.charAt(i6)) <= 127 && iArr[cCharAt] == 0) {
            bArr[i12] = (byte) cCharAt;
            i6++;
            i12++;
        }
        this.f18077t = i12;
        if (i6 < i11) {
            int i13 = this.f18059m;
            int i14 = this.f18078u;
            if (i13 == 0) {
                if (((i11 - i6) * 6) + i12 > i14) {
                    u0();
                }
                int i15 = this.f18077t;
                byte[] bArr2 = this.f18076s;
                int[] iArr2 = this.f18058l;
                while (i6 < i11) {
                    i6++;
                    char cCharAt2 = str.charAt(i6);
                    if (cCharAt2 <= 127) {
                        int i16 = iArr2[cCharAt2];
                        if (i16 == 0) {
                            bArr2[i15] = (byte) cCharAt2;
                            i15++;
                        } else if (i16 > 0) {
                            int i17 = i15 + 1;
                            bArr2[i15] = 92;
                            i15 = i17 + 1;
                            bArr2[i17] = (byte) i16;
                        } else {
                            iV1 = z0(cCharAt2, i15);
                            i15 = iV1;
                        }
                    } else if (cCharAt2 <= 2047) {
                        int i18 = i15 + 1;
                        bArr2[i15] = (byte) ((cCharAt2 >> 6) | 192);
                        i15 = i18 + 1;
                        bArr2[i18] = (byte) ((cCharAt2 & '?') | 128);
                    } else {
                        iV1 = v0(cCharAt2, i15);
                        i15 = iV1;
                    }
                }
                this.f18077t = i15;
                return;
            }
            if (((i11 - i6) * 6) + i12 > i14) {
                u0();
            }
            int i19 = this.f18077t;
            byte[] bArr3 = this.f18076s;
            int[] iArr3 = this.f18058l;
            int i20 = this.f18059m;
            while (i6 < i11) {
                i6++;
                char cCharAt3 = str.charAt(i6);
                if (cCharAt3 <= 127) {
                    int i21 = iArr3[cCharAt3];
                    if (i21 == 0) {
                        bArr3[i19] = (byte) cCharAt3;
                        i19++;
                    } else if (i21 > 0) {
                        int i22 = i19 + 1;
                        bArr3[i19] = 92;
                        i19 = i22 + 1;
                        bArr3[i22] = (byte) i21;
                    } else {
                        iV0 = z0(cCharAt3, i19);
                        i19 = iV0;
                    }
                } else {
                    if (cCharAt3 > i20) {
                        iV0 = z0(cCharAt3, i19);
                    } else if (cCharAt3 <= 2047) {
                        int i23 = i19 + 1;
                        bArr3[i19] = (byte) ((cCharAt3 >> 6) | 192);
                        i19 = i23 + 1;
                        bArr3[i23] = (byte) ((cCharAt3 & '?') | 128);
                    } else {
                        iV0 = v0(cCharAt3, i19);
                    }
                    i19 = iV0;
                }
            }
            this.f18077t = i19;
        }
    }

    public final void D0(char[] cArr, int i6, int i10) throws IOException {
        int iV0;
        int iV1;
        char c3;
        int i11 = i10 + i6;
        int i12 = this.f18077t;
        byte[] bArr = this.f18076s;
        int[] iArr = this.f18058l;
        while (i6 < i11 && (c3 = cArr[i6]) <= 127 && iArr[c3] == 0) {
            bArr[i12] = (byte) c3;
            i6++;
            i12++;
        }
        this.f18077t = i12;
        if (i6 < i11) {
            int i13 = this.f18059m;
            int i14 = this.f18078u;
            if (i13 == 0) {
                if (((i11 - i6) * 6) + i12 > i14) {
                    u0();
                }
                int i15 = this.f18077t;
                byte[] bArr2 = this.f18076s;
                int[] iArr2 = this.f18058l;
                while (i6 < i11) {
                    i6++;
                    char c7 = cArr[i6];
                    if (c7 <= 127) {
                        int i16 = iArr2[c7];
                        if (i16 == 0) {
                            bArr2[i15] = (byte) c7;
                            i15++;
                        } else if (i16 > 0) {
                            int i17 = i15 + 1;
                            bArr2[i15] = 92;
                            i15 = i17 + 1;
                            bArr2[i17] = (byte) i16;
                        } else {
                            iV1 = z0(c7, i15);
                            i15 = iV1;
                        }
                    } else if (c7 <= 2047) {
                        int i18 = i15 + 1;
                        bArr2[i15] = (byte) ((c7 >> 6) | 192);
                        i15 = i18 + 1;
                        bArr2[i18] = (byte) ((c7 & '?') | 128);
                    } else {
                        iV1 = v0(c7, i15);
                        i15 = iV1;
                    }
                }
                this.f18077t = i15;
                return;
            }
            if (((i11 - i6) * 6) + i12 > i14) {
                u0();
            }
            int i19 = this.f18077t;
            byte[] bArr3 = this.f18076s;
            int[] iArr3 = this.f18058l;
            int i20 = this.f18059m;
            while (i6 < i11) {
                i6++;
                char c10 = cArr[i6];
                if (c10 <= 127) {
                    int i21 = iArr3[c10];
                    if (i21 == 0) {
                        bArr3[i19] = (byte) c10;
                        i19++;
                    } else if (i21 > 0) {
                        int i22 = i19 + 1;
                        bArr3[i19] = 92;
                        i19 = i22 + 1;
                        bArr3[i22] = (byte) i21;
                    } else {
                        iV0 = z0(c10, i19);
                        i19 = iV0;
                    }
                } else {
                    if (c10 > i20) {
                        iV0 = z0(c10, i19);
                    } else if (c10 <= 2047) {
                        int i23 = i19 + 1;
                        bArr3[i19] = (byte) ((c10 >> 6) | 192);
                        i19 = i23 + 1;
                        bArr3[i23] = (byte) ((c10 & '?') | 128);
                    } else {
                        iV0 = v0(c10, i19);
                    }
                    i19 = iV0;
                }
            }
            this.f18077t = i19;
        }
    }

    public final void E0(String str, boolean z2) throws IOException {
        byte b3 = this.f18075r;
        int i6 = this.f18078u;
        if (z2) {
            if (this.f18077t >= i6) {
                u0();
            }
            byte[] bArr = this.f18076s;
            int i10 = this.f18077t;
            this.f18077t = i10 + 1;
            bArr[i10] = b3;
        }
        int length = str.length();
        int i11 = 0;
        while (length > 0) {
            int iMin = Math.min(this.f18079v, length);
            if (this.f18077t + iMin > i6) {
                u0();
            }
            C0(i11, iMin, str);
            i11 += iMin;
            length -= iMin;
        }
        if (z2) {
            if (this.f18077t >= i6) {
                u0();
            }
            byte[] bArr2 = this.f18076s;
            int i12 = this.f18077t;
            this.f18077t = i12 + 1;
            bArr2[i12] = b3;
        }
    }

    @Override // j5.e
    public final void U(boolean z2) throws IOException {
        x0("write a boolean value");
        if (this.f18077t + 5 >= this.f18078u) {
            u0();
        }
        byte[] bArr = z2 ? B : C;
        int length = bArr.length;
        System.arraycopy(bArr, 0, this.f18076s, this.f18077t, length);
        this.f18077t += length;
    }

    @Override // j5.e
    public final void Y() throws IOException {
        if (!this.f16119j.b()) {
            j5.e.N("Current context not Array but ".concat(this.f16119j.e()));
            throw null;
        }
        if (this.f14813e != null) {
            if (this.f16119j.f14838b + 1 > 0) {
                j0(' ');
            } else {
                j0(' ');
            }
            j0(']');
        } else {
            if (this.f18077t >= this.f18078u) {
                u0();
            }
            byte[] bArr = this.f18076s;
            int i6 = this.f18077t;
            this.f18077t = i6 + 1;
            bArr[i6] = 93;
        }
        this.f16119j = this.f16119j.f18068c;
    }

    @Override // j5.e
    public final void Z() throws IOException {
        if (!this.f16119j.c()) {
            j5.e.N("Current context not Object but ".concat(this.f16119j.e()));
            throw null;
        }
        m mVar = this.f14813e;
        if (mVar != null) {
            ((p5.e) mVar).a(this, this.f16119j.f14838b + 1);
        } else {
            if (this.f18077t >= this.f18078u) {
                u0();
            }
            byte[] bArr = this.f18076s;
            int i6 = this.f18077t;
            this.f18077t = i6 + 1;
            bArr[i6] = 125;
        }
        this.f16119j = this.f16119j.f18068c;
    }

    @Override // j5.e
    public final void a0(String str) throws IOException {
        m mVar = this.f14813e;
        int i6 = this.f18080x;
        boolean z2 = this.f18061o;
        int i10 = this.f18079v;
        byte b3 = this.f18075r;
        int i11 = 0;
        int i12 = this.f18078u;
        if (mVar == null) {
            int iF = this.f16119j.f(str);
            if (iF == 4) {
                j5.e.N("Can not write a field name, expecting a value");
                throw null;
            }
            if (iF == 1) {
                if (this.f18077t >= i12) {
                    u0();
                }
                byte[] bArr = this.f18076s;
                int i13 = this.f18077t;
                this.f18077t = i13 + 1;
                bArr[i13] = 44;
            }
            if (z2) {
                E0(str, false);
                return;
            }
            int length = str.length();
            if (length > i6) {
                E0(str, true);
                return;
            }
            if (this.f18077t >= i12) {
                u0();
            }
            byte[] bArr2 = this.f18076s;
            int i14 = this.f18077t;
            int i15 = i14 + 1;
            this.f18077t = i15;
            bArr2[i14] = b3;
            if (length <= i10) {
                if (i15 + length > i12) {
                    u0();
                }
                C0(0, length, str);
            } else {
                do {
                    int iMin = Math.min(i10, length);
                    if (this.f18077t + iMin > i12) {
                        u0();
                    }
                    C0(i11, iMin, str);
                    i11 += iMin;
                    length -= iMin;
                } while (length > 0);
            }
            if (this.f18077t >= i12) {
                u0();
            }
            byte[] bArr3 = this.f18076s;
            int i16 = this.f18077t;
            this.f18077t = i16 + 1;
            bArr3[i16] = b3;
            return;
        }
        int iF2 = this.f16119j.f(str);
        if (iF2 == 4) {
            j5.e.N("Can not write a field name, expecting a value");
            throw null;
        }
        if (iF2 == 1) {
            p5.e eVar = (p5.e) this.f14813e;
            eVar.f19711k.getClass();
            j0(',');
            eVar.f19707e.a(this, eVar.f19710j);
        } else {
            p5.e eVar2 = (p5.e) this.f14813e;
            eVar2.f19707e.a(this, eVar2.f19710j);
        }
        if (z2) {
            E0(str, false);
            return;
        }
        int length2 = str.length();
        if (length2 > i6) {
            E0(str, true);
            return;
        }
        if (this.f18077t >= i12) {
            u0();
        }
        byte[] bArr4 = this.f18076s;
        int i17 = this.f18077t;
        this.f18077t = i17 + 1;
        bArr4[i17] = b3;
        str.getChars(0, length2, this.w, 0);
        if (length2 <= i10) {
            if (this.f18077t + length2 > i12) {
                u0();
            }
            D0(this.w, 0, length2);
        } else {
            char[] cArr = this.w;
            do {
                int iMin2 = Math.min(i10, length2);
                if (this.f18077t + iMin2 > i12) {
                    u0();
                }
                D0(cArr, i11, iMin2);
                i11 += iMin2;
                length2 -= iMin2;
            } while (length2 > 0);
        }
        if (this.f18077t >= i12) {
            u0();
        }
        byte[] bArr5 = this.f18076s;
        int i18 = this.f18077t;
        this.f18077t = i18 + 1;
        bArr5[i18] = b3;
    }

    @Override // j5.e
    public final void b0() throws IOException {
        x0("write a null");
        A0();
    }

    @Override // j5.e
    public final void c0(double d3) throws IOException {
        if (!this.f16118i) {
            String str = h.f17462a;
            if (!(Double.isNaN(d3) || Double.isInfinite(d3)) || !j5.d.QUOTE_NON_NUMERIC_NUMBERS.a(this.f16117h)) {
                x0("write a number");
                l0(String.valueOf(d3));
                return;
            }
        }
        p0(String.valueOf(d3));
    }

    @Override // j5.e, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f18076s != null && r0(j5.d.AUTO_CLOSE_JSON_CONTENT)) {
            while (true) {
                c cVar = this.f16119j;
                if (!cVar.b()) {
                    if (!cVar.c()) {
                        break;
                    } else {
                        Z();
                    }
                } else {
                    Y();
                }
            }
        }
        u0();
        this.f18077t = 0;
        m5.c cVar2 = this.f18057k;
        OutputStream outputStream = this.f18074q;
        if (outputStream != null) {
            if (cVar2.f17448c || r0(j5.d.AUTO_CLOSE_TARGET)) {
                outputStream.close();
            } else if (r0(j5.d.FLUSH_PASSED_TO_STREAM)) {
                outputStream.flush();
            }
        }
        byte[] bArr = this.f18076s;
        if (bArr != null && this.f18081y) {
            this.f18076s = null;
            byte[] bArr2 = cVar2.f17451f;
            if (bArr != bArr2 && bArr.length < bArr2.length) {
                throw new IllegalArgumentException("Trying to release buffer smaller than original");
            }
            cVar2.f17451f = null;
            cVar2.f17449d.f19693a.set(1, bArr);
        }
        char[] cArr = this.w;
        if (cArr != null) {
            this.w = null;
            char[] cArr2 = cVar2.f17453h;
            if (cArr != cArr2 && cArr.length < cArr2.length) {
                throw new IllegalArgumentException("Trying to release buffer smaller than original");
            }
            cVar2.f17453h = null;
            cVar2.f17449d.f19694b.set(1, cArr);
        }
    }

    @Override // j5.e
    public final void d0(float f10) throws IOException {
        if (!this.f16118i) {
            String str = h.f17462a;
            if (!(Float.isNaN(f10) || Float.isInfinite(f10)) || !j5.d.QUOTE_NON_NUMERIC_NUMBERS.a(this.f16117h)) {
                x0("write a number");
                l0(String.valueOf(f10));
                return;
            }
        }
        p0(String.valueOf(f10));
    }

    @Override // j5.e
    public final void e0(int i6) throws IOException {
        x0("write a number");
        int i10 = this.f18077t + 11;
        int i11 = this.f18078u;
        if (i10 >= i11) {
            u0();
        }
        if (!this.f16118i) {
            this.f18077t = h.g(this.f18076s, i6, this.f18077t);
            return;
        }
        if (this.f18077t + 13 >= i11) {
            u0();
        }
        byte[] bArr = this.f18076s;
        int i12 = this.f18077t;
        int i13 = i12 + 1;
        this.f18077t = i13;
        byte b3 = this.f18075r;
        bArr[i12] = b3;
        int iG = h.g(bArr, i6, i13);
        byte[] bArr2 = this.f18076s;
        this.f18077t = iG + 1;
        bArr2[iG] = b3;
    }

    @Override // j5.e
    public final void f0(long j10) throws IOException {
        x0("write a number");
        boolean z2 = this.f16118i;
        int i6 = this.f18078u;
        if (!z2) {
            if (this.f18077t + 21 >= i6) {
                u0();
            }
            this.f18077t = h.i(this.f18077t, j10, this.f18076s);
            return;
        }
        if (this.f18077t + 23 >= i6) {
            u0();
        }
        byte[] bArr = this.f18076s;
        int i10 = this.f18077t;
        int i11 = i10 + 1;
        this.f18077t = i11;
        byte b3 = this.f18075r;
        bArr[i10] = b3;
        int i12 = h.i(i11, j10, bArr);
        byte[] bArr2 = this.f18076s;
        this.f18077t = i12 + 1;
        bArr2[i12] = b3;
    }

    @Override // j5.e, java.io.Flushable
    public final void flush() throws IOException {
        u0();
        OutputStream outputStream = this.f18074q;
        if (outputStream == null || !r0(j5.d.FLUSH_PASSED_TO_STREAM)) {
            return;
        }
        outputStream.flush();
    }

    @Override // j5.e
    public final void g0(String str) throws IOException {
        x0("write a number");
        if (this.f16118i) {
            B0(str);
        } else {
            l0(str);
        }
    }

    @Override // j5.e
    public final void h0(BigDecimal bigDecimal) throws IOException {
        x0("write a number");
        if (bigDecimal == null) {
            A0();
        } else if (this.f16118i) {
            B0(q0(bigDecimal));
        } else {
            l0(q0(bigDecimal));
        }
    }

    @Override // j5.e
    public final void i0(BigInteger bigInteger) throws IOException {
        x0("write a number");
        if (bigInteger == null) {
            A0();
        } else if (this.f16118i) {
            B0(bigInteger.toString());
        } else {
            l0(bigInteger.toString());
        }
    }

    @Override // j5.e
    public final void j0(char c3) throws IOException {
        if (this.f18077t + 3 >= this.f18078u) {
            u0();
        }
        byte[] bArr = this.f18076s;
        if (c3 <= 127) {
            int i6 = this.f18077t;
            this.f18077t = i6 + 1;
            bArr[i6] = (byte) c3;
        } else {
            if (c3 >= 2048) {
                w0(c3, 0, 0, null);
                return;
            }
            int i10 = this.f18077t;
            int i11 = i10 + 1;
            bArr[i10] = (byte) ((c3 >> 6) | 192);
            this.f18077t = i11 + 1;
            bArr[i11] = (byte) ((c3 & '?') | 128);
        }
    }

    @Override // j5.e
    public final void k0(n nVar) throws IOException {
        byte[] bArr = this.f18076s;
        int i6 = this.f18077t;
        i iVar = (i) nVar;
        byte[] bArrA = iVar.f17466e;
        if (bArrA == null) {
            i.f17465h.getClass();
            bArrA = m5.e.a(" ");
            iVar.f17466e = bArrA;
        }
        int length = bArrA.length;
        if (i6 + length > bArr.length) {
            length = -1;
        } else {
            System.arraycopy(bArrA, 0, bArr, i6, length);
        }
        if (length >= 0) {
            this.f18077t += length;
            return;
        }
        byte[] bArrA2 = iVar.f17466e;
        if (bArrA2 == null) {
            i.f17465h.getClass();
            bArrA2 = m5.e.a(" ");
            iVar.f17466e = bArrA2;
        }
        y0(bArrA2);
    }

    @Override // j5.e
    public final void l0(String str) throws IOException {
        char c3;
        int i6;
        char c7;
        int length = str.length();
        char[] cArr = this.w;
        if (length <= cArr.length) {
            str.getChars(0, length, cArr, 0);
            m0(cArr, length);
            return;
        }
        int length2 = cArr.length;
        if (length <= length2) {
            str.getChars(0, length + 0, cArr, 0);
            m0(cArr, length);
            return;
        }
        int i10 = this.f18078u;
        int iMin = Math.min(length2, (i10 >> 2) + (i10 >> 4));
        int i11 = iMin * 3;
        int i12 = 0;
        while (length > 0) {
            int iMin2 = Math.min(iMin, length);
            str.getChars(i12, i12 + iMin2, cArr, 0);
            if (this.f18077t + i11 > i10) {
                u0();
            }
            if (iMin2 > 1 && (c7 = cArr[(i6 = iMin2 - 1)]) >= 55296 && c7 <= 56319) {
                iMin2 = i6;
            }
            int iW0 = 0;
            while (iW0 < iMin2) {
                while (true) {
                    c3 = cArr[iW0];
                    if (c3 > 127) {
                        break;
                    }
                    byte[] bArr = this.f18076s;
                    int i13 = this.f18077t;
                    this.f18077t = i13 + 1;
                    bArr[i13] = (byte) c3;
                    iW0++;
                    if (iW0 >= iMin2) {
                        break;
                    }
                }
                iW0++;
                if (c3 < 2048) {
                    byte[] bArr2 = this.f18076s;
                    int i14 = this.f18077t;
                    int i15 = i14 + 1;
                    bArr2[i14] = (byte) ((c3 >> 6) | 192);
                    this.f18077t = i15 + 1;
                    bArr2[i15] = (byte) ((c3 & '?') | 128);
                } else {
                    iW0 = w0(c3, iW0, iMin2, cArr);
                }
            }
            i12 += iMin2;
            length -= iMin2;
        }
    }

    @Override // j5.e
    public final void m0(char[] cArr, int i6) throws IOException {
        int i10 = i6 + i6 + i6;
        int i11 = this.f18077t + i10;
        int iW0 = 0;
        int i12 = this.f18078u;
        if (i11 > i12) {
            if (i12 < i10) {
                byte[] bArr = this.f18076s;
                int i13 = i6 + 0;
                while (iW0 < i13) {
                    do {
                        char c3 = cArr[iW0];
                        if (c3 >= 128) {
                            if (this.f18077t + 3 >= i12) {
                                u0();
                            }
                            int i14 = iW0 + 1;
                            char c7 = cArr[iW0];
                            if (c7 < 2048) {
                                int i15 = this.f18077t;
                                int i16 = i15 + 1;
                                bArr[i15] = (byte) ((c7 >> 6) | 192);
                                this.f18077t = i16 + 1;
                                bArr[i16] = (byte) ((c7 & '?') | 128);
                                iW0 = i14;
                            } else {
                                iW0 = w0(c7, i14, i13, cArr);
                            }
                        } else {
                            if (this.f18077t >= i12) {
                                u0();
                            }
                            int i17 = this.f18077t;
                            this.f18077t = i17 + 1;
                            bArr[i17] = (byte) c3;
                            iW0++;
                        }
                    } while (iW0 < i13);
                    return;
                }
                return;
            }
            u0();
        }
        int i18 = i6 + 0;
        while (iW0 < i18) {
            do {
                char c10 = cArr[iW0];
                if (c10 > 127) {
                    iW0++;
                    if (c10 < 2048) {
                        byte[] bArr2 = this.f18076s;
                        int i19 = this.f18077t;
                        int i20 = i19 + 1;
                        bArr2[i19] = (byte) ((c10 >> 6) | 192);
                        this.f18077t = i20 + 1;
                        bArr2[i20] = (byte) ((c10 & '?') | 128);
                    } else {
                        iW0 = w0(c10, iW0, i18, cArr);
                    }
                } else {
                    byte[] bArr3 = this.f18076s;
                    int i21 = this.f18077t;
                    this.f18077t = i21 + 1;
                    bArr3[i21] = (byte) c10;
                    iW0++;
                }
            } while (iW0 < i18);
            return;
        }
    }

    @Override // j5.e
    public final void n0() throws IOException {
        x0("start an array");
        c cVar = this.f16119j;
        c cVar2 = cVar.f18070e;
        if (cVar2 == null) {
            h0 h0Var = cVar.f18069d;
            cVar2 = new c(1, cVar, h0Var != null ? new h0(h0Var.f24860a) : null);
            cVar.f18070e = cVar2;
        } else {
            cVar2.f14837a = 1;
            cVar2.f14838b = -1;
            cVar2.f18071f = null;
            cVar2.f18072g = false;
            h0 h0Var2 = cVar2.f18069d;
            if (h0Var2 != null) {
                h0Var2.A();
            }
        }
        this.f16119j = cVar2;
        if (this.f14813e != null) {
            j0('[');
            return;
        }
        if (this.f18077t >= this.f18078u) {
            u0();
        }
        byte[] bArr = this.f18076s;
        int i6 = this.f18077t;
        this.f18077t = i6 + 1;
        bArr[i6] = 91;
    }

    @Override // j5.e
    public final void o0() throws IOException {
        x0("start an object");
        c cVar = this.f16119j;
        c cVar2 = cVar.f18070e;
        if (cVar2 == null) {
            h0 h0Var = cVar.f18069d;
            cVar2 = new c(2, cVar, h0Var != null ? new h0(h0Var.f24860a) : null);
            cVar.f18070e = cVar2;
        } else {
            cVar2.f14837a = 2;
            cVar2.f14838b = -1;
            cVar2.f18071f = null;
            cVar2.f18072g = false;
            h0 h0Var2 = cVar2.f18069d;
            if (h0Var2 != null) {
                h0Var2.A();
            }
        }
        this.f16119j = cVar2;
        m mVar = this.f14813e;
        if (mVar != null) {
            p5.e eVar = (p5.e) mVar;
            j0('{');
            eVar.f19707e.getClass();
            eVar.f19710j++;
            return;
        }
        if (this.f18077t >= this.f18078u) {
            u0();
        }
        byte[] bArr = this.f18076s;
        int i6 = this.f18077t;
        this.f18077t = i6 + 1;
        bArr[i6] = 123;
    }

    @Override // j5.e
    public final void p0(String str) throws IOException {
        x0("write a string");
        if (str == null) {
            A0();
            return;
        }
        int length = str.length();
        if (length > this.f18079v) {
            E0(str, true);
            return;
        }
        int i6 = this.f18077t + length;
        int i10 = this.f18078u;
        if (i6 >= i10) {
            u0();
        }
        byte[] bArr = this.f18076s;
        int i11 = this.f18077t;
        this.f18077t = i11 + 1;
        byte b3 = this.f18075r;
        bArr[i11] = b3;
        C0(0, length, str);
        if (this.f18077t >= i10) {
            u0();
        }
        byte[] bArr2 = this.f18076s;
        int i12 = this.f18077t;
        this.f18077t = i12 + 1;
        bArr2[i12] = b3;
    }

    public final void u0() throws IOException {
        int i6 = this.f18077t;
        if (i6 > 0) {
            this.f18077t = 0;
            this.f18074q.write(this.f18076s, 0, i6);
        }
    }

    public final int v0(int i6, int i10) {
        byte[] bArr = this.f18076s;
        if (i6 < 55296 || i6 > 57343) {
            int i11 = i10 + 1;
            bArr[i10] = (byte) ((i6 >> 12) | 224);
            int i12 = i11 + 1;
            bArr[i11] = (byte) (((i6 >> 6) & 63) | 128);
            int i13 = i12 + 1;
            bArr[i12] = (byte) ((i6 & 63) | 128);
            return i13;
        }
        int i14 = i10 + 1;
        bArr[i10] = 92;
        int i15 = i14 + 1;
        bArr[i14] = 117;
        int i16 = i15 + 1;
        byte[] bArr2 = f18073z;
        bArr[i15] = bArr2[(i6 >> 12) & 15];
        int i17 = i16 + 1;
        bArr[i16] = bArr2[(i6 >> 8) & 15];
        int i18 = i17 + 1;
        bArr[i17] = bArr2[(i6 >> 4) & 15];
        int i19 = i18 + 1;
        bArr[i18] = bArr2[i6 & 15];
        return i19;
    }

    public final int w0(int i6, int i10, int i11, char[] cArr) throws IOException {
        if (i6 < 55296 || i6 > 57343) {
            byte[] bArr = this.f18076s;
            int i12 = this.f18077t;
            int i13 = i12 + 1;
            bArr[i12] = (byte) ((i6 >> 12) | 224);
            int i14 = i13 + 1;
            bArr[i13] = (byte) (((i6 >> 6) & 63) | 128);
            this.f18077t = i14 + 1;
            bArr[i14] = (byte) ((i6 & 63) | 128);
            return i10;
        }
        if (i10 >= i11 || cArr == null) {
            j5.e.N(String.format("Split surrogate on writeRaw() input (last character): first character 0x%4x", Integer.valueOf(i6)));
            throw null;
        }
        char c3 = cArr[i10];
        if (c3 < 56320 || c3 > 57343) {
            j5.e.N("Incomplete surrogate pair: first char 0x" + Integer.toHexString(i6) + ", second 0x" + Integer.toHexString(c3));
            throw null;
        }
        int i15 = (c3 - 56320) + ((i6 - 55296) << 10) + AppTransitionParams.TransitionParams.FLAG_WIDGET;
        if (this.f18077t + 4 > this.f18078u) {
            u0();
        }
        byte[] bArr2 = this.f18076s;
        int i16 = this.f18077t;
        int i17 = i16 + 1;
        bArr2[i16] = (byte) ((i15 >> 18) | 240);
        int i18 = i17 + 1;
        bArr2[i17] = (byte) (((i15 >> 12) & 63) | 128);
        int i19 = i18 + 1;
        bArr2[i18] = (byte) (((i15 >> 6) & 63) | 128);
        this.f18077t = i19 + 1;
        bArr2[i19] = (byte) ((i15 & 63) | 128);
        return i10 + 1;
    }

    public final void x0(String str) throws IOException {
        byte b3;
        int iG = this.f16119j.g();
        if (this.f14813e != null) {
            t0(iG, str);
            return;
        }
        if (iG == 1) {
            b3 = 44;
        } else {
            if (iG != 2) {
                if (iG != 3) {
                    if (iG != 5) {
                        return;
                    }
                    s0(str);
                    throw null;
                }
                n nVar = this.f18060n;
                if (nVar != null) {
                    i iVar = (i) nVar;
                    byte[] bArrA = iVar.f17466e;
                    if (bArrA == null) {
                        i.f17465h.getClass();
                        bArrA = m5.e.a(" ");
                        iVar.f17466e = bArrA;
                    }
                    if (bArrA.length > 0) {
                        y0(bArrA);
                        return;
                    }
                    return;
                }
                return;
            }
            b3 = 58;
        }
        if (this.f18077t >= this.f18078u) {
            u0();
        }
        byte[] bArr = this.f18076s;
        int i6 = this.f18077t;
        this.f18077t = i6 + 1;
        bArr[i6] = b3;
    }

    public final void y0(byte[] bArr) throws IOException {
        int length = bArr.length;
        if (this.f18077t + length > this.f18078u) {
            u0();
            if (length > 512) {
                this.f18074q.write(bArr, 0, length);
                return;
            }
        }
        System.arraycopy(bArr, 0, this.f18076s, this.f18077t, length);
        this.f18077t += length;
    }

    public final int z0(int i6, int i10) {
        int i11;
        byte[] bArr = this.f18076s;
        int i12 = i10 + 1;
        bArr[i10] = 92;
        int i13 = i12 + 1;
        bArr[i12] = 117;
        byte[] bArr2 = f18073z;
        if (i6 > 255) {
            int i14 = 255 & (i6 >> 8);
            int i15 = i13 + 1;
            bArr[i13] = bArr2[i14 >> 4];
            i11 = i15 + 1;
            bArr[i15] = bArr2[i14 & 15];
            i6 &= ScoverState.TYPE_NFC_SMART_COVER;
        } else {
            int i16 = i13 + 1;
            bArr[i13] = 48;
            i11 = i16 + 1;
            bArr[i16] = 48;
        }
        int i17 = i11 + 1;
        bArr[i11] = bArr2[i6 >> 4];
        int i18 = i17 + 1;
        bArr[i17] = bArr2[i6 & 15];
        return i18;
    }
}
