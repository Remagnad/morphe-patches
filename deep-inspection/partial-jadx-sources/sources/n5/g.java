package n5;

import com.samsung.android.sdk.cover.ScoverState;
import j5.m;
import j5.n;
import java.io.IOException;
import java.io.Writer;
import java.math.BigDecimal;
import java.math.BigInteger;
import m5.h;
import m5.i;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class g extends a {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final char[] f18083x = (char[]) m5.b.f17437a.clone();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Writer f18084q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final char f18085r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public char[] f18086s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f18087t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f18088u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f18089v;
    public char[] w;

    public g(m5.c cVar, int i6, Writer writer, char c3) {
        super(cVar, i6);
        this.f18084q = writer;
        m5.c.a(cVar.f17453h);
        char[] cArrA = cVar.f17449d.a(1, 0);
        cVar.f17453h = cArrA;
        this.f18086s = cArrA;
        this.f18089v = cArrA.length;
        this.f18085r = c3;
        if (c3 != '\"') {
            this.f18058l = m5.b.a(c3);
        }
    }

    public final void A0(String str) throws IOException {
        int i6 = this.f18088u;
        int i10 = this.f18089v;
        if (i6 >= i10) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i11 = this.f18088u;
        this.f18088u = i11 + 1;
        char c3 = this.f18085r;
        cArr[i11] = c3;
        l0(str);
        if (this.f18088u >= i10) {
            v0();
        }
        char[] cArr2 = this.f18086s;
        int i12 = this.f18088u;
        this.f18088u = i12 + 1;
        cArr2[i12] = c3;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x00e7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:64:0x00e4  */
    public final void B0(String str) throws IOException {
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        char[] cArr;
        char c3;
        char[] cArr2;
        char c7;
        int i14;
        int length = str.length();
        Writer writer = this.f18084q;
        int i15 = this.f18089v;
        if (length <= i15) {
            if (this.f18088u + length > i15) {
                v0();
            }
            str.getChars(0, length, this.f18086s, this.f18088u);
            int i16 = this.f18059m;
            if (i16 == 0) {
                int i17 = this.f18088u + length;
                int[] iArr = this.f18058l;
                int length2 = iArr.length;
                while (this.f18088u < i17) {
                    do {
                        char[] cArr3 = this.f18086s;
                        int i18 = this.f18088u;
                        char c10 = cArr3[i18];
                        if (c10 >= length2 || iArr[c10] == 0) {
                            i6 = i18 + 1;
                            this.f18088u = i6;
                        } else {
                            int i19 = this.f18087t;
                            int i20 = i18 - i19;
                            if (i20 > 0) {
                                writer.write(cArr3, i19, i20);
                            }
                            char[] cArr4 = this.f18086s;
                            int i21 = this.f18088u;
                            this.f18088u = i21 + 1;
                            char c11 = cArr4[i21];
                            x0(c11, iArr[c11]);
                        }
                    } while (i6 < i17);
                    return;
                }
                return;
            }
            int i22 = this.f18088u + length;
            int[] iArr2 = this.f18058l;
            int iMin = Math.min(iArr2.length, i16 + 1);
            while (this.f18088u < i22) {
                do {
                    char[] cArr5 = this.f18086s;
                    int i23 = this.f18088u;
                    char c12 = cArr5[i23];
                    if (c12 < iMin) {
                        i10 = iArr2[c12];
                        if (i10 != 0) {
                            i11 = this.f18087t;
                            i12 = i23 - i11;
                            if (i12 > 0) {
                                writer.write(cArr5, i11, i12);
                            }
                            this.f18088u++;
                            x0(c12, i10);
                        }
                        i13 = i23 + 1;
                        this.f18088u = i13;
                    } else {
                        if (c12 > i16) {
                            i10 = -1;
                            i11 = this.f18087t;
                            i12 = i23 - i11;
                            if (i12 > 0) {
                                writer.write(cArr5, i11, i12);
                            }
                            this.f18088u++;
                            x0(c12, i10);
                        }
                        i13 = i23 + 1;
                        this.f18088u = i13;
                    }
                } while (i13 < i22);
                return;
            }
            return;
        }
        v0();
        int length3 = str.length();
        int i24 = 0;
        while (true) {
            int i25 = i24 + i15 > length3 ? length3 - i24 : i15;
            int i26 = i24 + i25;
            str.getChars(i24, i26, this.f18086s, 0);
            int i27 = this.f18059m;
            if (i27 != 0) {
                int[] iArr3 = this.f18058l;
                int iMin2 = Math.min(iArr3.length, i27 + 1);
                int i28 = 0;
                int iW0 = 0;
                int i29 = 0;
                while (i28 < i25) {
                    while (true) {
                        cArr2 = this.f18086s;
                        c7 = cArr2[i28];
                        if (c7 >= iMin2) {
                            if (c7 > i27) {
                                i14 = -1;
                                break;
                            }
                        } else {
                            i29 = iArr3[c7];
                            if (i29 != 0) {
                            }
                            i14 = i29;
                            break;
                        }
                        i28++;
                        if (i28 >= i25) {
                            i14 = i29;
                            break;
                        }
                    }
                    int i30 = i28 - iW0;
                    if (i30 > 0) {
                        writer.write(cArr2, iW0, i30);
                        if (i28 >= i25) {
                            break;
                        }
                    }
                    int i31 = i28 + 1;
                    iW0 = w0(this.f18086s, i31, i25, c7, i14);
                    iArr3 = iArr3;
                    i29 = i14;
                    i28 = i31;
                    iMin2 = iMin2;
                }
            } else {
                int[] iArr4 = this.f18058l;
                int length4 = iArr4.length;
                int i32 = 0;
                int iW1 = 0;
                while (i32 < i25) {
                    do {
                        cArr = this.f18086s;
                        c3 = cArr[i32];
                        if (c3 < length4 && iArr4[c3] != 0) {
                            break;
                        } else {
                            i32++;
                        }
                    } while (i32 < i25);
                    int i33 = i32 - iW1;
                    if (i33 > 0) {
                        writer.write(cArr, iW1, i33);
                        if (i32 >= i25) {
                            break;
                        }
                    }
                    int i34 = i32 + 1;
                    iW1 = w0(this.f18086s, i34, i25, c3, iArr4[c3]);
                    i32 = i34;
                }
            }
            if (i26 >= length3) {
                return;
            } else {
                i24 = i26;
            }
        }
    }

    @Override // j5.e
    public final void U(boolean z2) throws IOException {
        int i6;
        y0("write a boolean value");
        if (this.f18088u + 5 >= this.f18089v) {
            v0();
        }
        int i10 = this.f18088u;
        char[] cArr = this.f18086s;
        if (z2) {
            cArr[i10] = 't';
            int i11 = i10 + 1;
            cArr[i11] = 'r';
            int i12 = i11 + 1;
            cArr[i12] = 'u';
            i6 = i12 + 1;
            cArr[i6] = 'e';
        } else {
            cArr[i10] = 'f';
            int i13 = i10 + 1;
            cArr[i13] = 'a';
            int i14 = i13 + 1;
            cArr[i14] = 'l';
            int i15 = i14 + 1;
            cArr[i15] = 's';
            i6 = i15 + 1;
            cArr[i6] = 'e';
        }
        this.f18088u = i6 + 1;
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
            if (this.f18088u >= this.f18089v) {
                v0();
            }
            char[] cArr = this.f18086s;
            int i6 = this.f18088u;
            this.f18088u = i6 + 1;
            cArr[i6] = ']';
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
            if (this.f18088u >= this.f18089v) {
                v0();
            }
            char[] cArr = this.f18086s;
            int i6 = this.f18088u;
            this.f18088u = i6 + 1;
            cArr[i6] = '}';
        }
        this.f16119j = this.f16119j.f18068c;
    }

    @Override // j5.e
    public final void a0(String str) throws IOException {
        int iF = this.f16119j.f(str);
        if (iF == 4) {
            j5.e.N("Can not write a field name, expecting a value");
            throw null;
        }
        boolean z2 = iF == 1;
        m mVar = this.f14813e;
        boolean z3 = this.f18061o;
        char c3 = this.f18085r;
        int i6 = this.f18089v;
        if (mVar == null) {
            if (this.f18088u + 1 >= i6) {
                v0();
            }
            if (z2) {
                char[] cArr = this.f18086s;
                int i10 = this.f18088u;
                this.f18088u = i10 + 1;
                cArr[i10] = ',';
            }
            if (z3) {
                B0(str);
                return;
            }
            char[] cArr2 = this.f18086s;
            int i11 = this.f18088u;
            this.f18088u = i11 + 1;
            cArr2[i11] = c3;
            B0(str);
            if (this.f18088u >= i6) {
                v0();
            }
            char[] cArr3 = this.f18086s;
            int i12 = this.f18088u;
            this.f18088u = i12 + 1;
            cArr3[i12] = c3;
            return;
        }
        if (z2) {
            p5.e eVar = (p5.e) mVar;
            eVar.f19711k.getClass();
            j0(',');
            eVar.f19707e.a(this, eVar.f19710j);
        } else {
            p5.e eVar2 = (p5.e) mVar;
            eVar2.f19707e.a(this, eVar2.f19710j);
        }
        if (z3) {
            B0(str);
            return;
        }
        if (this.f18088u >= i6) {
            v0();
        }
        char[] cArr4 = this.f18086s;
        int i13 = this.f18088u;
        this.f18088u = i13 + 1;
        cArr4[i13] = c3;
        B0(str);
        if (this.f18088u >= i6) {
            v0();
        }
        char[] cArr5 = this.f18086s;
        int i14 = this.f18088u;
        this.f18088u = i14 + 1;
        cArr5[i14] = c3;
    }

    @Override // j5.e
    public final void b0() throws IOException {
        y0("write a null");
        z0();
    }

    @Override // j5.e
    public final void c0(double d3) throws IOException {
        if (!this.f16118i) {
            String str = h.f17462a;
            if (!(Double.isNaN(d3) || Double.isInfinite(d3)) || !r0(j5.d.QUOTE_NON_NUMERIC_NUMBERS)) {
                y0("write a number");
                l0(String.valueOf(d3));
                return;
            }
        }
        p0(String.valueOf(d3));
    }

    @Override // j5.e, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.f18086s != null && r0(j5.d.AUTO_CLOSE_JSON_CONTENT)) {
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
        v0();
        this.f18087t = 0;
        this.f18088u = 0;
        m5.c cVar2 = this.f18057k;
        Writer writer = this.f18084q;
        if (writer != null) {
            if (cVar2.f17448c || r0(j5.d.AUTO_CLOSE_TARGET)) {
                writer.close();
            } else if (r0(j5.d.FLUSH_PASSED_TO_STREAM)) {
                writer.flush();
            }
        }
        char[] cArr = this.f18086s;
        if (cArr != null) {
            this.f18086s = null;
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
            if (!(Float.isNaN(f10) || Float.isInfinite(f10)) || !r0(j5.d.QUOTE_NON_NUMERIC_NUMBERS)) {
                y0("write a number");
                l0(String.valueOf(f10));
                return;
            }
        }
        p0(String.valueOf(f10));
    }

    @Override // j5.e
    public final void e0(int i6) throws IOException {
        y0("write a number");
        boolean z2 = this.f16118i;
        int i10 = this.f18089v;
        if (!z2) {
            if (this.f18088u + 11 >= i10) {
                v0();
            }
            this.f18088u = h.h(this.f18086s, i6, this.f18088u);
            return;
        }
        if (this.f18088u + 13 >= i10) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i11 = this.f18088u;
        int i12 = i11 + 1;
        this.f18088u = i12;
        char c3 = this.f18085r;
        cArr[i11] = c3;
        int iH = h.h(cArr, i6, i12);
        char[] cArr2 = this.f18086s;
        this.f18088u = iH + 1;
        cArr2[iH] = c3;
    }

    @Override // j5.e
    public final void f0(long j10) throws IOException {
        y0("write a number");
        boolean z2 = this.f16118i;
        int i6 = this.f18089v;
        if (!z2) {
            if (this.f18088u + 21 >= i6) {
                v0();
            }
            this.f18088u = h.j(j10, this.f18086s, this.f18088u);
            return;
        }
        if (this.f18088u + 23 >= i6) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i10 = this.f18088u;
        int i11 = i10 + 1;
        this.f18088u = i11;
        char c3 = this.f18085r;
        cArr[i10] = c3;
        int iJ = h.j(j10, cArr, i11);
        char[] cArr2 = this.f18086s;
        this.f18088u = iJ + 1;
        cArr2[iJ] = c3;
    }

    @Override // j5.e, java.io.Flushable
    public final void flush() throws IOException {
        v0();
        Writer writer = this.f18084q;
        if (writer == null || !r0(j5.d.FLUSH_PASSED_TO_STREAM)) {
            return;
        }
        writer.flush();
    }

    @Override // j5.e
    public final void g0(String str) throws IOException {
        y0("write a number");
        if (this.f16118i) {
            A0(str);
        } else {
            l0(str);
        }
    }

    @Override // j5.e
    public final void h0(BigDecimal bigDecimal) throws IOException {
        y0("write a number");
        if (bigDecimal == null) {
            z0();
        } else if (this.f16118i) {
            A0(q0(bigDecimal));
        } else {
            l0(q0(bigDecimal));
        }
    }

    @Override // j5.e
    public final void i0(BigInteger bigInteger) throws IOException {
        y0("write a number");
        if (bigInteger == null) {
            z0();
        } else if (this.f16118i) {
            A0(bigInteger.toString());
        } else {
            l0(bigInteger.toString());
        }
    }

    @Override // j5.e
    public final void j0(char c3) throws IOException {
        if (this.f18088u >= this.f18089v) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i6 = this.f18088u;
        this.f18088u = i6 + 1;
        cArr[i6] = c3;
    }

    @Override // j5.e
    public final void k0(n nVar) throws IOException {
        int i6;
        char[] cArr = this.f18086s;
        int i10 = this.f18088u;
        ((i) nVar).getClass();
        if (i10 + 1 > cArr.length) {
            i6 = -1;
        } else {
            " ".getChars(0, 1, cArr, i10);
            i6 = 1;
        }
        if (i6 < 0) {
            l0(" ");
        } else {
            this.f18088u += i6;
        }
    }

    @Override // j5.e
    public final void l0(String str) throws IOException {
        int length = str.length();
        int i6 = this.f18088u;
        int i10 = this.f18089v;
        int i11 = i10 - i6;
        if (i11 == 0) {
            v0();
            i11 = i10 - this.f18088u;
        }
        if (i11 >= length) {
            str.getChars(0, length, this.f18086s, this.f18088u);
            this.f18088u += length;
            return;
        }
        int i12 = this.f18088u;
        int i13 = i10 - i12;
        str.getChars(0, i13, this.f18086s, i12);
        this.f18088u += i13;
        v0();
        int length2 = str.length() - i13;
        while (length2 > i10) {
            int i14 = i13 + i10;
            str.getChars(i13, i14, this.f18086s, 0);
            this.f18087t = 0;
            this.f18088u = i10;
            v0();
            length2 -= i10;
            i13 = i14;
        }
        str.getChars(i13, i13 + length2, this.f18086s, 0);
        this.f18087t = 0;
        this.f18088u = length2;
    }

    @Override // j5.e
    public final void m0(char[] cArr, int i6) throws IOException {
        if (i6 >= 32) {
            v0();
            this.f18084q.write(cArr, 0, i6);
        } else {
            if (i6 > this.f18089v - this.f18088u) {
                v0();
            }
            System.arraycopy(cArr, 0, this.f18086s, this.f18088u, i6);
            this.f18088u += i6;
        }
    }

    @Override // j5.e
    public final void n0() throws IOException {
        y0("start an array");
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
        if (this.f18088u >= this.f18089v) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i6 = this.f18088u;
        this.f18088u = i6 + 1;
        cArr[i6] = '[';
    }

    @Override // j5.e
    public final void o0() throws IOException {
        y0("start an object");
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
        if (this.f18088u >= this.f18089v) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i6 = this.f18088u;
        this.f18088u = i6 + 1;
        cArr[i6] = '{';
    }

    @Override // j5.e
    public final void p0(String str) throws IOException {
        y0("write a string");
        if (str == null) {
            z0();
            return;
        }
        int i6 = this.f18088u;
        int i10 = this.f18089v;
        if (i6 >= i10) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i11 = this.f18088u;
        this.f18088u = i11 + 1;
        char c3 = this.f18085r;
        cArr[i11] = c3;
        B0(str);
        if (this.f18088u >= i10) {
            v0();
        }
        char[] cArr2 = this.f18086s;
        int i12 = this.f18088u;
        this.f18088u = i12 + 1;
        cArr2[i12] = c3;
    }

    public final char[] u0() {
        char[] cArr = {'\\', 0, '\\', 'u', '0', '0', 0, 0, '\\', 'u', 0, 0, 0, 0};
        this.w = cArr;
        return cArr;
    }

    public final void v0() throws IOException {
        int i6 = this.f18088u;
        int i10 = this.f18087t;
        int i11 = i6 - i10;
        if (i11 > 0) {
            this.f18087t = 0;
            this.f18088u = 0;
            this.f18084q.write(this.f18086s, i10, i11);
        }
    }

    public final int w0(char[] cArr, int i6, int i10, char c3, int i11) throws IOException {
        int i12;
        Writer writer = this.f18084q;
        if (i11 >= 0) {
            if (i6 > 1 && i6 < i10) {
                int i13 = i6 - 2;
                cArr[i13] = '\\';
                cArr[i13 + 1] = (char) i11;
                return i13;
            }
            char[] cArrU0 = this.w;
            if (cArrU0 == null) {
                cArrU0 = u0();
            }
            cArrU0[1] = (char) i11;
            writer.write(cArrU0, 0, 2);
            return i6;
        }
        if (i11 == -2) {
            throw null;
        }
        char[] cArr2 = f18083x;
        if (i6 <= 5 || i6 >= i10) {
            char[] cArrU1 = this.w;
            if (cArrU1 == null) {
                cArrU1 = u0();
            }
            this.f18087t = this.f18088u;
            if (c3 <= 255) {
                cArrU1[6] = cArr2[c3 >> 4];
                cArrU1[7] = cArr2[c3 & 15];
                writer.write(cArrU1, 2, 6);
                return i6;
            }
            int i14 = (c3 >> '\b') & ScoverState.TYPE_NFC_SMART_COVER;
            int i15 = c3 & 255;
            cArrU1[10] = cArr2[i14 >> 4];
            cArrU1[11] = cArr2[i14 & 15];
            cArrU1[12] = cArr2[i15 >> 4];
            cArrU1[13] = cArr2[i15 & 15];
            writer.write(cArrU1, 8, 6);
            return i6;
        }
        int i16 = i6 - 6;
        int i17 = i16 + 1;
        cArr[i16] = '\\';
        int i18 = i17 + 1;
        cArr[i17] = 'u';
        if (c3 > 255) {
            int i19 = (c3 >> '\b') & ScoverState.TYPE_NFC_SMART_COVER;
            int i20 = i18 + 1;
            cArr[i18] = cArr2[i19 >> 4];
            i12 = i20 + 1;
            cArr[i20] = cArr2[i19 & 15];
            c3 = (char) (c3 & 255);
        } else {
            int i21 = i18 + 1;
            cArr[i18] = '0';
            i12 = i21 + 1;
            cArr[i21] = '0';
        }
        int i22 = i12 + 1;
        cArr[i12] = cArr2[c3 >> 4];
        cArr[i22] = cArr2[c3 & 15];
        return i22 - 5;
    }

    public final void x0(char c3, int i6) throws IOException {
        int i10;
        Writer writer = this.f18084q;
        if (i6 >= 0) {
            int i11 = this.f18088u;
            if (i11 >= 2) {
                int i12 = i11 - 2;
                this.f18087t = i12;
                char[] cArr = this.f18086s;
                cArr[i12] = '\\';
                cArr[i12 + 1] = (char) i6;
                return;
            }
            char[] cArrU0 = this.w;
            if (cArrU0 == null) {
                cArrU0 = u0();
            }
            this.f18087t = this.f18088u;
            cArrU0[1] = (char) i6;
            writer.write(cArrU0, 0, 2);
            return;
        }
        if (i6 == -2) {
            throw null;
        }
        int i13 = this.f18088u;
        char[] cArr2 = f18083x;
        if (i13 < 6) {
            char[] cArrU1 = this.w;
            if (cArrU1 == null) {
                cArrU1 = u0();
            }
            this.f18087t = this.f18088u;
            if (c3 <= 255) {
                cArrU1[6] = cArr2[c3 >> 4];
                cArrU1[7] = cArr2[c3 & 15];
                writer.write(cArrU1, 2, 6);
                return;
            }
            int i14 = (c3 >> '\b') & ScoverState.TYPE_NFC_SMART_COVER;
            int i15 = c3 & 255;
            cArrU1[10] = cArr2[i14 >> 4];
            cArrU1[11] = cArr2[i14 & 15];
            cArrU1[12] = cArr2[i15 >> 4];
            cArrU1[13] = cArr2[i15 & 15];
            writer.write(cArrU1, 8, 6);
            return;
        }
        char[] cArr3 = this.f18086s;
        int i16 = i13 - 6;
        this.f18087t = i16;
        cArr3[i16] = '\\';
        int i17 = i16 + 1;
        cArr3[i17] = 'u';
        if (c3 > 255) {
            int i18 = (c3 >> '\b') & ScoverState.TYPE_NFC_SMART_COVER;
            int i19 = i17 + 1;
            cArr3[i19] = cArr2[i18 >> 4];
            i10 = i19 + 1;
            cArr3[i10] = cArr2[i18 & 15];
            c3 = (char) (c3 & 255);
        } else {
            int i20 = i17 + 1;
            cArr3[i20] = '0';
            i10 = i20 + 1;
            cArr3[i10] = '0';
        }
        int i21 = i10 + 1;
        cArr3[i21] = cArr2[c3 >> 4];
        cArr3[i21 + 1] = cArr2[c3 & 15];
    }

    public final void y0(String str) throws IOException {
        char c3;
        int iG = this.f16119j.g();
        if (this.f14813e != null) {
            t0(iG, str);
            return;
        }
        if (iG == 1) {
            c3 = ',';
        } else {
            if (iG != 2) {
                if (iG != 3) {
                    if (iG != 5) {
                        return;
                    }
                    s0(str);
                    throw null;
                }
                if (this.f18060n != null) {
                    l0(" ");
                    return;
                }
                return;
            }
            c3 = ':';
        }
        if (this.f18088u >= this.f18089v) {
            v0();
        }
        char[] cArr = this.f18086s;
        int i6 = this.f18088u;
        this.f18088u = i6 + 1;
        cArr[i6] = c3;
    }

    public final void z0() throws IOException {
        if (this.f18088u + 4 >= this.f18089v) {
            v0();
        }
        int i6 = this.f18088u;
        char[] cArr = this.f18086s;
        cArr[i6] = 'n';
        int i10 = i6 + 1;
        cArr[i10] = 'u';
        int i11 = i10 + 1;
        cArr[i11] = 'l';
        int i12 = i11 + 1;
        cArr[i12] = 'l';
        this.f18088u = i12 + 1;
    }
}
