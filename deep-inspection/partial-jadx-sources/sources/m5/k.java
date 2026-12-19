package m5;

import com.honeyspace.transition.data.AppTransitionParams;
import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;

/* JADX INFO: loaded from: classes.dex */
public final class k extends Writer {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f17478e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public OutputStream f17479h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte[] f17480i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f17481j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17482k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f17483l;

    public k(OutputStream outputStream, c cVar) {
        this.f17478e = cVar;
        this.f17479h = outputStream;
        c.a(cVar.f17451f);
        p5.a aVar = cVar.f17449d;
        aVar.getClass();
        int i6 = p5.a.f19691c[1];
        i6 = i6 <= 0 ? 0 : i6;
        byte[] bArr = (byte[]) aVar.f19693a.getAndSet(1, null);
        bArr = (bArr == null || bArr.length < i6) ? new byte[i6] : bArr;
        cVar.f17451f = bArr;
        this.f17480i = bArr;
        this.f17481j = bArr.length - 4;
        this.f17482k = 0;
    }

    public static void U(int i6) throws IOException {
        throw new IOException(Y(i6));
    }

    public static String Y(int i6) {
        if (i6 > 1114111) {
            return "Illegal character point (0x" + Integer.toHexString(i6) + ") to output; max is 0x10FFFF as per RFC 4627";
        }
        if (i6 < 55296) {
            return "Illegal character point (0x" + Integer.toHexString(i6) + ") to output";
        }
        if (i6 <= 56319) {
            return "Unmatched first part of surrogate pair (0x" + Integer.toHexString(i6) + ")";
        }
        return "Unmatched second part of surrogate pair (0x" + Integer.toHexString(i6) + ")";
    }

    public final int N(int i6) throws IOException {
        int i10 = this.f17483l;
        this.f17483l = 0;
        if (i6 >= 56320 && i6 <= 57343) {
            return (i6 - 56320) + ((i10 - 55296) << 10) + AppTransitionParams.TransitionParams.FLAG_WIDGET;
        }
        throw new IOException("Broken surrogate pair: first char 0x" + Integer.toHexString(i10) + ", second 0x" + Integer.toHexString(i6) + "; illegal combination");
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final Writer append(char c3) throws IOException {
        write(c3);
        return this;
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        OutputStream outputStream = this.f17479h;
        if (outputStream != null) {
            int i6 = this.f17482k;
            if (i6 > 0) {
                outputStream.write(this.f17480i, 0, i6);
                this.f17482k = 0;
            }
            OutputStream outputStream2 = this.f17479h;
            this.f17479h = null;
            byte[] bArr = this.f17480i;
            if (bArr != null) {
                this.f17480i = null;
                c cVar = this.f17478e;
                byte[] bArr2 = cVar.f17451f;
                if (bArr != bArr2 && bArr.length < bArr2.length) {
                    throw new IllegalArgumentException("Trying to release buffer smaller than original");
                }
                cVar.f17451f = null;
                cVar.f17449d.f19693a.set(1, bArr);
            }
            outputStream2.close();
            int i10 = this.f17483l;
            this.f17483l = 0;
            if (i10 <= 0) {
                return;
            }
            U(i10);
            throw null;
        }
    }

    @Override // java.io.Writer, java.io.Flushable
    public final void flush() throws IOException {
        OutputStream outputStream = this.f17479h;
        if (outputStream != null) {
            int i6 = this.f17482k;
            if (i6 > 0) {
                outputStream.write(this.f17480i, 0, i6);
                this.f17482k = 0;
            }
            this.f17479h.flush();
        }
    }

    @Override // java.io.Writer
    public final void write(char[] cArr) throws IOException {
        write(cArr, 0, cArr.length);
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final Appendable append(char c3) throws IOException {
        write(c3);
        return this;
    }

    @Override // java.io.Writer
    public final void write(char[] cArr, int i6, int i10) throws IOException {
        if (i10 < 2) {
            if (i10 == 1) {
                write(cArr[i6]);
                return;
            }
            return;
        }
        if (this.f17483l > 0) {
            i10--;
            write(N(cArr[i6]));
            i6++;
        }
        int i11 = this.f17482k;
        byte[] bArr = this.f17480i;
        int i12 = i10 + i6;
        while (i6 < i12) {
            int i13 = this.f17481j;
            if (i11 >= i13) {
                this.f17479h.write(bArr, 0, i11);
                i11 = 0;
            }
            int i14 = i6 + 1;
            char c3 = cArr[i6];
            if (c3 < 128) {
                int i15 = i11 + 1;
                bArr[i11] = (byte) c3;
                int i16 = i12 - i14;
                int i17 = i13 - i15;
                if (i16 > i17) {
                    i16 = i17;
                }
                int i18 = i16 + i14;
                while (true) {
                    i6 = i14;
                    i11 = i15;
                    if (i6 >= i18) {
                        continue;
                    } else {
                        i14 = i6 + 1;
                        c3 = cArr[i6];
                        if (c3 < 128) {
                            i15 = i11 + 1;
                            bArr[i11] = (byte) c3;
                        }
                    }
                }
            }
            if (c3 < 2048) {
                int i19 = i11 + 1;
                bArr[i11] = (byte) ((c3 >> 6) | 192);
                i11 = i19 + 1;
                bArr[i19] = (byte) ((c3 & '?') | 128);
            } else if (c3 < 55296 || c3 > 57343) {
                int i20 = i11 + 1;
                bArr[i11] = (byte) ((c3 >> '\f') | 224);
                int i21 = i20 + 1;
                bArr[i20] = (byte) (((c3 >> 6) & 63) | 128);
                bArr[i21] = (byte) ((c3 & '?') | 128);
                i11 = i21 + 1;
            } else {
                if (c3 > 56319) {
                    this.f17482k = i11;
                    U(c3);
                    throw null;
                }
                this.f17483l = c3;
                if (i14 >= i12) {
                    break;
                }
                i6 = i14 + 1;
                int iN = N(cArr[i14]);
                if (iN > 1114111) {
                    this.f17482k = i11;
                    U(iN);
                    throw null;
                }
                int i22 = i11 + 1;
                bArr[i11] = (byte) ((iN >> 18) | 240);
                int i23 = i22 + 1;
                bArr[i22] = (byte) (((iN >> 12) & 63) | 128);
                int i24 = i23 + 1;
                bArr[i23] = (byte) (((iN >> 6) & 63) | 128);
                i11 = i24 + 1;
                bArr[i24] = (byte) ((iN & 63) | 128);
            }
            i6 = i14;
        }
        this.f17482k = i11;
    }

    @Override // java.io.Writer
    public final void write(int i6) throws IOException {
        int i10;
        if (this.f17483l > 0) {
            i6 = N(i6);
        } else if (i6 >= 55296 && i6 <= 57343) {
            if (i6 <= 56319) {
                this.f17483l = i6;
                return;
            } else {
                U(i6);
                throw null;
            }
        }
        int i11 = this.f17482k;
        if (i11 >= this.f17481j) {
            this.f17479h.write(this.f17480i, 0, i11);
            this.f17482k = 0;
        }
        if (i6 < 128) {
            byte[] bArr = this.f17480i;
            int i12 = this.f17482k;
            this.f17482k = i12 + 1;
            bArr[i12] = (byte) i6;
            return;
        }
        int i13 = this.f17482k;
        if (i6 < 2048) {
            byte[] bArr2 = this.f17480i;
            int i14 = i13 + 1;
            bArr2[i13] = (byte) ((i6 >> 6) | 192);
            i10 = i14 + 1;
            bArr2[i14] = (byte) ((i6 & 63) | 128);
        } else if (i6 <= 65535) {
            byte[] bArr3 = this.f17480i;
            int i15 = i13 + 1;
            bArr3[i13] = (byte) ((i6 >> 12) | 224);
            int i16 = i15 + 1;
            bArr3[i15] = (byte) (((i6 >> 6) & 63) | 128);
            bArr3[i16] = (byte) ((i6 & 63) | 128);
            i10 = i16 + 1;
        } else if (i6 <= 1114111) {
            byte[] bArr4 = this.f17480i;
            int i17 = i13 + 1;
            bArr4[i13] = (byte) ((i6 >> 18) | 240);
            int i18 = i17 + 1;
            bArr4[i17] = (byte) (((i6 >> 12) & 63) | 128);
            int i19 = i18 + 1;
            bArr4[i18] = (byte) (((i6 >> 6) & 63) | 128);
            i10 = i19 + 1;
            bArr4[i19] = (byte) ((i6 & 63) | 128);
        } else {
            U(i6);
            throw null;
        }
        this.f17482k = i10;
    }

    @Override // java.io.Writer
    public final void write(String str) throws IOException {
        write(str, 0, str.length());
    }

    @Override // java.io.Writer
    public final void write(String str, int i6, int i10) throws IOException {
        if (i10 < 2) {
            if (i10 == 1) {
                write(str.charAt(i6));
                return;
            }
            return;
        }
        if (this.f17483l > 0) {
            i10--;
            write(N(str.charAt(i6)));
            i6++;
        }
        int i11 = this.f17482k;
        byte[] bArr = this.f17480i;
        int i12 = i10 + i6;
        while (i6 < i12) {
            int i13 = this.f17481j;
            if (i11 >= i13) {
                this.f17479h.write(bArr, 0, i11);
                i11 = 0;
            }
            int i14 = i6 + 1;
            char cCharAt = str.charAt(i6);
            if (cCharAt < 128) {
                int i15 = i11 + 1;
                bArr[i11] = (byte) cCharAt;
                int i16 = i12 - i14;
                int i17 = i13 - i15;
                if (i16 > i17) {
                    i16 = i17;
                }
                int i18 = i16 + i14;
                while (true) {
                    i6 = i14;
                    i11 = i15;
                    if (i6 >= i18) {
                        continue;
                    } else {
                        i14 = i6 + 1;
                        cCharAt = str.charAt(i6);
                        if (cCharAt < 128) {
                            i15 = i11 + 1;
                            bArr[i11] = (byte) cCharAt;
                        }
                    }
                }
            }
            if (cCharAt < 2048) {
                int i19 = i11 + 1;
                bArr[i11] = (byte) ((cCharAt >> 6) | 192);
                i11 = i19 + 1;
                bArr[i19] = (byte) ((cCharAt & '?') | 128);
            } else if (cCharAt < 55296 || cCharAt > 57343) {
                int i20 = i11 + 1;
                bArr[i11] = (byte) ((cCharAt >> '\f') | 224);
                int i21 = i20 + 1;
                bArr[i20] = (byte) (((cCharAt >> 6) & 63) | 128);
                bArr[i21] = (byte) ((cCharAt & '?') | 128);
                i11 = i21 + 1;
            } else if (cCharAt <= 56319) {
                this.f17483l = cCharAt;
                if (i14 >= i12) {
                    break;
                }
                i6 = i14 + 1;
                int iN = N(str.charAt(i14));
                if (iN <= 1114111) {
                    int i22 = i11 + 1;
                    bArr[i11] = (byte) ((iN >> 18) | 240);
                    int i23 = i22 + 1;
                    bArr[i22] = (byte) (((iN >> 12) & 63) | 128);
                    int i24 = i23 + 1;
                    bArr[i23] = (byte) (((iN >> 6) & 63) | 128);
                    i11 = i24 + 1;
                    bArr[i24] = (byte) ((iN & 63) | 128);
                } else {
                    this.f17482k = i11;
                    U(iN);
                    throw null;
                }
            } else {
                this.f17482k = i11;
                U(cCharAt);
                throw null;
            }
            i6 = i14;
        }
        this.f17482k = i11;
    }
}
