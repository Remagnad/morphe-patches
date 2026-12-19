package m5;

import java.io.CharConversionException;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;

/* JADX INFO: loaded from: classes.dex */
public final class j extends Reader {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f17467e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public InputStream f17468h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte[] f17469i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17470j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17471k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f17472l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public char f17473m = 0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f17474n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f17475o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f17476p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public char[] f17477q;

    public j(c cVar, InputStream inputStream, byte[] bArr, int i6, int i10, boolean z2) {
        this.f17467e = cVar;
        this.f17468h = inputStream;
        this.f17469i = bArr;
        this.f17470j = i6;
        this.f17471k = i10;
        this.f17472l = z2;
        this.f17476p = inputStream != null;
    }

    public final void N(int i6) throws CharConversionException {
        throw new CharConversionException(com.honeyspace.ui.common.parser.a.l(android.support.v4.media.e.s("Unexpected EOF in the middle of a 4-byte UTF-32 char: got ", i6, ", needed 4, at char #", this.f17474n, ", byte #"), this.f17475o + i6, ")"));
    }

    @Override // java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        InputStream inputStream = this.f17468h;
        if (inputStream != null) {
            this.f17468h = null;
            byte[] bArr = this.f17469i;
            if (bArr != null) {
                this.f17469i = null;
                this.f17467e.b(bArr);
            }
            inputStream.close();
        }
    }

    @Override // java.io.Reader
    public final int read() {
        if (this.f17477q == null) {
            this.f17477q = new char[1];
        }
        if (read(this.f17477q, 0, 1) < 1) {
            return -1;
        }
        return this.f17477q[0];
    }

    /* JADX WARN: Code duplicated, block: B:54:0x00a4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x00a6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:56:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:83:0x0175 A[EDGE_INSN: B:83:0x0175->B:77:0x0175 BREAK  A[LOOP:0: B:60:0x00b4->B:85:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:? A[LOOP:0: B:60:0x00b4->B:85:?, LOOP_END, SYNTHETIC] */
    @Override // java.io.Reader
    public final int read(char[] cArr, int i6, int i10) throws IOException {
        int i11;
        int i12;
        byte[] bArr;
        int i13;
        byte[] bArr2;
        int i14;
        int i15;
        byte[] bArr3 = this.f17469i;
        if (bArr3 == null) {
            return -1;
        }
        if (i10 < 1) {
            return i10;
        }
        if (i6 >= 0 && (i11 = i6 + i10) <= cArr.length) {
            char c3 = this.f17473m;
            boolean z2 = false;
            if (c3 != 0) {
                i12 = i6 + 1;
                cArr[i6] = c3;
                this.f17473m = (char) 0;
            } else {
                int i16 = this.f17471k;
                int i17 = this.f17470j;
                int i18 = i16 - i17;
                if (i18 < 4) {
                    this.f17475o = (i16 - i18) + this.f17475o;
                    c cVar = this.f17467e;
                    boolean z3 = this.f17476p;
                    if (i18 > 0) {
                        if (i17 > 0) {
                            System.arraycopy(bArr3, i17, bArr3, 0, i18);
                            this.f17470j = 0;
                        }
                        this.f17471k = i18;
                    } else {
                        this.f17470j = 0;
                        InputStream inputStream = this.f17468h;
                        int i19 = inputStream == null ? -1 : inputStream.read(bArr3);
                        if (i19 < 1) {
                            this.f17471k = 0;
                            if (i19 >= 0) {
                                throw new IOException("Strange I/O stream, returned 0 bytes on read");
                            }
                            if (z3 && (bArr = this.f17469i) != null) {
                                this.f17469i = null;
                                cVar.b(bArr);
                            }
                        } else {
                            this.f17471k = i19;
                        }
                        if (!z2) {
                            if (i18 == 0) {
                                return -1;
                            }
                            N(this.f17471k - this.f17470j);
                            throw null;
                        }
                    }
                    while (true) {
                        int i20 = this.f17471k;
                        if (i20 >= 4) {
                            z2 = true;
                            break;
                        }
                        InputStream inputStream2 = this.f17468h;
                        if (inputStream2 == null) {
                            i13 = -1;
                        } else {
                            byte[] bArr4 = this.f17469i;
                            i13 = inputStream2.read(bArr4, i20, bArr4.length - i20);
                        }
                        if (i13 < 1) {
                            if (i13 < 0) {
                                if (z3 && (bArr2 = this.f17469i) != null) {
                                    this.f17469i = null;
                                    cVar.b(bArr2);
                                }
                                N(this.f17471k);
                                throw null;
                            }
                            throw new IOException("Strange I/O stream, returned 0 bytes on read");
                        }
                        this.f17471k += i13;
                    }
                    if (!z2) {
                        if (i18 == 0) {
                            return -1;
                        }
                        N(this.f17471k - this.f17470j);
                        throw null;
                    }
                }
                i12 = i6;
            }
            int i21 = this.f17471k - 4;
            while (i12 < i11) {
                int i22 = this.f17470j;
                if (this.f17472l) {
                    byte[] bArr5 = this.f17469i;
                    i14 = (bArr5[i22] << 8) | (bArr5[i22 + 1] & 255);
                    i15 = (bArr5[i22 + 3] & 255) | ((bArr5[i22 + 2] & 255) << 8);
                } else {
                    byte[] bArr6 = this.f17469i;
                    int i23 = (bArr6[i22] & 255) | ((bArr6[i22 + 1] & 255) << 8);
                    i14 = (bArr6[i22 + 3] << 8) | (bArr6[i22 + 2] & 255);
                    i15 = i23;
                }
                int i24 = i22 + 4;
                this.f17470j = i24;
                if (i14 != 0) {
                    int i25 = i14 & 65535;
                    int i26 = i15 | ((i25 - 1) << 16);
                    if (i25 <= 16) {
                        int i27 = i12 + 1;
                        cArr[i12] = (char) ((i26 >> 10) + 55296);
                        int i28 = (i26 & 1023) | 56320;
                        if (i27 >= i11) {
                            this.f17473m = (char) i26;
                            i12 = i27;
                            break;
                        }
                        i15 = i28;
                        i12 = i27;
                        cArr[i12] = (char) i15;
                        i12++;
                        if (i24 > i21) {
                            break;
                        }
                    } else {
                        String str = String.format(" (above 0x%08x)", 1114111);
                        int i29 = (this.f17475o + this.f17470j) - 1;
                        int i30 = this.f17474n + (i12 - i6);
                        StringBuilder sb2 = new StringBuilder("Invalid UTF-32 character 0x");
                        sb2.append(Integer.toHexString(i26));
                        sb2.append(str);
                        sb2.append(" at char #");
                        sb2.append(i30);
                        sb2.append(", byte #");
                        throw new CharConversionException(com.honeyspace.ui.common.parser.a.l(sb2, i29, ")"));
                    }
                } else {
                    cArr[i12] = (char) i15;
                    i12++;
                    if (i24 > i21) {
                        break;
                        break;
                    }
                }
            }
            int i31 = i12 - i6;
            this.f17474n += i31;
            return i31;
        }
        throw new ArrayIndexOutOfBoundsException(com.honeyspace.ui.common.parser.a.l(android.support.v4.media.e.s("read(buf,", i6, ",", i10, "), cbuf["), cArr.length, "]"));
    }
}
