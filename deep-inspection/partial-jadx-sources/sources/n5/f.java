package n5;

import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import j5.h;
import j5.l;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public final class f extends k5.b {
    public static final int R = h.ALLOW_TRAILING_COMMA.f14834h;
    public static final int S = h.ALLOW_NUMERIC_LEADING_ZEROS.f14834h;
    public static final int T = h.ALLOW_NON_NUMERIC_NUMBERS.f14834h;
    public static final int U = h.ALLOW_MISSING_VALUES.f14834h;
    public static final int V = h.ALLOW_SINGLE_QUOTES.f14834h;
    public static final int W = h.ALLOW_UNQUOTED_FIELD_NAMES.f14834h;
    public static final int X = h.ALLOW_COMMENTS.f14834h;
    public static final int Y = h.ALLOW_YAML_COMMENTS.f14834h;
    public static final int[] Z = m5.b.f17440d;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public static final int[] f18082a0 = m5.b.f17439c;
    public final o5.b L;
    public int[] M;
    public boolean N;
    public InputStream O;
    public byte[] P;
    public final boolean Q;

    public f(m5.c cVar, int i6, InputStream inputStream, o5.b bVar, byte[] bArr, int i10, int i11, int i12, boolean z2) {
        super(cVar, i6);
        this.M = new int[16];
        this.O = inputStream;
        this.L = bVar;
        this.P = bArr;
        this.f16123k = i10;
        this.f16124l = i11;
        this.f16127o = i10 - i12;
        this.f16125m = (-i10) + i12;
        this.Q = z2;
    }

    public static final int Q0(int i6, int i10) {
        return i10 == 4 ? i6 : i6 | ((-1) << (i10 << 3));
    }

    public final int B0(int i6) throws j5.g {
        int i10;
        char c3;
        int i11 = i6 & ScoverState.TYPE_NFC_SMART_COVER;
        if (i11 <= 127) {
            return i11;
        }
        if ((i11 & 224) == 192) {
            i10 = i11 & 31;
            c3 = 1;
        } else if ((i11 & 240) == 224) {
            i10 = i11 & 15;
            c3 = 2;
        } else {
            if ((i11 & 248) != 240) {
                W0(i11 & ScoverState.TYPE_NFC_SMART_COVER);
                throw null;
            }
            i10 = i11 & 7;
            c3 = 3;
        }
        int iQ1 = q1();
        if ((iQ1 & 192) != 128) {
            X0(iQ1 & ScoverState.TYPE_NFC_SMART_COVER);
            throw null;
        }
        int i12 = (i10 << 6) | (iQ1 & 63);
        if (c3 <= 1) {
            return i12;
        }
        int iQ2 = q1();
        if ((iQ2 & 192) != 128) {
            X0(iQ2 & ScoverState.TYPE_NFC_SMART_COVER);
            throw null;
        }
        int i13 = (i12 << 6) | (iQ2 & 63);
        if (c3 <= 2) {
            return i13;
        }
        int iQ3 = q1();
        if ((iQ3 & 192) == 128) {
            return (iQ3 & 63) | (i13 << 6);
        }
        X0(iQ3 & ScoverState.TYPE_NFC_SMART_COVER);
        throw null;
    }

    public final char C0() throws j5.g {
        if (this.f16123k >= this.f16124l && !J0()) {
            l lVar = l.NOT_AVAILABLE;
            m0(" in character escape sequence");
            throw null;
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        this.f16123k = i6 + 1;
        byte b3 = bArr[i6];
        if (b3 == 34 || b3 == 47 || b3 == 92) {
            return (char) b3;
        }
        if (b3 == 98) {
            return '\b';
        }
        if (b3 == 102) {
            return '\f';
        }
        if (b3 == 110) {
            return '\n';
        }
        if (b3 == 114) {
            return '\r';
        }
        if (b3 == 116) {
            return '\t';
        }
        if (b3 != 117) {
            char cB0 = (char) B0(b3);
            g0(cB0);
            return cB0;
        }
        int i10 = 0;
        for (int i11 = 0; i11 < 4; i11++) {
            if (this.f16123k >= this.f16124l && !J0()) {
                l lVar2 = l.NOT_AVAILABLE;
                m0(" in character escape sequence");
                throw null;
            }
            byte[] bArr2 = this.P;
            int i12 = this.f16123k;
            this.f16123k = i12 + 1;
            int i13 = bArr2[i12] & 255;
            int i14 = m5.b.f17445i[i13];
            if (i14 < 0) {
                p0(i13, "expected a hex-digit for character escape sequence");
                throw null;
            }
            i10 = (i10 << 4) | i14;
        }
        return (char) i10;
    }

    public final int D0(int i6) throws j5.g {
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        byte[] bArr = this.P;
        int i10 = this.f16123k;
        int i11 = i10 + 1;
        this.f16123k = i11;
        byte b3 = bArr[i10];
        if ((b3 & 192) == 128) {
            return ((i6 & 31) << 6) | (b3 & 63);
        }
        Y0(b3 & 255, i11);
        throw null;
    }

    public final int E0(int i6) throws j5.g {
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        int i10 = i6 & 15;
        byte[] bArr = this.P;
        int i11 = this.f16123k;
        int i12 = i11 + 1;
        this.f16123k = i12;
        byte b3 = bArr[i11];
        if ((b3 & 192) != 128) {
            Y0(b3 & 255, i12);
            throw null;
        }
        int i13 = (i10 << 6) | (b3 & 63);
        if (i12 >= this.f16124l) {
            K0();
        }
        byte[] bArr2 = this.P;
        int i14 = this.f16123k;
        int i15 = i14 + 1;
        this.f16123k = i15;
        byte b10 = bArr2[i14];
        if ((b10 & 192) == 128) {
            return (i13 << 6) | (b10 & 63);
        }
        Y0(b10 & 255, i15);
        throw null;
    }

    public final int F0(int i6) throws j5.g {
        int i10 = i6 & 15;
        byte[] bArr = this.P;
        int i11 = this.f16123k;
        int i12 = i11 + 1;
        this.f16123k = i12;
        byte b3 = bArr[i11];
        if ((b3 & 192) != 128) {
            Y0(b3 & 255, i12);
            throw null;
        }
        int i13 = (i10 << 6) | (b3 & 63);
        int i14 = i12 + 1;
        this.f16123k = i14;
        byte b10 = bArr[i12];
        if ((b10 & 192) == 128) {
            return (i13 << 6) | (b10 & 63);
        }
        Y0(b10 & 255, i14);
        throw null;
    }

    public final int G0(int i6) throws j5.g {
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        byte[] bArr = this.P;
        int i10 = this.f16123k;
        int i11 = i10 + 1;
        this.f16123k = i11;
        byte b3 = bArr[i10];
        if ((b3 & 192) != 128) {
            Y0(b3 & 255, i11);
            throw null;
        }
        int i12 = ((i6 & 7) << 6) | (b3 & 63);
        if (i11 >= this.f16124l) {
            K0();
        }
        byte[] bArr2 = this.P;
        int i13 = this.f16123k;
        int i14 = i13 + 1;
        this.f16123k = i14;
        byte b10 = bArr2[i13];
        if ((b10 & 192) != 128) {
            Y0(b10 & 255, i14);
            throw null;
        }
        int i15 = (i12 << 6) | (b10 & 63);
        if (i14 >= this.f16124l) {
            K0();
        }
        byte[] bArr3 = this.P;
        int i16 = this.f16123k;
        int i17 = i16 + 1;
        this.f16123k = i17;
        byte b11 = bArr3[i16];
        if ((b11 & 192) == 128) {
            return ((i15 << 6) | (b11 & 63)) - AppTransitionParams.TransitionParams.FLAG_WIDGET;
        }
        Y0(b11 & 255, i17);
        throw null;
    }

    public final l H0(int i6, boolean z2) throws j5.g {
        String str;
        if (i6 == 73) {
            if (this.f16123k >= this.f16124l && !J0()) {
                n0(l.VALUE_NUMBER_FLOAT);
                throw null;
            }
            byte[] bArr = this.P;
            int i10 = this.f16123k;
            this.f16123k = i10 + 1;
            i6 = bArr[i10];
            if (i6 == 78) {
                str = z2 ? "-INF" : "+INF";
            } else if (i6 == 110) {
                str = z2 ? "-Infinity" : "+Infinity";
            }
            N0(3, str);
            if ((this.f14835e & T) != 0) {
                return z0(str, z2 ? Double.NEGATIVE_INFINITY : Double.POSITIVE_INFINITY);
            }
            throw new j5.g(this, String.format("Non-standard token '%s': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow", str));
        }
        y0(i6, "expected digit (0-9) to follow minus sign, for valid numeric value");
        throw null;
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0021, code lost:
    
        if (r13 != 44) goto L98;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x004f, code lost:
    
        if (r12.f16130r.b() == false) goto L98;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0056, code lost:
    
        if ((n5.f.U & r2) == 0) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0058, code lost:
    
        r12.f16123k--;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x005f, code lost:
    
        return j5.l.VALUE_NULL;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final l I0(int i6) throws j5.g {
        int iC0;
        int i10 = this.f14835e;
        if (i6 == 39) {
            if ((i10 & V) != 0) {
                p5.g gVar = this.f16132t;
                char[] cArrF = gVar.f();
                byte[] bArr = this.P;
                int i11 = 0;
                while (true) {
                    if (this.f16123k >= this.f16124l) {
                        K0();
                    }
                    if (i11 >= cArrF.length) {
                        cArrF = gVar.h();
                        i11 = 0;
                    }
                    int i12 = this.f16124l;
                    int length = (cArrF.length - i11) + this.f16123k;
                    if (length < i12) {
                        i12 = length;
                    }
                    while (true) {
                        int i13 = this.f16123k;
                        if (i13 >= i12) {
                            break;
                        }
                        int i14 = i13 + 1;
                        this.f16123k = i14;
                        int i15 = bArr[i13] & 255;
                        int[] iArr = Z;
                        if (i15 == 39 || iArr[i15] != 0) {
                            if (i15 != 39) {
                                int i16 = iArr[i15];
                                if (i16 == 1) {
                                    iC0 = C0();
                                } else if (i16 == 2) {
                                    iC0 = D0(i15);
                                } else if (i16 == 3) {
                                    iC0 = this.f16124l - i14 >= 2 ? F0(i15) : E0(i15);
                                } else {
                                    if (i16 != 4) {
                                        if (i15 < 32) {
                                            r0(i15, "string value");
                                        }
                                        V0(i15);
                                        throw null;
                                    }
                                    int iG0 = G0(i15);
                                    int i17 = i11 + 1;
                                    cArrF[i11] = (char) ((iG0 >> 10) | 55296);
                                    if (i17 >= cArrF.length) {
                                        cArrF = gVar.h();
                                        i11 = 0;
                                    } else {
                                        i11 = i17;
                                    }
                                    iC0 = (iG0 & 1023) | 56320;
                                }
                                if (i11 >= cArrF.length) {
                                    cArrF = gVar.h();
                                    i11 = 0;
                                }
                                cArrF[i11] = (char) iC0;
                                i11++;
                                break;
                            }
                            gVar.f19724i = i11;
                            return l.VALUE_STRING;
                        }
                        cArrF[i11] = (char) i15;
                        i11++;
                    }
                }
            }
        } else {
            int i18 = T;
            if (i6 == 73) {
                N0(1, "Infinity");
                if ((i10 & i18) != 0) {
                    return z0("Infinity", Double.POSITIVE_INFINITY);
                }
                l0("Non-standard token 'Infinity': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow");
                throw null;
            }
            if (i6 == 78) {
                N0(1, "NaN");
                if ((i10 & i18) != 0) {
                    return z0("NaN", Double.NaN);
                }
                l0("Non-standard token 'NaN': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow");
                throw null;
            }
            if (i6 != 93) {
                if (i6 != 125) {
                    if (i6 == 43) {
                        if (this.f16123k >= this.f16124l && !J0()) {
                            n0(l.VALUE_NUMBER_INT);
                            throw null;
                        }
                        byte[] bArr2 = this.P;
                        int i19 = this.f16123k;
                        this.f16123k = i19 + 1;
                        return H0(bArr2[i19] & 255, false);
                    }
                }
            }
            p0(i6, "expected a value");
            throw null;
        }
        if (!Character.isJavaIdentifierStart(i6)) {
            p0(i6, "expected a valid value ".concat(s0()));
            throw null;
        }
        Z0("" + ((char) i6), s0());
        throw null;
    }

    public final boolean J0() throws IOException {
        byte[] bArr;
        int length;
        InputStream inputStream = this.O;
        if (inputStream == null || (length = (bArr = this.P).length) == 0) {
            return false;
        }
        int i6 = inputStream.read(bArr, 0, length);
        if (i6 <= 0) {
            c0();
            if (i6 == 0) {
                throw new IOException(com.honeyspace.ui.common.parser.a.l(new StringBuilder("InputStream.read() returned 0 characters when trying to read "), this.P.length, " bytes"));
            }
            return false;
        }
        this.f16123k = 0;
        this.f16124l = i6;
        this.f16125m += (long) i6;
        this.f16127o -= i6;
        return true;
    }

    public final void K0() throws m5.d {
        if (J0()) {
            return;
        }
        m0(" in " + this.f16120h);
        throw null;
    }

    public final void L0() throws j5.g {
        int i6;
        int i10 = this.f16123k;
        if (i10 + 4 < this.f16124l) {
            byte[] bArr = this.P;
            int i11 = i10 + 1;
            if (bArr[i10] == 97) {
                int i12 = i11 + 1;
                if (bArr[i11] == 108) {
                    int i13 = i12 + 1;
                    if (bArr[i12] == 115) {
                        int i14 = i13 + 1;
                        if (bArr[i13] == 101 && ((i6 = bArr[i14] & 255) < 48 || i6 == 93 || i6 == 125)) {
                            this.f16123k = i14;
                            return;
                        }
                    }
                }
            }
        }
        O0(1, "false");
    }

    public final void M0() throws j5.g {
        int i6;
        int i10 = this.f16123k;
        if (i10 + 3 < this.f16124l) {
            byte[] bArr = this.P;
            int i11 = i10 + 1;
            if (bArr[i10] == 117) {
                int i12 = i11 + 1;
                if (bArr[i11] == 108) {
                    int i13 = i12 + 1;
                    if (bArr[i12] == 108 && ((i6 = bArr[i13] & 255) < 48 || i6 == 93 || i6 == 125)) {
                        this.f16123k = i13;
                        return;
                    }
                }
            }
        }
        O0(1, "null");
    }

    @Override // j5.i
    public final j5.f N() {
        return new j5.f(e0(), this.f16125m + ((long) this.f16123k), -1L, this.f16126n, (this.f16123k - this.f16127o) + 1);
    }

    public final void N0(int i6, String str) throws j5.g {
        int length = str.length();
        if (this.f16123k + length >= this.f16124l) {
            O0(i6, str);
            return;
        }
        while (this.P[this.f16123k] == str.charAt(i6)) {
            int i10 = this.f16123k + 1;
            this.f16123k = i10;
            i6++;
            if (i6 >= length) {
                int i11 = this.P[i10] & 255;
                if (i11 < 48 || i11 == 93 || i11 == 125 || !Character.isJavaIdentifierPart((char) B0(i11))) {
                    return;
                }
                Z0(str.substring(0, i6), s0());
                throw null;
            }
        }
        Z0(str.substring(0, i6), s0());
        throw null;
    }

    public final void O0(int i6, String str) throws j5.g {
        int i10;
        int i11;
        int length = str.length();
        do {
            if ((this.f16123k >= this.f16124l && !J0()) || this.P[this.f16123k] != str.charAt(i6)) {
                Z0(str.substring(0, i6), s0());
                throw null;
            }
            i10 = this.f16123k + 1;
            this.f16123k = i10;
            i6++;
        } while (i6 < length);
        if ((i10 < this.f16124l || J0()) && (i11 = this.P[this.f16123k] & 255) >= 48 && i11 != 93 && i11 != 125 && Character.isJavaIdentifierPart((char) B0(i11))) {
            Z0(str.substring(0, i6), s0());
            throw null;
        }
    }

    public final void P0() throws j5.g {
        int i6;
        int i10 = this.f16123k;
        if (i10 + 3 < this.f16124l) {
            byte[] bArr = this.P;
            int i11 = i10 + 1;
            if (bArr[i10] == 114) {
                int i12 = i11 + 1;
                if (bArr[i11] == 117) {
                    int i13 = i12 + 1;
                    if (bArr[i12] == 101 && ((i6 = bArr[i13] & 255) < 48 || i6 == 93 || i6 == 125)) {
                        this.f16123k = i13;
                        return;
                    }
                }
            }
        }
        O0(1, ParserConstants.VALUE_TRUE);
    }

    public final l R0(char[] cArr, int i6, int i10, boolean z2, int i11) throws j5.g {
        boolean z3;
        p5.g gVar = this.f16132t;
        if (i10 == 46) {
            if (i6 >= cArr.length) {
                cArr = gVar.h();
                i6 = 0;
            }
            cArr[i6] = (char) i10;
            i6++;
            int i12 = 0;
            while (true) {
                if (this.f16123k >= this.f16124l && !J0()) {
                    z3 = true;
                    break;
                }
                byte[] bArr = this.P;
                int i13 = this.f16123k;
                this.f16123k = i13 + 1;
                i10 = bArr[i13] & 255;
                if (i10 < 48 || i10 > 57) {
                    z3 = false;
                    break;
                }
                i12++;
                if (i6 >= cArr.length) {
                    cArr = gVar.h();
                    i6 = 0;
                }
                cArr[i6] = (char) i10;
                i6++;
            }
            if (i12 == 0) {
                y0(i10, "Decimal point not followed by a digit");
                throw null;
            }
        } else {
            z3 = false;
        }
        if (i10 == 101 || i10 == 69) {
            if (i6 >= cArr.length) {
                cArr = gVar.h();
                i6 = 0;
            }
            int i14 = i6 + 1;
            cArr[i6] = (char) i10;
            if (this.f16123k >= this.f16124l) {
                K0();
            }
            byte[] bArr2 = this.P;
            int i15 = this.f16123k;
            this.f16123k = i15 + 1;
            int i16 = bArr2[i15] & 255;
            if (i16 == 45 || i16 == 43) {
                if (i14 >= cArr.length) {
                    cArr = gVar.h();
                    i14 = 0;
                }
                int i17 = i14 + 1;
                cArr[i14] = (char) i16;
                if (this.f16123k >= this.f16124l) {
                    K0();
                }
                byte[] bArr3 = this.P;
                int i18 = this.f16123k;
                this.f16123k = i18 + 1;
                i16 = bArr3[i18] & 255;
                i14 = i17;
            }
            i10 = i16;
            int i19 = 0;
            while (i10 >= 48 && i10 <= 57) {
                i19++;
                if (i14 >= cArr.length) {
                    cArr = gVar.h();
                    i14 = 0;
                }
                int i20 = i14 + 1;
                cArr[i14] = (char) i10;
                if (this.f16123k >= this.f16124l && !J0()) {
                    z3 = true;
                    i14 = i20;
                    break;
                }
                byte[] bArr4 = this.P;
                int i21 = this.f16123k;
                this.f16123k = i21 + 1;
                i10 = bArr4[i21] & 255;
                i14 = i20;
            }
            if (i19 == 0) {
                y0(i10, "Exponent indicator not followed by a digit");
                throw null;
            }
            i6 = i14;
        }
        if (!z3) {
            this.f16123k--;
            if (this.f16130r.d()) {
                k1(i10);
            }
        }
        gVar.f19724i = i6;
        this.A = z2;
        this.B = i11;
        this.f16133u = 0;
        return l.VALUE_NUMBER_FLOAT;
    }

    public final l S0() throws j5.g {
        p5.g gVar = this.f16132t;
        char[] cArrF = gVar.f();
        cArrF[0] = '-';
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        this.f16123k = i6 + 1;
        int iJ1 = bArr[i6] & 255;
        if (iJ1 <= 48) {
            if (iJ1 != 48) {
                return H0(iJ1, true);
            }
            iJ1 = j1();
        } else if (iJ1 > 57) {
            return H0(iJ1, true);
        }
        cArrF[1] = (char) iJ1;
        int i10 = 2;
        int iMin = Math.min(this.f16124l, (this.f16123k + cArrF.length) - 2);
        int i11 = 1;
        while (true) {
            int i12 = this.f16123k;
            if (i12 >= iMin) {
                return T0(i10, i11, true, cArrF);
            }
            byte[] bArr2 = this.P;
            int i13 = i12 + 1;
            this.f16123k = i13;
            int i14 = bArr2[i12] & 255;
            if (i14 < 48 || i14 > 57) {
                if (i14 == 46 || i14 == 101 || i14 == 69) {
                    return R0(cArrF, i10, i14, true, i11);
                }
                this.f16123k = i13 - 1;
                gVar.f19724i = i10;
                if (this.f16130r.d()) {
                    k1(i14);
                }
                return A0(i11, true);
            }
            i11++;
            cArrF[i10] = (char) i14;
            i10++;
        }
    }

    public final l T0(int i6, int i10, boolean z2, char[] cArr) throws j5.g {
        int i11 = i6;
        int i12 = i10;
        char[] cArrH = cArr;
        while (true) {
            int i13 = this.f16123k;
            int i14 = this.f16124l;
            p5.g gVar = this.f16132t;
            if (i13 >= i14 && !J0()) {
                gVar.f19724i = i11;
                return A0(i12, z2);
            }
            byte[] bArr = this.P;
            int i15 = this.f16123k;
            int i16 = i15 + 1;
            this.f16123k = i16;
            int i17 = bArr[i15] & 255;
            if (i17 > 57 || i17 < 48) {
                if (i17 == 46 || i17 == 101 || i17 == 69) {
                    return R0(cArrH, i11, i17, z2, i12);
                }
                this.f16123k = i16 - 1;
                gVar.f19724i = i11;
                if (this.f16130r.d()) {
                    k1(this.P[this.f16123k] & 255);
                }
                return A0(i12, z2);
            }
            if (i11 >= cArrH.length) {
                i11 = 0;
                cArrH = gVar.h();
            }
            cArrH[i11] = (char) i17;
            i12++;
            i11++;
        }
    }

    public final l U0(int i6) throws j5.g {
        p5.g gVar = this.f16132t;
        char[] cArrF = gVar.f();
        if (i6 == 48) {
            i6 = j1();
        }
        cArrF[0] = (char) i6;
        int iMin = Math.min(this.f16124l, (this.f16123k + cArrF.length) - 1);
        int i10 = 1;
        int i11 = 1;
        while (true) {
            int i12 = this.f16123k;
            if (i12 >= iMin) {
                return T0(i10, i11, false, cArrF);
            }
            byte[] bArr = this.P;
            int i13 = i12 + 1;
            this.f16123k = i13;
            int i14 = bArr[i12] & 255;
            if (i14 < 48 || i14 > 57) {
                if (i14 == 46 || i14 == 101 || i14 == 69) {
                    return R0(cArrF, i10, i14, false, i11);
                }
                this.f16123k = i13 - 1;
                gVar.f19724i = i10;
                if (this.f16130r.d()) {
                    k1(i14);
                }
                return A0(i11, false);
            }
            i11++;
            cArrF[i10] = (char) i14;
            i10++;
        }
    }

    public final void V0(int i6) throws j5.g {
        if (i6 < 32) {
            q0(i6);
            throw null;
        }
        W0(i6);
        throw null;
    }

    public final void W0(int i6) throws j5.g {
        l0("Invalid UTF-8 start byte 0x" + Integer.toHexString(i6));
        throw null;
    }

    public final void X0(int i6) throws j5.g {
        l0("Invalid UTF-8 middle byte 0x" + Integer.toHexString(i6));
        throw null;
    }

    public final void Y0(int i6, int i10) throws j5.g {
        this.f16123k = i10;
        X0(i6);
        throw null;
    }

    @Override // j5.i
    public final String Z() throws j5.g {
        int[] iArr;
        l lVar = this.f16120h;
        l lVar2 = l.VALUE_STRING;
        p5.g gVar = this.f16132t;
        if (lVar != lVar2) {
            if (lVar == null) {
                return null;
            }
            int i6 = lVar.f14854j;
            if (i6 != 5) {
                return (i6 == 6 || i6 == 7 || i6 == 8) ? gVar.e() : lVar.f14851e;
            }
            return this.f16130r.f18065f;
        }
        if (!this.N) {
            return gVar.e();
        }
        this.N = false;
        int i10 = this.f16123k;
        if (i10 >= this.f16124l) {
            K0();
            i10 = this.f16123k;
        }
        char[] cArrF = gVar.f();
        int iMin = Math.min(this.f16124l, cArrF.length + i10);
        byte[] bArr = this.P;
        int i11 = 0;
        while (true) {
            iArr = Z;
            if (i10 >= iMin) {
                break;
            }
            int i12 = bArr[i10] & 255;
            if (iArr[i12] != 0) {
                if (i12 != 34) {
                    break;
                }
                this.f16123k = i10 + 1;
                gVar.f19724i = i11;
                if (gVar.f19722g > 0) {
                    return gVar.e();
                }
                String str = i11 == 0 ? "" : new String(gVar.f19723h, 0, i11);
                gVar.f19725j = str;
                return str;
            }
            i10++;
            cArrF[i11] = (char) i12;
            i11++;
        }
        this.f16123k = i10;
        byte[] bArr2 = this.P;
        while (true) {
            int i13 = this.f16123k;
            if (i13 >= this.f16124l) {
                K0();
                i13 = this.f16123k;
            }
            if (i11 >= cArrF.length) {
                cArrF = gVar.h();
                i11 = 0;
            }
            int iMin2 = Math.min(this.f16124l, (cArrF.length - i11) + i13);
            while (true) {
                if (i13 >= iMin2) {
                    this.f16123k = i13;
                    break;
                }
                int i14 = i13 + 1;
                int iC0 = bArr2[i13] & 255;
                int i15 = iArr[iC0];
                if (i15 != 0) {
                    this.f16123k = i14;
                    if (iC0 != 34) {
                        if (i15 == 1) {
                            iC0 = C0();
                        } else if (i15 == 2) {
                            iC0 = D0(iC0);
                        } else if (i15 == 3) {
                            iC0 = this.f16124l - i14 >= 2 ? F0(iC0) : E0(iC0);
                        } else if (i15 == 4) {
                            int iG0 = G0(iC0);
                            int i16 = i11 + 1;
                            cArrF[i11] = (char) ((iG0 >> 10) | 55296);
                            if (i16 >= cArrF.length) {
                                cArrF = gVar.h();
                                i11 = 0;
                            } else {
                                i11 = i16;
                            }
                            iC0 = (iG0 & 1023) | 56320;
                        } else {
                            if (iC0 >= 32) {
                                V0(iC0);
                                throw null;
                            }
                            r0(iC0, "string value");
                        }
                        if (i11 >= cArrF.length) {
                            cArrF = gVar.h();
                            i11 = 0;
                        }
                        cArrF[i11] = (char) iC0;
                        i11++;
                        break;
                    }
                    gVar.f19724i = i11;
                    return gVar.e();
                }
                cArrF[i11] = (char) iC0;
                i13 = i14;
                i11++;
            }
        }
    }

    public final void Z0(String str, String str2) throws j5.g {
        StringBuilder sb2 = new StringBuilder(str);
        do {
            if (this.f16123k < this.f16124l || J0()) {
                byte[] bArr = this.P;
                int i6 = this.f16123k;
                this.f16123k = i6 + 1;
                char cB0 = (char) B0(bArr[i6]);
                if (Character.isJavaIdentifierPart(cB0)) {
                    sb2.append(cB0);
                }
            }
            throw new j5.g(this, String.format("Unrecognized token '%s': was expecting %s", sb2, str2));
        } while (sb2.length() < 256);
        sb2.append("...");
        throw new j5.g(this, String.format("Unrecognized token '%s': was expecting %s", sb2, str2));
    }

    public final void a1() {
        if (this.f16123k < this.f16124l || J0()) {
            byte[] bArr = this.P;
            int i6 = this.f16123k;
            if (bArr[i6] == 10) {
                this.f16123k = i6 + 1;
            }
        }
        this.f16126n++;
        this.f16127o = this.f16123k;
    }

    @Override // j5.i
    public final l b0() throws j5.g {
        int iI1;
        int i6;
        int i10;
        boolean z2;
        String strS1;
        String strR1;
        int iB1;
        byte b3;
        l lVarS0;
        String strL1;
        int i11;
        if (this.f16120h == l.FIELD_NAME) {
            l lVar = this.f16131s;
            this.f16131s = null;
            if (lVar == l.START_ARRAY) {
                this.f16130r = this.f16130r.f(this.f16128p, this.f16129q);
            } else if (lVar == l.START_OBJECT) {
                this.f16130r = this.f16130r.g(this.f16128p, this.f16129q);
            }
            this.f16120h = lVar;
            return lVar;
        }
        this.f16133u = 0;
        if (this.N) {
            this.N = false;
            byte[] bArr = this.P;
            while (true) {
                int i12 = this.f16123k;
                int i13 = this.f16124l;
                if (i12 >= i13) {
                    K0();
                    i12 = this.f16123k;
                    i13 = this.f16124l;
                }
                while (true) {
                    if (i12 >= i13) {
                        this.f16123k = i12;
                        break;
                    }
                    int i14 = i12 + 1;
                    int i15 = bArr[i12] & 255;
                    int i16 = Z[i15];
                    if (i16 != 0) {
                        this.f16123k = i14;
                        if (i15 != 34) {
                            if (i16 == 1) {
                                C0();
                                break;
                            }
                            if (i16 == 2) {
                                e1();
                                break;
                            }
                            if (i16 == 3) {
                                f1();
                                break;
                            }
                            if (i16 == 4) {
                                g1();
                                break;
                            }
                            if (i15 < 32) {
                                r0(i15, "string value");
                                break;
                            }
                            V0(i15);
                            throw null;
                        }
                        break;
                    }
                    i12 = i14;
                }
            }
        }
        if (this.f16123k < this.f16124l || J0()) {
            byte[] bArr2 = this.P;
            int i17 = this.f16123k;
            int i18 = i17 + 1;
            this.f16123k = i18;
            iI1 = bArr2[i17] & 255;
            if (iI1 <= 32) {
                if (iI1 != 32) {
                    if (iI1 == 10) {
                        this.f16126n++;
                        this.f16127o = i18;
                    } else if (iI1 == 13) {
                        a1();
                    } else if (iI1 != 9) {
                        q0(iI1);
                        throw null;
                    }
                }
                while (true) {
                    int i19 = this.f16123k;
                    if (i19 >= this.f16124l) {
                        iI1 = i1();
                        break;
                    }
                    byte[] bArr3 = this.P;
                    int i20 = i19 + 1;
                    this.f16123k = i20;
                    iI1 = bArr3[i19] & 255;
                    if (iI1 > 32) {
                        if (iI1 != 47 && iI1 != 35) {
                            break;
                        }
                        this.f16123k = i20 - 1;
                        iI1 = i1();
                        break;
                    }
                    if (iI1 != 32) {
                        if (iI1 == 10) {
                            this.f16126n++;
                            this.f16127o = i20;
                        } else if (iI1 == 13) {
                            a1();
                        } else if (iI1 != 9) {
                            q0(iI1);
                            throw null;
                        }
                    }
                }
            } else if (iI1 == 47 || iI1 == 35) {
                this.f16123k = i18 - 1;
                iI1 = i1();
            }
        } else {
            f0();
            iI1 = -1;
        }
        if (iI1 < 0) {
            close();
            this.f16120h = null;
            return null;
        }
        if (iI1 == 93) {
            this.f16128p = this.f16126n;
            this.f16129q = this.f16123k - this.f16127o;
            if (!this.f16130r.b()) {
                o0('}', 93);
                throw null;
            }
            this.f16130r = this.f16130r.f18062c;
            l lVar2 = l.END_ARRAY;
            this.f16120h = lVar2;
            return lVar2;
        }
        if (iI1 == 125) {
            this.f16128p = this.f16126n;
            this.f16129q = this.f16123k - this.f16127o;
            if (!this.f16130r.c()) {
                o0(']', 125);
                throw null;
            }
            this.f16130r = this.f16130r.f18062c;
            l lVar3 = l.END_OBJECT;
            this.f16120h = lVar3;
            return lVar3;
        }
        b bVar = this.f16130r;
        int i21 = bVar.f14838b + 1;
        bVar.f14838b = i21;
        boolean z3 = bVar.f14837a != 0 && i21 > 0;
        int i22 = this.f14835e;
        if (z3) {
            if (iI1 != 44) {
                p0(iI1, "was expecting comma to separate " + this.f16130r.e() + " entries");
                throw null;
            }
            while (true) {
                int i23 = this.f16123k;
                if (i23 >= this.f16124l) {
                    iI1 = h1();
                    break;
                }
                byte[] bArr4 = this.P;
                int i24 = i23 + 1;
                this.f16123k = i24;
                iI1 = bArr4[i23] & 255;
                if (iI1 > 32) {
                    if (iI1 != 47 && iI1 != 35) {
                        break;
                    }
                    this.f16123k = i24 - 1;
                    iI1 = h1();
                    break;
                }
                if (iI1 != 32) {
                    if (iI1 == 10) {
                        this.f16126n++;
                        this.f16127o = i24;
                    } else if (iI1 == 13) {
                        a1();
                    } else if (iI1 != 9) {
                        q0(iI1);
                        throw null;
                    }
                }
            }
            if ((R & i22) != 0 && (iI1 == 93 || iI1 == 125)) {
                if (iI1 == 125) {
                    this.f16128p = this.f16126n;
                    this.f16129q = this.f16123k - this.f16127o;
                    if (!this.f16130r.c()) {
                        o0(']', 125);
                        throw null;
                    }
                    this.f16130r = this.f16130r.f18062c;
                    l lVar4 = l.END_OBJECT;
                    this.f16120h = lVar4;
                    return lVar4;
                }
                this.f16128p = this.f16126n;
                this.f16129q = this.f16123k - this.f16127o;
                if (!this.f16130r.b()) {
                    o0('}', 93);
                    throw null;
                }
                this.f16130r = this.f16130r.f18062c;
                l lVar5 = l.END_ARRAY;
                this.f16120h = lVar5;
                return lVar5;
            }
        }
        if (!this.f16130r.c()) {
            int i25 = this.f16126n;
            this.f16128p = i25;
            int i26 = this.f16123k - this.f16127o;
            this.f16129q = i26;
            if (iI1 == 34) {
                this.N = true;
                l lVar6 = l.VALUE_STRING;
                this.f16120h = lVar6;
                return lVar6;
            }
            if (iI1 == 45) {
                l lVarS1 = S0();
                this.f16120h = lVarS1;
                return lVarS1;
            }
            if (iI1 == 91) {
                this.f16130r = this.f16130r.f(i25, i26);
                l lVar7 = l.START_ARRAY;
                this.f16120h = lVar7;
                return lVar7;
            }
            if (iI1 == 102) {
                L0();
                l lVar8 = l.VALUE_FALSE;
                this.f16120h = lVar8;
                return lVar8;
            }
            if (iI1 == 110) {
                M0();
                l lVar9 = l.VALUE_NULL;
                this.f16120h = lVar9;
                return lVar9;
            }
            if (iI1 == 116) {
                P0();
                l lVar10 = l.VALUE_TRUE;
                this.f16120h = lVar10;
                return lVar10;
            }
            if (iI1 == 123) {
                this.f16130r = this.f16130r.g(i25, i26);
                l lVar11 = l.START_OBJECT;
                this.f16120h = lVar11;
                return lVar11;
            }
            switch (iI1) {
                case 48:
                case 49:
                case 50:
                case 51:
                case 52:
                case 53:
                case 54:
                case 55:
                case 56:
                case 57:
                    l lVarU0 = U0(iI1);
                    this.f16120h = lVarU0;
                    return lVarU0;
                default:
                    l lVarI0 = I0(iI1);
                    this.f16120h = lVarI0;
                    return lVarI0;
            }
        }
        int i27 = this.f16123k;
        int[] iArr = f18082a0;
        if (iI1 != 34) {
            o5.b bVar2 = this.L;
            if (iI1 != 39 || (V & i22) == 0) {
                if ((W & i22) == 0) {
                    p0((char) B0(iI1), "was expecting double-quote to start field name");
                    throw null;
                }
                int[] iArr2 = m5.b.f17442f;
                if (iArr2[iI1] != 0) {
                    p0(iI1, "was expecting either valid name character (for unquoted name) or double-quote (for quoted) to start field name");
                    throw null;
                }
                int[] iArrU0 = this.M;
                int i28 = 0;
                int i29 = 0;
                int i30 = 0;
                while (true) {
                    if (i28 < 4) {
                        i28++;
                        i30 = iI1 | (i30 << 8);
                    } else {
                        if (i29 >= iArrU0.length) {
                            iArrU0 = k5.b.u0(iArrU0, iArrU0.length);
                            this.M = iArrU0;
                        }
                        iArrU0[i29] = i30;
                        i30 = iI1;
                        i29++;
                        i28 = 1;
                    }
                    if (this.f16123k >= this.f16124l && !J0()) {
                        l lVar12 = l.NOT_AVAILABLE;
                        m0(" in field name");
                        throw null;
                    }
                    byte[] bArr5 = this.P;
                    int i31 = this.f16123k;
                    iI1 = bArr5[i31] & 255;
                    if (iArr2[iI1] != 0) {
                        if (i28 > 0) {
                            if (i29 >= iArrU0.length) {
                                int[] iArrU1 = k5.b.u0(iArrU0, iArrU0.length);
                                this.M = iArrU1;
                                iArrU0 = iArrU1;
                            }
                            iArrU0[i29] = i30;
                            i29++;
                        }
                        strR1 = bVar2.j(iArrU0, i29);
                        if (strR1 == null) {
                            strL1 = l1(i29, i28, iArrU0);
                            strS1 = strL1;
                            z2 = false;
                            i6 = 45;
                            i10 = 91;
                        }
                        i6 = 45;
                        i10 = 91;
                        strS1 = strR1;
                    } else {
                        this.f16123k = i31 + 1;
                    }
                }
            } else {
                if (i27 >= this.f16124l && !J0()) {
                    l lVar13 = l.NOT_AVAILABLE;
                    m0(": was expecting closing ''' for field name");
                    throw null;
                }
                byte[] bArr6 = this.P;
                int i32 = this.f16123k;
                this.f16123k = i32 + 1;
                int iC0 = bArr6[i32] & 255;
                if (iC0 != 39) {
                    int[] iArrU2 = this.M;
                    int i33 = 0;
                    int i34 = 0;
                    int i35 = 0;
                    for (int i36 = 39; iC0 != i36; i36 = 39) {
                        if (iArr[iC0] != 0 && iC0 != 34) {
                            if (iC0 != 92) {
                                r0(iC0, FlagManager.EXTRA_NAME);
                            } else {
                                iC0 = C0();
                            }
                            if (iC0 > 127) {
                                if (i33 >= 4) {
                                    if (i34 >= iArrU2.length) {
                                        iArrU2 = k5.b.u0(iArrU2, iArrU2.length);
                                        this.M = iArrU2;
                                    }
                                    iArrU2[i34] = i35;
                                    i34++;
                                    i33 = 0;
                                    i35 = 0;
                                }
                                int i37 = i35 << 8;
                                if (iC0 < 2048) {
                                    i11 = i37 | (iC0 >> 6) | 192;
                                    i33++;
                                } else {
                                    int i38 = i37 | (iC0 >> 12) | 224;
                                    int i39 = i33 + 1;
                                    if (i39 >= 4) {
                                        if (i34 >= iArrU2.length) {
                                            iArrU2 = k5.b.u0(iArrU2, iArrU2.length);
                                            this.M = iArrU2;
                                        }
                                        iArrU2[i34] = i38;
                                        i34++;
                                        i38 = 0;
                                        i39 = 0;
                                    }
                                    i11 = (i38 << 8) | ((iC0 >> 6) & 63) | 128;
                                    i33 = i39 + 1;
                                }
                                i35 = i11;
                                iC0 = (iC0 & 63) | 128;
                            }
                        }
                        if (i33 < 4) {
                            i33++;
                            i35 = iC0 | (i35 << 8);
                        } else {
                            if (i34 >= iArrU2.length) {
                                iArrU2 = k5.b.u0(iArrU2, iArrU2.length);
                                this.M = iArrU2;
                            }
                            iArrU2[i34] = i35;
                            i35 = iC0;
                            i34++;
                            i33 = 1;
                        }
                        if (this.f16123k >= this.f16124l && !J0()) {
                            l lVar14 = l.NOT_AVAILABLE;
                            m0(" in field name");
                            throw null;
                        }
                        byte[] bArr7 = this.P;
                        int i40 = this.f16123k;
                        this.f16123k = i40 + 1;
                        iC0 = bArr7[i40] & 255;
                    }
                    if (i33 > 0) {
                        if (i34 >= iArrU2.length) {
                            int[] iArrU3 = k5.b.u0(iArrU2, iArrU2.length);
                            this.M = iArrU3;
                            iArrU2 = iArrU3;
                        }
                        iArrU2[i34] = Q0(i35, i33);
                        i34++;
                    }
                    strR1 = bVar2.j(iArrU2, i34);
                    if (strR1 == null) {
                        strL1 = l1(i34, i33, iArrU2);
                        strS1 = strL1;
                        z2 = false;
                        i6 = 45;
                        i10 = 91;
                    }
                    i6 = 45;
                    i10 = 91;
                    strS1 = strR1;
                }
                i6 = 45;
                i10 = 91;
                strR1 = "";
                strS1 = strR1;
            }
            z2 = false;
        } else {
            int i41 = i27 + 13;
            int i42 = this.f16124l;
            if (i41 <= i42) {
                i6 = 45;
                i10 = 91;
                byte[] bArr8 = this.P;
                int i43 = i27 + 1;
                this.f16123k = i43;
                int i44 = bArr8[i27] & 255;
                if (iArr[i44] == 0) {
                    int i45 = i43 + 1;
                    this.f16123k = i45;
                    int i46 = bArr8[i43] & 255;
                    if (iArr[i46] == 0) {
                        int i47 = (i44 << 8) | i46;
                        int i48 = i45 + 1;
                        this.f16123k = i48;
                        int i49 = bArr8[i45] & 255;
                        if (iArr[i49] == 0) {
                            int i50 = (i47 << 8) | i49;
                            int i51 = i48 + 1;
                            this.f16123k = i51;
                            int i52 = bArr8[i48] & 255;
                            if (iArr[i52] == 0) {
                                int i53 = (i50 << 8) | i52;
                                int i54 = i51 + 1;
                                this.f16123k = i54;
                                int i55 = bArr8[i51] & 255;
                                if (iArr[i55] == 0) {
                                    int i56 = i54 + 1;
                                    this.f16123k = i56;
                                    int i57 = bArr8[i54] & 255;
                                    if (iArr[i57] == 0) {
                                        int i58 = i57 | (i55 << 8);
                                        int i59 = i56 + 1;
                                        this.f16123k = i59;
                                        int i60 = bArr8[i56] & 255;
                                        if (iArr[i60] == 0) {
                                            int i61 = (i58 << 8) | i60;
                                            int i62 = i59 + 1;
                                            this.f16123k = i62;
                                            int i63 = bArr8[i59] & 255;
                                            if (iArr[i63] == 0) {
                                                int i64 = (i61 << 8) | i63;
                                                int i65 = i62 + 1;
                                                this.f16123k = i65;
                                                int i66 = bArr8[i62] & 255;
                                                if (iArr[i66] == 0) {
                                                    int i67 = i65 + 1;
                                                    this.f16123k = i67;
                                                    int i68 = bArr8[i65] & 255;
                                                    if (iArr[i68] == 0) {
                                                        int i69 = (i66 << 8) | i68;
                                                        int i70 = i67 + 1;
                                                        this.f16123k = i70;
                                                        int i71 = bArr8[i67] & 255;
                                                        if (iArr[i71] == 0) {
                                                            int i72 = (i69 << 8) | i71;
                                                            int i73 = i70 + 1;
                                                            this.f16123k = i73;
                                                            int i74 = bArr8[i70] & 255;
                                                            if (iArr[i74] == 0) {
                                                                int i75 = (i72 << 8) | i74;
                                                                this.f16123k = i73 + 1;
                                                                int i76 = bArr8[i73] & 255;
                                                                if (iArr[i76] == 0) {
                                                                    int[] iArr3 = this.M;
                                                                    iArr3[0] = i53;
                                                                    iArr3[1] = i64;
                                                                    iArr3[2] = i75;
                                                                    int i77 = i76;
                                                                    int i78 = 3;
                                                                    while (true) {
                                                                        int i79 = this.f16123k;
                                                                        if (i79 + 4 > this.f16124l) {
                                                                            strR1 = r1(i78, 0, i77, 0, this.M);
                                                                            break;
                                                                        }
                                                                        int i80 = i79 + 1;
                                                                        this.f16123k = i80;
                                                                        int i81 = bArr8[i79] & 255;
                                                                        if (iArr[i81] != 0) {
                                                                            if (i81 != 34) {
                                                                                strR1 = r1(i78, i77, i81, 1, this.M);
                                                                                break;
                                                                            }
                                                                            strR1 = p1(i78, i77, 1, this.M);
                                                                            break;
                                                                        }
                                                                        int i82 = (i77 << 8) | i81;
                                                                        int i83 = i80 + 1;
                                                                        this.f16123k = i83;
                                                                        int i84 = bArr8[i80] & 255;
                                                                        if (iArr[i84] != 0) {
                                                                            if (i84 != 34) {
                                                                                strR1 = r1(i78, i82, i84, 2, this.M);
                                                                                break;
                                                                            }
                                                                            strR1 = p1(i78, i82, 2, this.M);
                                                                            break;
                                                                        }
                                                                        int i85 = (i82 << 8) | i84;
                                                                        int i86 = i83 + 1;
                                                                        this.f16123k = i86;
                                                                        int i87 = bArr8[i83] & 255;
                                                                        if (iArr[i87] != 0) {
                                                                            if (i87 != 34) {
                                                                                strR1 = r1(i78, i85, i87, 3, this.M);
                                                                                break;
                                                                            }
                                                                            strR1 = p1(i78, i85, 3, this.M);
                                                                            break;
                                                                        }
                                                                        int i88 = (i85 << 8) | i87;
                                                                        this.f16123k = i86 + 1;
                                                                        i77 = bArr8[i86] & 255;
                                                                        if (iArr[i77] != 0) {
                                                                            if (i77 != 34) {
                                                                                strR1 = r1(i78, i88, i77, 4, this.M);
                                                                                break;
                                                                            }
                                                                            strR1 = p1(i78, i88, 4, this.M);
                                                                            break;
                                                                        }
                                                                        int[] iArr4 = this.M;
                                                                        if (i78 >= iArr4.length) {
                                                                            this.M = k5.b.u0(iArr4, i78);
                                                                        }
                                                                        this.M[i78] = i88;
                                                                        i78++;
                                                                    }
                                                                } else {
                                                                    strR1 = i76 == 34 ? o1(i53, i64, i75, 4) : u1(i53, i64, i75, i76, 4);
                                                                }
                                                            } else {
                                                                strR1 = i74 == 34 ? o1(i53, i64, i72, 3) : u1(i53, i64, i72, i74, 3);
                                                            }
                                                        } else {
                                                            strR1 = i71 == 34 ? o1(i53, i64, i69, 2) : u1(i53, i64, i69, i71, 2);
                                                        }
                                                    } else {
                                                        strR1 = i68 == 34 ? o1(i53, i64, i66, 1) : u1(i53, i64, i66, i68, 1);
                                                    }
                                                } else {
                                                    strR1 = i66 == 34 ? n1(i53, i64, 4) : t1(i53, i64, i66, 4);
                                                }
                                            } else {
                                                strR1 = i63 == 34 ? n1(i53, i61, 3) : t1(i53, i61, i63, 3);
                                            }
                                        } else {
                                            strR1 = i60 == 34 ? n1(i53, i58, 2) : t1(i53, i58, i60, 2);
                                        }
                                    } else {
                                        strR1 = i57 == 34 ? n1(i53, i55, 1) : t1(i53, i55, i57, 1);
                                    }
                                } else {
                                    strS1 = i55 == 34 ? m1(i53, 4) : s1(i53, i55, 4);
                                }
                            } else {
                                strS1 = i52 == 34 ? m1(i50, 3) : s1(i50, i52, 3);
                            }
                        } else {
                            strS1 = i49 == 34 ? m1(i47, 2) : s1(i47, i49, 2);
                        }
                    } else {
                        strS1 = i46 == 34 ? m1(i44, 1) : s1(i44, i46, 1);
                    }
                    z2 = false;
                } else if (i44 == 34) {
                    strR1 = "";
                } else {
                    z2 = false;
                    strS1 = s1(0, i44, 0);
                }
            } else {
                if (i27 >= i42 && !J0()) {
                    l lVar15 = l.NOT_AVAILABLE;
                    m0(": was expecting closing '\"' for name");
                    throw null;
                }
                byte[] bArr9 = this.P;
                int i89 = this.f16123k;
                this.f16123k = i89 + 1;
                int i90 = bArr9[i89] & 255;
                if (i90 == 34) {
                    i6 = 45;
                    i10 = 91;
                    strR1 = "";
                } else {
                    i6 = 45;
                    i10 = 91;
                    strR1 = r1(0, 0, i90, 0, this.M);
                }
            }
            strS1 = strR1;
            z2 = false;
        }
        this.f16130r.h(strS1);
        this.f16120h = l.FIELD_NAME;
        int i91 = this.f16123k;
        if (i91 + 4 >= this.f16124l) {
            iB1 = b1(z2);
        } else {
            byte[] bArr10 = this.P;
            byte b10 = bArr10[i91];
            if (b10 == 58) {
                int i92 = i91 + 1;
                this.f16123k = i92;
                b3 = bArr10[i92];
                if (b3 > 32) {
                    if (b3 == 47 || b3 == 35) {
                        iB1 = b1(true);
                    } else {
                        this.f16123k = i92 + 1;
                        iB1 = b3;
                    }
                } else if (b3 == 32 || b3 == 9) {
                    int i93 = i92 + 1;
                    this.f16123k = i93;
                    iB1 = bArr10[i93];
                    if (iB1 <= 32 || iB1 == 47 || iB1 == 35) {
                        iB1 = b1(true);
                    } else {
                        this.f16123k = i93 + 1;
                    }
                } else {
                    iB1 = b1(true);
                }
            } else {
                if (b10 == 32 || b10 == 9) {
                    int i94 = i91 + 1;
                    this.f16123k = i94;
                    b10 = bArr10[i94];
                }
                if (b10 == 58) {
                    int i95 = this.f16123k + 1;
                    this.f16123k = i95;
                    b3 = bArr10[i95];
                    if (b3 > 32) {
                        if (b3 == 47 || b3 == 35) {
                            iB1 = b1(true);
                        } else {
                            this.f16123k = i95 + 1;
                            iB1 = b3;
                        }
                    } else if (b3 == 32 || b3 == 9) {
                        int i96 = i95 + 1;
                        this.f16123k = i96;
                        iB1 = bArr10[i96];
                        if (iB1 <= 32 || iB1 == 47 || iB1 == 35) {
                            iB1 = b1(true);
                        } else {
                            this.f16123k = i96 + 1;
                        }
                    } else {
                        iB1 = b1(true);
                    }
                } else {
                    iB1 = b1(false);
                }
            }
        }
        this.f16128p = this.f16126n;
        this.f16129q = this.f16123k - this.f16127o;
        if (iB1 == 34) {
            this.N = true;
            this.f16131s = l.VALUE_STRING;
            return this.f16120h;
        }
        if (iB1 == i6) {
            lVarS0 = S0();
        } else if (iB1 == i10) {
            lVarS0 = l.START_ARRAY;
        } else if (iB1 == 102) {
            L0();
            lVarS0 = l.VALUE_FALSE;
        } else if (iB1 == 110) {
            M0();
            lVarS0 = l.VALUE_NULL;
        } else if (iB1 == 116) {
            P0();
            lVarS0 = l.VALUE_TRUE;
        } else if (iB1 != 123) {
            switch (iB1) {
                case 48:
                case 49:
                case 50:
                case 51:
                case 52:
                case 53:
                case 54:
                case 55:
                case 56:
                case 57:
                    lVarS0 = U0(iB1);
                    break;
                default:
                    lVarS0 = I0(iB1);
                    break;
            }
        } else {
            lVarS0 = l.START_OBJECT;
        }
        this.f16131s = lVarS0;
        return this.f16120h;
    }

    public final int b1(boolean z2) throws j5.g {
        boolean z3;
        while (true) {
            if (this.f16123k >= this.f16124l && !J0()) {
                m0(" within/between " + this.f16130r.e() + " entries");
                throw null;
            }
            byte[] bArr = this.P;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            int i11 = bArr[i6] & 255;
            if (i11 > 32) {
                if (i11 == 47) {
                    c1();
                } else {
                    if (i11 == 35) {
                        if ((this.f14835e & Y) == 0) {
                            z3 = false;
                        } else {
                            d1();
                            z3 = true;
                        }
                        if (z3) {
                            continue;
                        }
                    }
                    if (z2) {
                        return i11;
                    }
                    if (i11 != 58) {
                        p0(i11, "was expecting a colon to separate field name and value");
                        throw null;
                    }
                    z2 = true;
                }
            } else if (i11 == 32) {
                continue;
            } else if (i11 == 10) {
                this.f16126n++;
                this.f16127o = i10;
            } else if (i11 == 13) {
                a1();
            } else if (i11 != 9) {
                q0(i11);
                throw null;
            }
        }
    }

    @Override // k5.b
    public final void c0() throws IOException {
        if (this.O != null) {
            if (this.f16121i.f17448c || a0(h.AUTO_CLOSE_SOURCE)) {
                this.O.close();
            }
            this.O = null;
        }
    }

    public final void c1() throws j5.g {
        if ((this.f14835e & X) == 0) {
            p0(47, "maybe a (non-standard) comment? (not recognized as one since Feature 'ALLOW_COMMENTS' not enabled for parser)");
            throw null;
        }
        if (this.f16123k >= this.f16124l && !J0()) {
            m0(" in a comment");
            throw null;
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        this.f16123k = i6 + 1;
        int i10 = bArr[i6] & 255;
        if (i10 == 47) {
            d1();
            return;
        }
        if (i10 != 42) {
            p0(i10, "was expecting either '*' or '/' for a comment");
            throw null;
        }
        int[] iArr = m5.b.f17443g;
        while (true) {
            if (this.f16123k >= this.f16124l && !J0()) {
                break;
            }
            byte[] bArr2 = this.P;
            int i11 = this.f16123k;
            int i12 = i11 + 1;
            this.f16123k = i12;
            int i13 = bArr2[i11] & 255;
            int i14 = iArr[i13];
            if (i14 != 0) {
                if (i14 == 2) {
                    e1();
                } else if (i14 == 3) {
                    f1();
                } else if (i14 == 4) {
                    g1();
                } else if (i14 == 10) {
                    this.f16126n++;
                    this.f16127o = i12;
                } else if (i14 == 13) {
                    a1();
                } else {
                    if (i14 != 42) {
                        V0(i13);
                        throw null;
                    }
                    if (i12 >= this.f16124l && !J0()) {
                        break;
                    }
                    byte[] bArr3 = this.P;
                    int i15 = this.f16123k;
                    if (bArr3[i15] == 47) {
                        this.f16123k = i15 + 1;
                        return;
                    }
                }
            }
        }
        m0(" in a comment");
        throw null;
    }

    public final void d1() throws j5.g {
        int[] iArr = m5.b.f17443g;
        while (true) {
            if (this.f16123k >= this.f16124l && !J0()) {
                return;
            }
            byte[] bArr = this.P;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            int i11 = bArr[i6] & 255;
            int i12 = iArr[i11];
            if (i12 != 0) {
                if (i12 == 2) {
                    e1();
                } else if (i12 == 3) {
                    f1();
                } else if (i12 == 4) {
                    g1();
                } else if (i12 == 10) {
                    this.f16126n++;
                    this.f16127o = i10;
                    return;
                } else if (i12 == 13) {
                    a1();
                    return;
                } else if (i12 != 42 && i12 < 0) {
                    V0(i11);
                    throw null;
                }
            }
        }
    }

    public final void e1() throws j5.g {
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        int i10 = i6 + 1;
        this.f16123k = i10;
        byte b3 = bArr[i6];
        if ((b3 & 192) == 128) {
            return;
        }
        Y0(b3 & 255, i10);
        throw null;
    }

    public final void f1() throws j5.g {
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        int i10 = i6 + 1;
        this.f16123k = i10;
        byte b3 = bArr[i6];
        if ((b3 & 192) != 128) {
            Y0(b3 & 255, i10);
            throw null;
        }
        if (i10 >= this.f16124l) {
            K0();
        }
        byte[] bArr2 = this.P;
        int i11 = this.f16123k;
        int i12 = i11 + 1;
        this.f16123k = i12;
        byte b10 = bArr2[i11];
        if ((b10 & 192) == 128) {
            return;
        }
        Y0(b10 & 255, i12);
        throw null;
    }

    public final void g1() throws j5.g {
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        int i10 = i6 + 1;
        this.f16123k = i10;
        byte b3 = bArr[i6];
        if ((b3 & 192) != 128) {
            Y0(b3 & 255, i10);
            throw null;
        }
        if (i10 >= this.f16124l) {
            K0();
        }
        byte[] bArr2 = this.P;
        int i11 = this.f16123k;
        int i12 = i11 + 1;
        this.f16123k = i12;
        byte b10 = bArr2[i11];
        if ((b10 & 192) != 128) {
            Y0(b10 & 255, i12);
            throw null;
        }
        if (i12 >= this.f16124l) {
            K0();
        }
        byte[] bArr3 = this.P;
        int i13 = this.f16123k;
        int i14 = i13 + 1;
        this.f16123k = i14;
        byte b11 = bArr3[i13];
        if ((b11 & 192) == 128) {
            return;
        }
        Y0(b11 & 255, i14);
        throw null;
    }

    public final int h1() throws j5.g {
        while (true) {
            if (this.f16123k >= this.f16124l && !J0()) {
                throw new j5.g(this, "Unexpected end-of-input within/between " + this.f16130r.e() + " entries");
            }
            byte[] bArr = this.P;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            int i11 = bArr[i6] & 255;
            boolean z2 = true;
            if (i11 > 32) {
                if (i11 != 47) {
                    if (i11 == 35) {
                        if ((this.f14835e & Y) == 0) {
                            z2 = false;
                        } else {
                            d1();
                        }
                        if (z2) {
                        }
                    }
                    return i11;
                }
                c1();
            } else if (i11 == 32) {
                continue;
            } else if (i11 == 10) {
                this.f16126n++;
                this.f16127o = i10;
            } else if (i11 == 13) {
                a1();
            } else if (i11 != 9) {
                q0(i11);
                throw null;
            }
        }
    }

    public final int i1() throws j5.g {
        while (true) {
            if (this.f16123k >= this.f16124l && !J0()) {
                f0();
                return -1;
            }
            byte[] bArr = this.P;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            int i11 = bArr[i6] & 255;
            boolean z2 = true;
            if (i11 > 32) {
                if (i11 != 47) {
                    if (i11 == 35) {
                        if ((this.f14835e & Y) == 0) {
                            z2 = false;
                        } else {
                            d1();
                        }
                        if (z2) {
                        }
                    }
                    return i11;
                }
                c1();
            } else if (i11 == 32) {
                continue;
            } else if (i11 == 10) {
                this.f16126n++;
                this.f16127o = i10;
            } else if (i11 == 13) {
                a1();
            } else if (i11 != 9) {
                q0(i11);
                throw null;
            }
        }
    }

    public final int j1() throws j5.g {
        if (this.f16123k >= this.f16124l && !J0()) {
            return 48;
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        int i10 = bArr[i6] & 255;
        if (i10 < 48 || i10 > 57) {
            return 48;
        }
        if ((this.f14835e & S) == 0) {
            l0("Invalid numeric value: Leading zeroes not allowed");
            throw null;
        }
        this.f16123k = i6 + 1;
        if (i10 == 48) {
            do {
                if (this.f16123k >= this.f16124l && !J0()) {
                    break;
                }
                byte[] bArr2 = this.P;
                int i11 = this.f16123k;
                i10 = bArr2[i11] & 255;
                if (i10 < 48 || i10 > 57) {
                    return 48;
                }
                this.f16123k = i11 + 1;
            } while (i10 == 48);
        }
        return i10;
    }

    @Override // k5.b
    public final void k0() {
        byte[] bArr;
        super.k0();
        o5.b bVar = this.L;
        o5.b bVar2 = bVar.f18560a;
        if (bVar2 != null && (!bVar.f18574o)) {
            o5.a aVar = new o5.a(bVar);
            AtomicReference atomicReference = bVar2.f18561b;
            o5.a aVar2 = (o5.a) atomicReference.get();
            int i6 = aVar2.f18554b;
            int i10 = aVar.f18554b;
            if (i10 != i6) {
                if (i10 > 6000) {
                    aVar = new o5.a(64, 4, new int[AppTransitionParams.TransitionParams.FLAG_ALPHA], new String[128], 448, AppTransitionParams.TransitionParams.FLAG_ALPHA);
                }
                atomicReference.compareAndSet(aVar2, aVar);
            }
            bVar.f18574o = true;
        }
        if (!this.Q || (bArr = this.P) == null) {
            return;
        }
        this.P = k5.b.C;
        this.f16121i.b(bArr);
    }

    public final void k1(int i6) throws j5.g {
        int i10 = this.f16123k + 1;
        this.f16123k = i10;
        if (i6 != 9) {
            if (i6 == 10) {
                this.f16126n++;
                this.f16127o = i10;
            } else if (i6 == 13) {
                a1();
            } else {
                if (i6 == 32) {
                    return;
                }
                p0(i6, "Expected space separating root-level values");
                throw null;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:40:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:42:0x00be  */
    /* JADX WARN: Code duplicated, block: B:44:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:47:0x00e5  */
    public final String l1(int i6, int i10, int[] iArr) throws j5.g {
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int length;
        int i16;
        int i17 = ((i6 << 2) - 4) + i10;
        int i18 = 3;
        if (i10 < 4) {
            int i19 = i6 - 1;
            i11 = iArr[i19];
            iArr[i19] = i11 << ((4 - i10) << 3);
        } else {
            i11 = 0;
        }
        p5.g gVar = this.f16132t;
        char[] cArrF = gVar.f();
        int i20 = 0;
        int i21 = 0;
        while (i20 < i17) {
            int i22 = (iArr[i20 >> 2] >> ((3 - (i20 & 3)) << i18)) & ScoverState.TYPE_NFC_SMART_COVER;
            i20++;
            if (i22 > 127) {
                if ((i22 & 224) == 192) {
                    i13 = i22 & 31;
                    i14 = 1;
                } else if ((i22 & 240) == 224) {
                    i13 = i22 & 15;
                    i14 = 2;
                } else {
                    if ((i22 & 248) != 240) {
                        W0(i22);
                        throw null;
                    }
                    i13 = i22 & 7;
                    i14 = i18;
                }
                if (i20 + i14 > i17) {
                    l lVar = l.NOT_AVAILABLE;
                    m0(" in field name");
                    throw null;
                }
                int i23 = iArr[i20 >> 2] >> ((3 - (i20 & 3)) << 3);
                i20++;
                if ((i23 & 192) != 128) {
                    X0(i23);
                    throw null;
                }
                int i24 = (i13 << 6) | (i23 & 63);
                if (i14 > 1) {
                    int i25 = iArr[i20 >> 2] >> ((3 - (i20 & 3)) << 3);
                    i20++;
                    if ((i25 & 192) != 128) {
                        X0(i25);
                        throw null;
                    }
                    i24 = (i24 << 6) | (i25 & 63);
                    i15 = 2;
                    if (i14 > 2) {
                        i12 = 3;
                        int i26 = iArr[i20 >> 2] >> ((3 - (i20 & 3)) << 3);
                        i20++;
                        if ((i26 & 192) != 128) {
                            X0(i26 & ScoverState.TYPE_NFC_SMART_COVER);
                            throw null;
                        }
                        i24 = (i24 << 6) | (i26 & 63);
                    } else {
                        i12 = 3;
                    }
                    if (i14 > i15) {
                        int i27 = i24 - AppTransitionParams.TransitionParams.FLAG_WIDGET;
                        if (i21 >= cArrF.length) {
                            char[] cArr = gVar.f19723h;
                            length = cArr.length;
                            i16 = (length >> 1) + length;
                            if (i16 > 65536) {
                                i16 = (length >> 2) + length;
                            }
                            char[] cArrCopyOf = Arrays.copyOf(cArr, i16);
                            gVar.f19723h = cArrCopyOf;
                            cArrF = cArrCopyOf;
                        }
                        cArrF[i21] = (char) ((i27 >> 10) + 55296);
                        i22 = (i27 & 1023) | 56320;
                        i21++;
                    } else {
                        i22 = i24;
                    }
                } else {
                    i12 = 3;
                }
                i15 = 2;
                if (i14 > i15) {
                    int i28 = i24 - AppTransitionParams.TransitionParams.FLAG_WIDGET;
                    if (i21 >= cArrF.length) {
                        char[] cArr2 = gVar.f19723h;
                        length = cArr2.length;
                        i16 = (length >> 1) + length;
                        if (i16 > 65536) {
                            i16 = (length >> 2) + length;
                        }
                        char[] cArrCopyOf2 = Arrays.copyOf(cArr2, i16);
                        gVar.f19723h = cArrCopyOf2;
                        cArrF = cArrCopyOf2;
                    }
                    cArrF[i21] = (char) ((i28 >> 10) + 55296);
                    i22 = (i28 & 1023) | 56320;
                    i21++;
                } else {
                    i22 = i24;
                }
            } else {
                i12 = i18;
            }
            if (i21 >= cArrF.length) {
                char[] cArr3 = gVar.f19723h;
                int length2 = cArr3.length;
                int i29 = (length2 >> 1) + length2;
                if (i29 > 65536) {
                    i29 = (length2 >> 2) + length2;
                }
                char[] cArrCopyOf3 = Arrays.copyOf(cArr3, i29);
                gVar.f19723h = cArrCopyOf3;
                cArrF = cArrCopyOf3;
            }
            cArrF[i21] = (char) i22;
            i21++;
            i18 = i12;
        }
        String str = new String(cArrF, 0, i21);
        if (i10 < 4) {
            iArr[i6 - 1] = i11;
        }
        return this.L.e(str, iArr, i6);
    }

    public final String m1(int i6, int i10) {
        int iQ0 = Q0(i6, i10);
        String strG = this.L.g(iQ0);
        if (strG != null) {
            return strG;
        }
        int[] iArr = this.M;
        iArr[0] = iQ0;
        return l1(1, i10, iArr);
    }

    public final String n1(int i6, int i10, int i11) {
        int iQ0 = Q0(i10, i11);
        String strH = this.L.h(i6, iQ0);
        if (strH != null) {
            return strH;
        }
        int[] iArr = this.M;
        iArr[0] = i6;
        iArr[1] = iQ0;
        return l1(2, i11, iArr);
    }

    public final String o1(int i6, int i10, int i11, int i12) {
        int iQ0 = Q0(i11, i12);
        String strI = this.L.i(i6, i10, iQ0);
        if (strI != null) {
            return strI;
        }
        int[] iArr = this.M;
        iArr[0] = i6;
        iArr[1] = i10;
        iArr[2] = Q0(iQ0, i12);
        return l1(3, i12, iArr);
    }

    public final String p1(int i6, int i10, int i11, int[] iArr) {
        if (i6 >= iArr.length) {
            iArr = k5.b.u0(iArr, iArr.length);
            this.M = iArr;
        }
        int i12 = i6 + 1;
        iArr[i6] = Q0(i10, i11);
        String strJ = this.L.j(iArr, i12);
        return strJ == null ? l1(i12, i11, iArr) : strJ;
    }

    public final int q1() throws m5.d {
        if (this.f16123k >= this.f16124l) {
            K0();
        }
        byte[] bArr = this.P;
        int i6 = this.f16123k;
        this.f16123k = i6 + 1;
        return bArr[i6] & 255;
    }

    public final String r1(int i6, int i10, int i11, int i12, int[] iArr) throws j5.g {
        while (true) {
            if (f18082a0[i11] != 0) {
                if (i11 == 34) {
                    if (i12 > 0) {
                        if (i6 >= iArr.length) {
                            int[] iArrU0 = k5.b.u0(iArr, iArr.length);
                            this.M = iArrU0;
                            iArr = iArrU0;
                        }
                        iArr[i6] = Q0(i10, i12);
                        i6++;
                    }
                    String strJ = this.L.j(iArr, i6);
                    return strJ == null ? l1(i6, i12, iArr) : strJ;
                }
                if (i11 != 92) {
                    r0(i11, FlagManager.EXTRA_NAME);
                } else {
                    i11 = C0();
                }
                if (i11 > 127) {
                    int i13 = 0;
                    if (i12 >= 4) {
                        if (i6 >= iArr.length) {
                            int[] iArrU1 = k5.b.u0(iArr, iArr.length);
                            this.M = iArrU1;
                            iArr = iArrU1;
                        }
                        iArr[i6] = i10;
                        i6++;
                        i10 = 0;
                        i12 = 0;
                    }
                    int i14 = i10 << 8;
                    if (i11 < 2048) {
                        i10 = i14 | (i11 >> 6) | 192;
                        i12++;
                    } else {
                        int i15 = i14 | (i11 >> 12) | 224;
                        int i16 = i12 + 1;
                        if (i16 >= 4) {
                            if (i6 >= iArr.length) {
                                int[] iArrU2 = k5.b.u0(iArr, iArr.length);
                                this.M = iArrU2;
                                iArr = iArrU2;
                            }
                            iArr[i6] = i15;
                            i6++;
                            i16 = 0;
                        } else {
                            i13 = i15;
                        }
                        i10 = (i13 << 8) | ((i11 >> 6) & 63) | 128;
                        i12 = i16 + 1;
                    }
                    i11 = (i11 & 63) | 128;
                }
            }
            if (i12 < 4) {
                i12++;
                i10 = (i10 << 8) | i11;
            } else {
                if (i6 >= iArr.length) {
                    iArr = k5.b.u0(iArr, iArr.length);
                    this.M = iArr;
                }
                iArr[i6] = i10;
                i10 = i11;
                i6++;
                i12 = 1;
            }
            if (this.f16123k >= this.f16124l && !J0()) {
                l lVar = l.NOT_AVAILABLE;
                m0(" in field name");
                throw null;
            }
            byte[] bArr = this.P;
            int i17 = this.f16123k;
            this.f16123k = i17 + 1;
            i11 = bArr[i17] & 255;
        }
    }

    public final String s1(int i6, int i10, int i11) {
        return r1(0, i6, i10, i11, this.M);
    }

    public final String t1(int i6, int i10, int i11, int i12) {
        int[] iArr = this.M;
        iArr[0] = i6;
        return r1(1, i10, i11, i12, iArr);
    }

    public final String u1(int i6, int i10, int i11, int i12, int i13) {
        int[] iArr = this.M;
        iArr[0] = i6;
        iArr[1] = i10;
        return r1(2, i11, i12, i13, iArr);
    }
}
