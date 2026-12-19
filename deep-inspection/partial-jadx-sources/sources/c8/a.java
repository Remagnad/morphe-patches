package c8;

import android.support.v4.media.e;
import com.honeyspace.common.constants.ParserConstants;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.util.Arrays;
import java.util.Objects;
import u4.b1;

/* JADX INFO: loaded from: classes.dex */
public class a implements Closeable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Reader f4144e;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f4152o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f4153p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public String f4154q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int[] f4155r;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String[] f4157t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int[] f4158u;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f4145h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final char[] f4146i = new char[1024];

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f4147j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f4148k = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4149l = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f4150m = 0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f4151n = 0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f4156s = 0 + 1;

    static {
        b1.f23523h = new b1();
    }

    public a(Reader reader) {
        int[] iArr = new int[32];
        this.f4155r = iArr;
        iArr[0] = 6;
        this.f4157t = new String[32];
        this.f4158u = new int[32];
        Objects.requireNonNull(reader, "in == null");
        this.f4144e = reader;
    }

    public final void N() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 3) {
            s0(1);
            this.f4158u[this.f4156s - 1] = 0;
            this.f4151n = 0;
        } else {
            throw new IllegalStateException("Expected BEGIN_ARRAY but was " + e.F(r0()) + g0());
        }
    }

    public final void U() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 1) {
            s0(3);
            this.f4151n = 0;
        } else {
            throw new IllegalStateException("Expected BEGIN_OBJECT but was " + e.F(r0()) + g0());
        }
    }

    public final void Y() throws c {
        if (this.f4145h) {
            return;
        }
        y0("Use JsonReader.setLenient(true) to accept malformed JSON");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:107:0x015b  */
    /* JADX WARN: Code duplicated, block: B:109:0x0163  */
    /* JADX WARN: Code duplicated, block: B:114:0x0179 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:115:0x017a  */
    /* JADX WARN: Code duplicated, block: B:118:0x0189  */
    /* JADX WARN: Code duplicated, block: B:121:0x018e  */
    /* JADX WARN: Code duplicated, block: B:124:0x0198  */
    /* JADX WARN: Code duplicated, block: B:125:0x019e A[PHI: r2 r3
      0x019e: PHI (r2v43 int) = (r2v42 int), (r2v45 int) binds: [B:117:0x0187, B:124:0x0198] A[DONT_GENERATE, DONT_INLINE]
      0x019e: PHI (r3v12 int) = (r3v11 int), (r3v13 int) binds: [B:117:0x0187, B:124:0x0198] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:127:0x01a6  */
    /* JADX WARN: Code duplicated, block: B:129:0x01aa  */
    /* JADX WARN: Code duplicated, block: B:170:0x020d  */
    /* JADX WARN: Code duplicated, block: B:171:0x020f  */
    /* JADX WARN: Code duplicated, block: B:182:0x0230 A[DONT_INVERT, PHI: r1
      0x0230: PHI (r1v68 int) = (r1v67 int), (r1v71 int) binds: [B:169:0x020b, B:181:0x022f] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:183:0x0232  */
    /* JADX WARN: Code duplicated, block: B:197:0x0254  */
    /* JADX WARN: Code duplicated, block: B:199:0x025b  */
    /* JADX WARN: Code duplicated, block: B:202:0x0260  */
    /* JADX WARN: Code duplicated, block: B:209:0x0272 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:210:0x0273  */
    /* JADX WARN: Code duplicated, block: B:212:0x027d  */
    /* JADX WARN: Code duplicated, block: B:214:0x0285  */
    /* JADX WARN: Code duplicated, block: B:216:0x028c  */
    /* JADX WARN: Code duplicated, block: B:218:0x028f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:219:0x0291  */
    /* JADX WARN: Code duplicated, block: B:221:0x0295  */
    /* JADX WARN: Code duplicated, block: B:231:0x02b1  */
    /* JADX WARN: Code duplicated, block: B:233:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:275:0x026f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:276:0x026f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:277:0x020a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:284:0x0154 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x00e6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:68:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:72:0x00f0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:73:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:75:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:91:0x0123  */
    /* JADX WARN: Code duplicated, block: B:94:0x012f  */
    /* JADX WARN: Code duplicated, block: B:96:0x0136  */
    /* JADX WARN: Code duplicated, block: B:99:0x013f  */
    public final int Z() throws IOException {
        int iM0;
        int i6;
        int iM1;
        char c3;
        String str;
        String str2;
        int i10;
        int length;
        int i11;
        char c7;
        int i12;
        int i13;
        long j10;
        int i14;
        int i15;
        boolean z2;
        char c10;
        long j11;
        int i16;
        int i17;
        int i18;
        int i19;
        int[] iArr = this.f4155r;
        int i20 = this.f4156s;
        int i21 = iArr[i20 - 1];
        char[] cArr = this.f4146i;
        if (i21 == 1) {
            iArr[i20 - 1] = 2;
        } else {
            if (i21 != 2) {
                if (i21 == 3 || i21 == 5) {
                    iArr[i20 - 1] = 4;
                    if (i21 == 5 && (iM0 = m0(true)) != 44) {
                        if (iM0 != 59) {
                            if (iM0 == 125) {
                                this.f4151n = 2;
                                return 2;
                            }
                            y0("Unterminated object");
                            throw null;
                        }
                        Y();
                    }
                    int iM2 = m0(true);
                    if (iM2 == 34) {
                        this.f4151n = 13;
                        return 13;
                    }
                    if (iM2 == 39) {
                        Y();
                        this.f4151n = 12;
                        return 12;
                    }
                    if (iM2 == 125) {
                        if (i21 != 5) {
                            this.f4151n = 2;
                            return 2;
                        }
                        y0("Expected name");
                        throw null;
                    }
                    Y();
                    this.f4147j--;
                    if (f0((char) iM2)) {
                        this.f4151n = 14;
                        return 14;
                    }
                    y0("Expected name");
                    throw null;
                }
                if (i21 == 4) {
                    iArr[i20 - 1] = 5;
                    int iM3 = m0(true);
                    if (iM3 != 58) {
                        if (iM3 != 61) {
                            y0("Expected ':'");
                            throw null;
                        }
                        Y();
                        if (this.f4147j < this.f4148k || c0(1)) {
                            int i22 = this.f4147j;
                            if (cArr[i22] == '>') {
                                this.f4147j = i22 + 1;
                            }
                        }
                    }
                } else if (i21 == 6) {
                    if (this.f4145h) {
                        m0(true);
                        int i23 = this.f4147j - 1;
                        this.f4147j = i23;
                        if (i23 + 5 <= this.f4148k || c0(5)) {
                            int i24 = this.f4147j;
                            if (cArr[i24] == ')' && cArr[i24 + 1] == ']' && cArr[i24 + 2] == '}' && cArr[i24 + 3] == '\'' && cArr[i24 + 4] == '\n') {
                                this.f4147j = i24 + 5;
                            }
                        }
                    }
                    this.f4155r[this.f4156s - 1] = 7;
                    i6 = 0;
                } else if (i21 == 7) {
                    i6 = 0;
                    if (m0(false) == -1) {
                        this.f4151n = 17;
                        return 17;
                    }
                    Y();
                    this.f4147j--;
                } else {
                    i6 = 0;
                    if (i21 == 8) {
                        throw new IllegalStateException("JsonReader is closed");
                    }
                }
                iM1 = m0(true);
                if (iM1 != 34) {
                    this.f4151n = 9;
                    return 9;
                }
                if (iM1 != 39) {
                    Y();
                    this.f4151n = 8;
                    return 8;
                }
                if (iM1 != 44 && iM1 != 59) {
                    if (iM1 != 91) {
                        this.f4151n = 3;
                        return 3;
                    }
                    if (iM1 != 93) {
                        if (iM1 != 123) {
                            this.f4151n = 1;
                            return 1;
                        }
                        int i25 = this.f4147j - 1;
                        this.f4147j = i25;
                        c3 = cArr[i25];
                        if (c3 != 't' || c3 == 'T') {
                            str = ParserConstants.VALUE_TRUE;
                            str2 = "TRUE";
                            i10 = 5;
                        } else {
                            if (c3 != 'f' && c3 != 'F') {
                                if (c3 != 'n' && c3 != 'N') {
                                    i10 = i6;
                                    break;
                                }
                                str = "null";
                                str2 = "NULL";
                                i10 = 7;
                                if (i10 != 0) {
                                    return i10;
                                }
                                i12 = this.f4147j;
                                i13 = this.f4148k;
                                j10 = 0;
                                i14 = i6;
                                i15 = i14;
                                int i26 = i15;
                                z2 = true;
                                long j12 = 0;
                                while (true) {
                                    if (i12 + i15 != i13) {
                                        c10 = cArr[i12 + i15];
                                        if (c10 != '+') {
                                            if (c10 != 'E' || c10 == 'e') {
                                                j11 = j10;
                                                i16 = 6;
                                                if (i14 != 2 || i14 == 4) {
                                                    i14 = 5;
                                                }
                                            } else if (c10 == '-') {
                                                j11 = j10;
                                                i16 = 6;
                                                if (i14 == 0) {
                                                    i14 = 1;
                                                    i26 = 1;
                                                } else {
                                                    if (i14 != 5) {
                                                    }
                                                    i17 = i16;
                                                    i14 = i17;
                                                }
                                            } else if (c10 == '.') {
                                                j11 = j10;
                                                i16 = 6;
                                                if (i14 == 2) {
                                                    i17 = 3;
                                                    i14 = i17;
                                                }
                                            } else if (c10 >= '0' && c10 <= '9') {
                                                if (i14 == 1 || i14 == 0) {
                                                    i16 = 6;
                                                    j12 = -(c10 - '0');
                                                    i14 = 2;
                                                } else {
                                                    if (i14 == 2) {
                                                        if (j12 != j10) {
                                                            long j13 = (10 * j12) - ((long) (c10 - '0'));
                                                            z2 &= j12 > -922337203685477580L || (j12 == -922337203685477580L && j13 < j12);
                                                            j12 = j13;
                                                        }
                                                    } else if (i14 == 3) {
                                                        i14 = 4;
                                                    } else {
                                                        i16 = 6;
                                                        if (i14 == 5 || i14 == 6) {
                                                            i14 = 7;
                                                        }
                                                    }
                                                    i16 = 6;
                                                }
                                                j11 = 0;
                                            } else if (!f0(c10)) {
                                                i19 = 2;
                                                if (i14 != 2) {
                                                    if (i14 != i19 || i14 == 4 || i14 == 7) {
                                                        this.f4153p = i15;
                                                        i18 = 16;
                                                        this.f4151n = 16;
                                                    }
                                                } else if (z2 || ((j12 == Long.MIN_VALUE && i26 == 0) || (j12 == 0 && i26 != 0))) {
                                                    i19 = 2;
                                                    if (i14 != i19) {
                                                    }
                                                    this.f4153p = i15;
                                                    i18 = 16;
                                                    this.f4151n = 16;
                                                } else {
                                                    if (i26 == 0) {
                                                        j12 = -j12;
                                                    }
                                                    this.f4152o = j12;
                                                    this.f4147j += i15;
                                                    i18 = 15;
                                                    this.f4151n = 15;
                                                }
                                            }
                                            if (i18 != 0) {
                                                return i18;
                                            }
                                            if (f0(cArr[this.f4147j])) {
                                                y0("Expected value");
                                                throw null;
                                            }
                                            Y();
                                            this.f4151n = 10;
                                            return 10;
                                        }
                                        j11 = j10;
                                        i16 = 6;
                                        if (i14 != 5) {
                                        }
                                        i17 = i16;
                                        i14 = i17;
                                        i15++;
                                        j10 = j11;
                                    } else if (i15 != cArr.length) {
                                        if (c0(i15 + 1)) {
                                            int i27 = this.f4147j;
                                            i13 = this.f4148k;
                                            i12 = i27;
                                            c10 = cArr[i12 + i15];
                                            if (c10 != '+') {
                                                if (c10 != 'E') {
                                                    j11 = j10;
                                                    i16 = 6;
                                                    if (i14 != 2) {
                                                    }
                                                    i14 = 5;
                                                } else {
                                                    j11 = j10;
                                                    i16 = 6;
                                                    if (i14 != 2) {
                                                    }
                                                    i14 = 5;
                                                }
                                                if (i18 != 0) {
                                                    return i18;
                                                }
                                                if (f0(cArr[this.f4147j])) {
                                                    y0("Expected value");
                                                    throw null;
                                                }
                                                Y();
                                                this.f4151n = 10;
                                                return 10;
                                            }
                                            j11 = j10;
                                            i16 = 6;
                                            if (i14 != 5) {
                                            }
                                            i17 = i16;
                                            i14 = i17;
                                            i15++;
                                            j10 = j11;
                                        }
                                        i19 = 2;
                                        if (i14 != 2) {
                                            if (i14 != i19) {
                                            }
                                            this.f4153p = i15;
                                            i18 = 16;
                                            this.f4151n = 16;
                                        } else {
                                            if (z2) {
                                            }
                                            i19 = 2;
                                            if (i14 != i19) {
                                            }
                                            this.f4153p = i15;
                                            i18 = 16;
                                            this.f4151n = 16;
                                        }
                                        if (i18 != 0) {
                                            return i18;
                                        }
                                        if (f0(cArr[this.f4147j])) {
                                            y0("Expected value");
                                            throw null;
                                        }
                                        Y();
                                        this.f4151n = 10;
                                        return 10;
                                    }
                                    i18 = 0;
                                    if (i18 != 0) {
                                        return i18;
                                    }
                                    if (f0(cArr[this.f4147j])) {
                                        y0("Expected value");
                                        throw null;
                                    }
                                    Y();
                                    this.f4151n = 10;
                                    return 10;
                                }
                            }
                            str = "false";
                            str2 = "FALSE";
                            i10 = 6;
                        }
                        length = str.length();
                        i11 = 1;
                        while (true) {
                            if (i11 >= length) {
                                if ((this.f4147j + length < this.f4148k && !c0(length + 1)) || !f0(cArr[this.f4147j + length])) {
                                    this.f4147j += length;
                                    this.f4151n = i10;
                                    break;
                                }
                                break;
                            }
                            if ((this.f4147j + i11 >= this.f4148k || c0(i11 + 1)) && ((c7 = cArr[this.f4147j + i11]) == str.charAt(i11) || c7 == str2.charAt(i11))) {
                            }
                            i10 = i6;
                            break;
                        }
                        if (i10 != 0) {
                            return i10;
                        }
                        i12 = this.f4147j;
                        i13 = this.f4148k;
                        j10 = 0;
                        i14 = i6;
                        i15 = i14;
                        int i28 = i15;
                        z2 = true;
                        long j14 = 0;
                        while (true) {
                            if (i12 + i15 != i13) {
                                c10 = cArr[i12 + i15];
                                if (c10 != '+') {
                                    if (c10 != 'E') {
                                        j11 = j10;
                                        i16 = 6;
                                        if (i14 != 2) {
                                        }
                                        i14 = 5;
                                    } else {
                                        j11 = j10;
                                        i16 = 6;
                                        if (i14 != 2) {
                                        }
                                        i14 = 5;
                                    }
                                    if (i18 != 0) {
                                        return i18;
                                    }
                                    if (f0(cArr[this.f4147j])) {
                                        y0("Expected value");
                                        throw null;
                                    }
                                    Y();
                                    this.f4151n = 10;
                                    return 10;
                                }
                                j11 = j10;
                                i16 = 6;
                                if (i14 != 5) {
                                }
                                i17 = i16;
                                i14 = i17;
                                i15++;
                                j10 = j11;
                            } else if (i15 != cArr.length) {
                                if (c0(i15 + 1)) {
                                    int i29 = this.f4147j;
                                    i13 = this.f4148k;
                                    i12 = i29;
                                    c10 = cArr[i12 + i15];
                                    if (c10 != '+') {
                                        if (c10 != 'E') {
                                            j11 = j10;
                                            i16 = 6;
                                            if (i14 != 2) {
                                            }
                                            i14 = 5;
                                        } else {
                                            j11 = j10;
                                            i16 = 6;
                                            if (i14 != 2) {
                                            }
                                            i14 = 5;
                                        }
                                        if (i18 != 0) {
                                            return i18;
                                        }
                                        if (f0(cArr[this.f4147j])) {
                                            y0("Expected value");
                                            throw null;
                                        }
                                        Y();
                                        this.f4151n = 10;
                                        return 10;
                                    }
                                    j11 = j10;
                                    i16 = 6;
                                    if (i14 != 5) {
                                    }
                                    i17 = i16;
                                    i14 = i17;
                                    i15++;
                                    j10 = j11;
                                }
                                i19 = 2;
                                if (i14 != 2) {
                                    if (i14 != i19) {
                                    }
                                    this.f4153p = i15;
                                    i18 = 16;
                                    this.f4151n = 16;
                                } else {
                                    if (z2) {
                                    }
                                    i19 = 2;
                                    if (i14 != i19) {
                                    }
                                    this.f4153p = i15;
                                    i18 = 16;
                                    this.f4151n = 16;
                                }
                                if (i18 != 0) {
                                    return i18;
                                }
                                if (f0(cArr[this.f4147j])) {
                                    y0("Expected value");
                                    throw null;
                                }
                                Y();
                                this.f4151n = 10;
                                return 10;
                            }
                            i18 = 0;
                            if (i18 != 0) {
                                return i18;
                            }
                            if (f0(cArr[this.f4147j])) {
                                y0("Expected value");
                                throw null;
                            }
                            Y();
                            this.f4151n = 10;
                            return 10;
                        }
                    }
                    if (i21 == 1) {
                        this.f4151n = 4;
                        return 4;
                    }
                }
                if (i21 == 1 && i21 != 2) {
                    y0("Unexpected value");
                    throw null;
                }
                Y();
                this.f4147j--;
                this.f4151n = 7;
                return 7;
            }
            int iM4 = m0(true);
            if (iM4 != 44) {
                if (iM4 != 59) {
                    if (iM4 == 93) {
                        this.f4151n = 4;
                        return 4;
                    }
                    y0("Unterminated array");
                    throw null;
                }
                Y();
            }
        }
        i6 = 0;
        iM1 = m0(true);
        if (iM1 != 34) {
            this.f4151n = 9;
            return 9;
        }
        if (iM1 != 39) {
            Y();
            this.f4151n = 8;
            return 8;
        }
        if (iM1 != 44) {
            if (iM1 != 91) {
                this.f4151n = 3;
                return 3;
            }
            if (iM1 != 93) {
                if (iM1 != 123) {
                    this.f4151n = 1;
                    return 1;
                }
                int i210 = this.f4147j - 1;
                this.f4147j = i210;
                c3 = cArr[i210];
                if (c3 != 't') {
                    str = ParserConstants.VALUE_TRUE;
                    str2 = "TRUE";
                    i10 = 5;
                    length = str.length();
                    i11 = 1;
                    while (true) {
                        if (i11 >= length) {
                            if (this.f4147j + length < this.f4148k) {
                            }
                            this.f4147j += length;
                            this.f4151n = i10;
                            break;
                        }
                        i11 = this.f4147j + i11 >= this.f4148k ? i11 + 1 : i11 + 1;
                    }
                    if (i10 != 0) {
                        return i10;
                    }
                    i12 = this.f4147j;
                    i13 = this.f4148k;
                    j10 = 0;
                    i14 = i6;
                    i15 = i14;
                    int i211 = i15;
                    z2 = true;
                    long j15 = 0;
                    while (true) {
                        if (i12 + i15 != i13) {
                            c10 = cArr[i12 + i15];
                            if (c10 != '+') {
                                if (c10 != 'E') {
                                    j11 = j10;
                                    i16 = 6;
                                    if (i14 != 2) {
                                    }
                                    i14 = 5;
                                } else {
                                    j11 = j10;
                                    i16 = 6;
                                    if (i14 != 2) {
                                    }
                                    i14 = 5;
                                }
                                if (i18 != 0) {
                                    return i18;
                                }
                                if (f0(cArr[this.f4147j])) {
                                    y0("Expected value");
                                    throw null;
                                }
                                Y();
                                this.f4151n = 10;
                                return 10;
                            }
                            j11 = j10;
                            i16 = 6;
                            if (i14 != 5) {
                            }
                            i17 = i16;
                            i14 = i17;
                            i15++;
                            j10 = j11;
                        } else if (i15 != cArr.length) {
                            if (c0(i15 + 1)) {
                                int i212 = this.f4147j;
                                i13 = this.f4148k;
                                i12 = i212;
                                c10 = cArr[i12 + i15];
                                if (c10 != '+') {
                                    if (c10 != 'E') {
                                        j11 = j10;
                                        i16 = 6;
                                        if (i14 != 2) {
                                        }
                                        i14 = 5;
                                    } else {
                                        j11 = j10;
                                        i16 = 6;
                                        if (i14 != 2) {
                                        }
                                        i14 = 5;
                                    }
                                    if (i18 != 0) {
                                        return i18;
                                    }
                                    if (f0(cArr[this.f4147j])) {
                                        y0("Expected value");
                                        throw null;
                                    }
                                    Y();
                                    this.f4151n = 10;
                                    return 10;
                                }
                                j11 = j10;
                                i16 = 6;
                                if (i14 != 5) {
                                }
                                i17 = i16;
                                i14 = i17;
                                i15++;
                                j10 = j11;
                            }
                            i19 = 2;
                            if (i14 != 2) {
                                if (i14 != i19) {
                                }
                                this.f4153p = i15;
                                i18 = 16;
                                this.f4151n = 16;
                            } else {
                                if (z2) {
                                }
                                i19 = 2;
                                if (i14 != i19) {
                                }
                                this.f4153p = i15;
                                i18 = 16;
                                this.f4151n = 16;
                            }
                            if (i18 != 0) {
                                return i18;
                            }
                            if (f0(cArr[this.f4147j])) {
                                y0("Expected value");
                                throw null;
                            }
                            Y();
                            this.f4151n = 10;
                            return 10;
                        }
                        i18 = 0;
                        if (i18 != 0) {
                            return i18;
                        }
                        if (f0(cArr[this.f4147j])) {
                            y0("Expected value");
                            throw null;
                        }
                        Y();
                        this.f4151n = 10;
                        return 10;
                    }
                }
                str = ParserConstants.VALUE_TRUE;
                str2 = "TRUE";
                i10 = 5;
                length = str.length();
                i11 = 1;
                while (true) {
                    if (i11 >= length) {
                        if (this.f4147j + length < this.f4148k) {
                        }
                        this.f4147j += length;
                        this.f4151n = i10;
                        break;
                    }
                    if (this.f4147j + i11 >= this.f4148k) {
                    }
                }
                if (i10 != 0) {
                    return i10;
                }
                i12 = this.f4147j;
                i13 = this.f4148k;
                j10 = 0;
                i14 = i6;
                i15 = i14;
                int i213 = i15;
                z2 = true;
                long j16 = 0;
                while (true) {
                    if (i12 + i15 != i13) {
                        c10 = cArr[i12 + i15];
                        if (c10 != '+') {
                            if (c10 != 'E') {
                                j11 = j10;
                                i16 = 6;
                                if (i14 != 2) {
                                }
                                i14 = 5;
                            } else {
                                j11 = j10;
                                i16 = 6;
                                if (i14 != 2) {
                                }
                                i14 = 5;
                            }
                            if (i18 != 0) {
                                return i18;
                            }
                            if (f0(cArr[this.f4147j])) {
                                y0("Expected value");
                                throw null;
                            }
                            Y();
                            this.f4151n = 10;
                            return 10;
                        }
                        j11 = j10;
                        i16 = 6;
                        if (i14 != 5) {
                        }
                        i17 = i16;
                        i14 = i17;
                        i15++;
                        j10 = j11;
                    } else if (i15 != cArr.length) {
                        if (c0(i15 + 1)) {
                            int i214 = this.f4147j;
                            i13 = this.f4148k;
                            i12 = i214;
                            c10 = cArr[i12 + i15];
                            if (c10 != '+') {
                                if (c10 != 'E') {
                                    j11 = j10;
                                    i16 = 6;
                                    if (i14 != 2) {
                                    }
                                    i14 = 5;
                                } else {
                                    j11 = j10;
                                    i16 = 6;
                                    if (i14 != 2) {
                                    }
                                    i14 = 5;
                                }
                                if (i18 != 0) {
                                    return i18;
                                }
                                if (f0(cArr[this.f4147j])) {
                                    y0("Expected value");
                                    throw null;
                                }
                                Y();
                                this.f4151n = 10;
                                return 10;
                            }
                            j11 = j10;
                            i16 = 6;
                            if (i14 != 5) {
                            }
                            i17 = i16;
                            i14 = i17;
                            i15++;
                            j10 = j11;
                        }
                        i19 = 2;
                        if (i14 != 2) {
                            if (i14 != i19) {
                            }
                            this.f4153p = i15;
                            i18 = 16;
                            this.f4151n = 16;
                        } else {
                            if (z2) {
                            }
                            i19 = 2;
                            if (i14 != i19) {
                            }
                            this.f4153p = i15;
                            i18 = 16;
                            this.f4151n = 16;
                        }
                        if (i18 != 0) {
                            return i18;
                        }
                        if (f0(cArr[this.f4147j])) {
                            y0("Expected value");
                            throw null;
                        }
                        Y();
                        this.f4151n = 10;
                        return 10;
                    }
                    i18 = 0;
                    if (i18 != 0) {
                        return i18;
                    }
                    if (f0(cArr[this.f4147j])) {
                        y0("Expected value");
                        throw null;
                    }
                    Y();
                    this.f4151n = 10;
                    return 10;
                }
                i10 = i6;
                if (i10 != 0) {
                    return i10;
                }
                i12 = this.f4147j;
                i13 = this.f4148k;
                j10 = 0;
                i14 = i6;
                i15 = i14;
                int i215 = i15;
                z2 = true;
                long j17 = 0;
                while (true) {
                    if (i12 + i15 != i13) {
                        c10 = cArr[i12 + i15];
                        if (c10 != '+') {
                            if (c10 != 'E') {
                                j11 = j10;
                                i16 = 6;
                                if (i14 != 2) {
                                }
                                i14 = 5;
                            } else {
                                j11 = j10;
                                i16 = 6;
                                if (i14 != 2) {
                                }
                                i14 = 5;
                            }
                            if (i18 != 0) {
                                return i18;
                            }
                            if (f0(cArr[this.f4147j])) {
                                y0("Expected value");
                                throw null;
                            }
                            Y();
                            this.f4151n = 10;
                            return 10;
                        }
                        j11 = j10;
                        i16 = 6;
                        if (i14 != 5) {
                        }
                        i17 = i16;
                        i14 = i17;
                        i15++;
                        j10 = j11;
                    } else if (i15 != cArr.length) {
                        if (c0(i15 + 1)) {
                            int i216 = this.f4147j;
                            i13 = this.f4148k;
                            i12 = i216;
                            c10 = cArr[i12 + i15];
                            if (c10 != '+') {
                                if (c10 != 'E') {
                                    j11 = j10;
                                    i16 = 6;
                                    if (i14 != 2) {
                                    }
                                    i14 = 5;
                                } else {
                                    j11 = j10;
                                    i16 = 6;
                                    if (i14 != 2) {
                                    }
                                    i14 = 5;
                                }
                                if (i18 != 0) {
                                    return i18;
                                }
                                if (f0(cArr[this.f4147j])) {
                                    y0("Expected value");
                                    throw null;
                                }
                                Y();
                                this.f4151n = 10;
                                return 10;
                            }
                            j11 = j10;
                            i16 = 6;
                            if (i14 != 5) {
                            }
                            i17 = i16;
                            i14 = i17;
                            i15++;
                            j10 = j11;
                        }
                        i19 = 2;
                        if (i14 != 2) {
                            if (i14 != i19) {
                            }
                            this.f4153p = i15;
                            i18 = 16;
                            this.f4151n = 16;
                        } else {
                            if (z2) {
                            }
                            i19 = 2;
                            if (i14 != i19) {
                            }
                            this.f4153p = i15;
                            i18 = 16;
                            this.f4151n = 16;
                        }
                        if (i18 != 0) {
                            return i18;
                        }
                        if (f0(cArr[this.f4147j])) {
                            y0("Expected value");
                            throw null;
                        }
                        Y();
                        this.f4151n = 10;
                        return 10;
                    }
                    i18 = 0;
                    if (i18 != 0) {
                        return i18;
                    }
                    if (f0(cArr[this.f4147j])) {
                        y0("Expected value");
                        throw null;
                    }
                    Y();
                    this.f4151n = 10;
                    return 10;
                }
            }
            if (i21 == 1) {
                this.f4151n = 4;
                return 4;
            }
        }
        if (i21 == 1) {
        }
        Y();
        this.f4147j--;
        this.f4151n = 7;
        return 7;
    }

    public final void a0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ != 4) {
            throw new IllegalStateException("Expected END_ARRAY but was " + e.F(r0()) + g0());
        }
        int i6 = this.f4156s - 1;
        this.f4156s = i6;
        int[] iArr = this.f4158u;
        int i10 = i6 - 1;
        iArr[i10] = iArr[i10] + 1;
        this.f4151n = 0;
    }

    public final void b0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ != 2) {
            throw new IllegalStateException("Expected END_OBJECT but was " + e.F(r0()) + g0());
        }
        int i6 = this.f4156s - 1;
        this.f4156s = i6;
        this.f4157t[i6] = null;
        int[] iArr = this.f4158u;
        int i10 = i6 - 1;
        iArr[i10] = iArr[i10] + 1;
        this.f4151n = 0;
    }

    public final boolean c0(int i6) throws IOException {
        int i10;
        int i11;
        int i12 = this.f4150m;
        int i13 = this.f4147j;
        this.f4150m = i12 - i13;
        int i14 = this.f4148k;
        char[] cArr = this.f4146i;
        if (i14 != i13) {
            int i15 = i14 - i13;
            this.f4148k = i15;
            System.arraycopy(cArr, i13, cArr, 0, i15);
        } else {
            this.f4148k = 0;
        }
        this.f4147j = 0;
        do {
            int i16 = this.f4148k;
            int i17 = this.f4144e.read(cArr, i16, cArr.length - i16);
            if (i17 == -1) {
                return false;
            }
            i10 = this.f4148k + i17;
            this.f4148k = i10;
            if (this.f4149l == 0 && (i11 = this.f4150m) == 0 && i10 > 0 && cArr[0] == 65279) {
                this.f4147j++;
                this.f4150m = i11 + 1;
                i6++;
            }
        } while (i10 < i6);
        return true;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f4151n = 0;
        this.f4155r[0] = 8;
        this.f4156s = 1;
        this.f4144e.close();
    }

    public final String d0(boolean z2) {
        StringBuilder sb2 = new StringBuilder("$");
        int i6 = 0;
        while (true) {
            int i10 = this.f4156s;
            if (i6 >= i10) {
                return sb2.toString();
            }
            int i11 = this.f4155r[i6];
            if (i11 == 1 || i11 == 2) {
                int i12 = this.f4158u[i6];
                if (z2 && i12 > 0 && i6 == i10 - 1) {
                    i12--;
                }
                sb2.append('[');
                sb2.append(i12);
                sb2.append(']');
            } else if (i11 == 3 || i11 == 4 || i11 == 5) {
                sb2.append('.');
                String str = this.f4157t[i6];
                if (str != null) {
                    sb2.append(str);
                }
            }
            i6++;
        }
    }

    public final boolean e0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        return (iZ == 2 || iZ == 4 || iZ == 17) ? false : true;
    }

    public final boolean f0(char c3) throws c {
        if (c3 == '\t' || c3 == '\n' || c3 == '\f' || c3 == '\r' || c3 == ' ') {
            return false;
        }
        if (c3 != '#') {
            if (c3 == ',') {
                return false;
            }
            if (c3 != '/' && c3 != '=') {
                if (c3 == '{' || c3 == '}' || c3 == ':') {
                    return false;
                }
                if (c3 != ';') {
                    switch (c3) {
                        case '[':
                        case ']':
                            return false;
                        case '\\':
                            break;
                        default:
                            return true;
                    }
                }
            }
        }
        Y();
        return false;
    }

    public final String g0() {
        StringBuilder sbS = e.s(" at line ", this.f4149l + 1, " column ", (this.f4147j - this.f4150m) + 1, " path ");
        sbS.append(d0(false));
        return sbS.toString();
    }

    public final boolean h0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 5) {
            this.f4151n = 0;
            int[] iArr = this.f4158u;
            int i6 = this.f4156s - 1;
            iArr[i6] = iArr[i6] + 1;
            return true;
        }
        if (iZ != 6) {
            throw new IllegalStateException("Expected a boolean but was " + e.F(r0()) + g0());
        }
        this.f4151n = 0;
        int[] iArr2 = this.f4158u;
        int i10 = this.f4156s - 1;
        iArr2[i10] = iArr2[i10] + 1;
        return false;
    }

    public final double i0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 15) {
            this.f4151n = 0;
            int[] iArr = this.f4158u;
            int i6 = this.f4156s - 1;
            iArr[i6] = iArr[i6] + 1;
            return this.f4152o;
        }
        if (iZ == 16) {
            this.f4154q = new String(this.f4146i, this.f4147j, this.f4153p);
            this.f4147j += this.f4153p;
        } else if (iZ == 8 || iZ == 9) {
            this.f4154q = o0(iZ == 8 ? '\'' : '\"');
        } else if (iZ == 10) {
            this.f4154q = q0();
        } else if (iZ != 11) {
            throw new IllegalStateException("Expected a double but was " + e.F(r0()) + g0());
        }
        this.f4151n = 11;
        double d3 = Double.parseDouble(this.f4154q);
        if (!this.f4145h && (Double.isNaN(d3) || Double.isInfinite(d3))) {
            throw new c("JSON forbids NaN and infinities: " + d3 + g0());
        }
        this.f4154q = null;
        this.f4151n = 0;
        int[] iArr2 = this.f4158u;
        int i10 = this.f4156s - 1;
        iArr2[i10] = iArr2[i10] + 1;
        return d3;
    }

    public final int j0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 15) {
            long j10 = this.f4152o;
            int i6 = (int) j10;
            if (j10 != i6) {
                throw new NumberFormatException("Expected an int but was " + this.f4152o + g0());
            }
            this.f4151n = 0;
            int[] iArr = this.f4158u;
            int i10 = this.f4156s - 1;
            iArr[i10] = iArr[i10] + 1;
            return i6;
        }
        if (iZ == 16) {
            this.f4154q = new String(this.f4146i, this.f4147j, this.f4153p);
            this.f4147j += this.f4153p;
        } else {
            if (iZ != 8 && iZ != 9 && iZ != 10) {
                throw new IllegalStateException("Expected an int but was " + e.F(r0()) + g0());
            }
            if (iZ == 10) {
                this.f4154q = q0();
            } else {
                this.f4154q = o0(iZ == 8 ? '\'' : '\"');
            }
            try {
                int i11 = Integer.parseInt(this.f4154q);
                this.f4151n = 0;
                int[] iArr2 = this.f4158u;
                int i12 = this.f4156s - 1;
                iArr2[i12] = iArr2[i12] + 1;
                return i11;
            } catch (NumberFormatException unused) {
            }
        }
        this.f4151n = 11;
        double d3 = Double.parseDouble(this.f4154q);
        int i13 = (int) d3;
        if (i13 != d3) {
            throw new NumberFormatException("Expected an int but was " + this.f4154q + g0());
        }
        this.f4154q = null;
        this.f4151n = 0;
        int[] iArr3 = this.f4158u;
        int i14 = this.f4156s - 1;
        iArr3[i14] = iArr3[i14] + 1;
        return i13;
    }

    public final long k0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 15) {
            this.f4151n = 0;
            int[] iArr = this.f4158u;
            int i6 = this.f4156s - 1;
            iArr[i6] = iArr[i6] + 1;
            return this.f4152o;
        }
        if (iZ == 16) {
            this.f4154q = new String(this.f4146i, this.f4147j, this.f4153p);
            this.f4147j += this.f4153p;
        } else {
            if (iZ != 8 && iZ != 9 && iZ != 10) {
                throw new IllegalStateException("Expected a long but was " + e.F(r0()) + g0());
            }
            if (iZ == 10) {
                this.f4154q = q0();
            } else {
                this.f4154q = o0(iZ == 8 ? '\'' : '\"');
            }
            try {
                long j10 = Long.parseLong(this.f4154q);
                this.f4151n = 0;
                int[] iArr2 = this.f4158u;
                int i10 = this.f4156s - 1;
                iArr2[i10] = iArr2[i10] + 1;
                return j10;
            } catch (NumberFormatException unused) {
            }
        }
        this.f4151n = 11;
        double d3 = Double.parseDouble(this.f4154q);
        long j11 = (long) d3;
        if (j11 != d3) {
            throw new NumberFormatException("Expected a long but was " + this.f4154q + g0());
        }
        this.f4154q = null;
        this.f4151n = 0;
        int[] iArr3 = this.f4158u;
        int i11 = this.f4156s - 1;
        iArr3[i11] = iArr3[i11] + 1;
        return j11;
    }

    public final String l0() throws IOException {
        String strO0;
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 14) {
            strO0 = q0();
        } else if (iZ == 12) {
            strO0 = o0('\'');
        } else {
            if (iZ != 13) {
                throw new IllegalStateException("Expected a name but was " + e.F(r0()) + g0());
            }
            strO0 = o0('\"');
        }
        this.f4151n = 0;
        this.f4157t[this.f4156s - 1] = strO0;
        return strO0;
    }

    public final int m0(boolean z2) throws IOException {
        int i6 = this.f4147j;
        int i10 = this.f4148k;
        while (true) {
            boolean z3 = true;
            if (i6 == i10) {
                this.f4147j = i6;
                if (!c0(1)) {
                    if (!z2) {
                        return -1;
                    }
                    throw new EOFException("End of input" + g0());
                }
                i6 = this.f4147j;
                i10 = this.f4148k;
            }
            int i11 = i6 + 1;
            char[] cArr = this.f4146i;
            char c3 = cArr[i6];
            if (c3 == '\n') {
                this.f4149l++;
                this.f4150m = i11;
            } else if (c3 != ' ' && c3 != '\r' && c3 != '\t') {
                if (c3 == '/') {
                    this.f4147j = i11;
                    if (i11 == i10) {
                        this.f4147j = i11 - 1;
                        boolean zC0 = c0(2);
                        this.f4147j++;
                        if (!zC0) {
                            return c3;
                        }
                    }
                    Y();
                    int i12 = this.f4147j;
                    char c7 = cArr[i12];
                    if (c7 == '*') {
                        this.f4147j = i12 + 1;
                        while (true) {
                            int i13 = 0;
                            if (this.f4147j + 2 > this.f4148k && !c0(2)) {
                                z3 = false;
                                break;
                            }
                            int i14 = this.f4147j;
                            if (cArr[i14] != '\n') {
                                while (true) {
                                    if (i13 >= 2) {
                                        break;
                                    }
                                    if (cArr[this.f4147j + i13] != "*/".charAt(i13)) {
                                        break;
                                    }
                                    i13++;
                                }
                            } else {
                                this.f4149l++;
                                this.f4150m = i14 + 1;
                            }
                            this.f4147j++;
                        }
                        if (!z3) {
                            y0("Unterminated comment");
                            throw null;
                        }
                        i6 = this.f4147j + 2;
                        i10 = this.f4148k;
                    } else {
                        if (c7 != '/') {
                            return c3;
                        }
                        this.f4147j = i12 + 1;
                        v0();
                        i6 = this.f4147j;
                        i10 = this.f4148k;
                    }
                } else {
                    if (c3 != '#') {
                        this.f4147j = i11;
                        return c3;
                    }
                    this.f4147j = i11;
                    Y();
                    v0();
                    i6 = this.f4147j;
                    i10 = this.f4148k;
                }
            }
            i6 = i11;
        }
    }

    public final void n0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ != 7) {
            throw new IllegalStateException("Expected null but was " + e.F(r0()) + g0());
        }
        this.f4151n = 0;
        int[] iArr = this.f4158u;
        int i6 = this.f4156s - 1;
        iArr[i6] = iArr[i6] + 1;
    }

    public final String o0(char c3) throws c {
        int i6;
        char[] cArr;
        StringBuilder sb2 = null;
        do {
            int i10 = this.f4147j;
            int i11 = this.f4148k;
            while (true) {
                i6 = i10;
                while (true) {
                    cArr = this.f4146i;
                    if (i6 < i11) {
                        int i12 = i6 + 1;
                        char c7 = cArr[i6];
                        if (c7 == c3) {
                            this.f4147j = i12;
                            int i13 = (i12 - i10) - 1;
                            if (sb2 == null) {
                                return new String(cArr, i10, i13);
                            }
                            sb2.append(cArr, i10, i13);
                            return sb2.toString();
                        }
                        if (c7 == '\\') {
                            this.f4147j = i12;
                            int i14 = (i12 - i10) - 1;
                            if (sb2 == null) {
                                sb2 = new StringBuilder(Math.max((i14 + 1) * 2, 16));
                            }
                            sb2.append(cArr, i10, i14);
                            sb2.append(t0());
                            i10 = this.f4147j;
                            i11 = this.f4148k;
                        } else {
                            if (c7 == '\n') {
                                this.f4149l++;
                                this.f4150m = i12;
                            }
                            i6 = i12;
                        }
                    }
                }
            }
            if (sb2 == null) {
                sb2 = new StringBuilder(Math.max((i6 - i10) * 2, 16));
            }
            sb2.append(cArr, i10, i6 - i10);
            this.f4147j = i6;
        } while (c0(1));
        y0("Unterminated string");
        throw null;
    }

    public final String p0() throws IOException {
        String str;
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        if (iZ == 10) {
            str = q0();
        } else if (iZ == 8) {
            str = o0('\'');
        } else if (iZ == 9) {
            str = o0('\"');
        } else if (iZ == 11) {
            str = this.f4154q;
            this.f4154q = null;
        } else if (iZ == 15) {
            str = Long.toString(this.f4152o);
        } else {
            if (iZ != 16) {
                throw new IllegalStateException("Expected a string but was " + e.F(r0()) + g0());
            }
            str = new String(this.f4146i, this.f4147j, this.f4153p);
            this.f4147j += this.f4153p;
        }
        this.f4151n = 0;
        int[] iArr = this.f4158u;
        int i6 = this.f4156s - 1;
        iArr[i6] = iArr[i6] + 1;
        return str;
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:32:0x0044. Please report as an issue. */
    public final String q0() throws c {
        String string;
        StringBuilder sb2 = null;
        int i6 = 0;
        while (true) {
            int i10 = 0;
            while (true) {
                int i11 = this.f4147j;
                int i12 = i11 + i10;
                int i13 = this.f4148k;
                char[] cArr = this.f4146i;
                if (i12 < i13) {
                    char c3 = cArr[i11 + i10];
                    if (c3 != '\t' && c3 != '\n' && c3 != '\f' && c3 != '\r' && c3 != ' ') {
                        if (c3 != '#') {
                            if (c3 != ',') {
                                if (c3 != '/' && c3 != '=') {
                                    if (c3 != '{' && c3 != '}' && c3 != ':') {
                                        if (c3 != ';') {
                                            switch (c3) {
                                                case '[':
                                                case ']':
                                                    break;
                                                case '\\':
                                                    break;
                                                default:
                                                    i10++;
                                                    break;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        Y();
                    }
                    i6 = i10;
                } else if (i10 >= cArr.length) {
                    if (sb2 == null) {
                        sb2 = new StringBuilder(Math.max(i10, 16));
                    }
                    sb2.append(cArr, this.f4147j, i10);
                    this.f4147j += i10;
                    if (!c0(1)) {
                    }
                } else if (!c0(i10 + 1)) {
                    i6 = i10;
                }
                if (sb2 == null) {
                    string = new String(cArr, this.f4147j, i6);
                } else {
                    sb2.append(cArr, this.f4147j, i6);
                    string = sb2.toString();
                }
                this.f4147j += i6;
                return string;
            }
        }
    }

    public final int r0() throws IOException {
        int iZ = this.f4151n;
        if (iZ == 0) {
            iZ = Z();
        }
        switch (iZ) {
            case 1:
                return 3;
            case 2:
                return 4;
            case 3:
                return 1;
            case 4:
                return 2;
            case 5:
            case 6:
                return 8;
            case 7:
                return 9;
            case 8:
            case 9:
            case 10:
            case 11:
                return 6;
            case 12:
            case 13:
            case 14:
                return 5;
            case 15:
            case 16:
                return 7;
            case 17:
                return 10;
            default:
                throw new AssertionError();
        }
    }

    public final void s0(int i6) {
        int i10 = this.f4156s;
        int[] iArr = this.f4155r;
        if (i10 == iArr.length) {
            int i11 = i10 * 2;
            this.f4155r = Arrays.copyOf(iArr, i11);
            this.f4158u = Arrays.copyOf(this.f4158u, i11);
            this.f4157t = (String[]) Arrays.copyOf(this.f4157t, i11);
        }
        int[] iArr2 = this.f4155r;
        int i12 = this.f4156s;
        this.f4156s = i12 + 1;
        iArr2[i12] = i6;
    }

    public final char t0() throws c {
        int i6;
        int i10;
        if (this.f4147j == this.f4148k && !c0(1)) {
            y0("Unterminated escape sequence");
            throw null;
        }
        int i11 = this.f4147j;
        int i12 = i11 + 1;
        this.f4147j = i12;
        char[] cArr = this.f4146i;
        char c3 = cArr[i11];
        if (c3 == '\n') {
            this.f4149l++;
            this.f4150m = i12;
        } else if (c3 != '\"' && c3 != '\'' && c3 != '/' && c3 != '\\') {
            if (c3 == 'b') {
                return '\b';
            }
            if (c3 == 'f') {
                return '\f';
            }
            if (c3 == 'n') {
                return '\n';
            }
            if (c3 == 'r') {
                return '\r';
            }
            if (c3 == 't') {
                return '\t';
            }
            if (c3 != 'u') {
                y0("Invalid escape sequence");
                throw null;
            }
            if (i12 + 4 > this.f4148k && !c0(4)) {
                y0("Unterminated escape sequence");
                throw null;
            }
            int i13 = this.f4147j;
            int i14 = i13 + 4;
            char c7 = 0;
            while (i13 < i14) {
                char c10 = cArr[i13];
                char c11 = (char) (c7 << 4);
                if (c10 < '0' || c10 > '9') {
                    if (c10 >= 'a' && c10 <= 'f') {
                        i6 = c10 - 'a';
                    } else {
                        if (c10 < 'A' || c10 > 'F') {
                            throw new NumberFormatException("\\u".concat(new String(cArr, this.f4147j, 4)));
                        }
                        i6 = c10 - 'A';
                    }
                    i10 = i6 + 10;
                } else {
                    i10 = c10 - '0';
                }
                c7 = (char) (i10 + c11);
                i13++;
            }
            this.f4147j += 4;
            return c7;
        }
        return c3;
    }

    public final String toString() {
        return a.class.getSimpleName() + g0();
    }

    public final void u0(char c3) throws c {
        do {
            int i6 = this.f4147j;
            int i10 = this.f4148k;
            while (i6 < i10) {
                int i11 = i6 + 1;
                char c7 = this.f4146i[i6];
                if (c7 == c3) {
                    this.f4147j = i11;
                    return;
                }
                if (c7 == '\\') {
                    this.f4147j = i11;
                    t0();
                    i6 = this.f4147j;
                    i10 = this.f4148k;
                } else {
                    if (c7 == '\n') {
                        this.f4149l++;
                        this.f4150m = i11;
                    }
                    i6 = i11;
                }
            }
            this.f4147j = i6;
        } while (c0(1));
        y0("Unterminated string");
        throw null;
    }

    public final void v0() {
        char c3;
        do {
            if (this.f4147j >= this.f4148k && !c0(1)) {
                return;
            }
            int i6 = this.f4147j;
            int i10 = i6 + 1;
            this.f4147j = i10;
            c3 = this.f4146i[i6];
            if (c3 == '\n') {
                this.f4149l++;
                this.f4150m = i10;
                return;
            }
        } while (c3 != '\r');
    }

    public final void w0() throws c {
        do {
            int i6 = 0;
            while (true) {
                int i10 = this.f4147j;
                if (i10 + i6 < this.f4148k) {
                    char c3 = this.f4146i[i10 + i6];
                    if (c3 != '\t' && c3 != '\n' && c3 != '\f' && c3 != '\r' && c3 != ' ') {
                        if (c3 != '#') {
                            if (c3 != ',') {
                                if (c3 != '/' && c3 != '=') {
                                    if (c3 != '{' && c3 != '}' && c3 != ':') {
                                        if (c3 != ';') {
                                            switch (c3) {
                                                case '[':
                                                case ']':
                                                    break;
                                                case '\\':
                                                    break;
                                                default:
                                                    i6++;
                                                    break;
                                            }
                                            return;
                                        }
                                    }
                                }
                            }
                        }
                        Y();
                    }
                    this.f4147j += i6;
                    return;
                }
                this.f4147j = i10 + i6;
            }
        } while (c0(1));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public final void x0() throws IOException {
        int i6 = 0;
        do {
            int iZ = this.f4151n;
            if (iZ == 0) {
                iZ = Z();
            }
            switch (iZ) {
                case 1:
                    s0(3);
                    i6++;
                    this.f4151n = 0;
                    break;
                case 2:
                    if (i6 == 0) {
                        this.f4157t[this.f4156s - 1] = null;
                    }
                    this.f4156s--;
                    i6--;
                    this.f4151n = 0;
                    break;
                case 3:
                    s0(1);
                    i6++;
                    this.f4151n = 0;
                    break;
                case 4:
                    this.f4156s--;
                    i6--;
                    this.f4151n = 0;
                    break;
                case 5:
                case 6:
                case 7:
                case 11:
                case 15:
                default:
                    this.f4151n = 0;
                    break;
                case 8:
                    u0('\'');
                    this.f4151n = 0;
                    break;
                case 9:
                    u0('\"');
                    this.f4151n = 0;
                    break;
                case 10:
                    w0();
                    this.f4151n = 0;
                    break;
                case 12:
                    u0('\'');
                    if (i6 == 0) {
                        this.f4157t[this.f4156s - 1] = "<skipped>";
                    }
                    this.f4151n = 0;
                    break;
                case 13:
                    u0('\"');
                    if (i6 == 0) {
                        this.f4157t[this.f4156s - 1] = "<skipped>";
                    }
                    this.f4151n = 0;
                    break;
                case 14:
                    w0();
                    if (i6 == 0) {
                        this.f4157t[this.f4156s - 1] = "<skipped>";
                    }
                    this.f4151n = 0;
                    break;
                case 16:
                    this.f4147j += this.f4153p;
                    this.f4151n = 0;
                    break;
                case 17:
                    break;
            }
            return;
        } while (i6 > 0);
        int[] iArr = this.f4158u;
        int i10 = this.f4156s - 1;
        iArr[i10] = iArr[i10] + 1;
    }

    public final void y0(String str) throws c {
        StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(str);
        sbO.append(g0());
        throw new c(sbO.toString());
    }
}
