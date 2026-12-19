package l4;

import android.support.v4.media.n;
import androidx.fragment.app.y;
import com.honeyspace.common.constants.ParserConstants;
import i4.e;
import java.io.EOFException;
import java.io.IOException;
import xn.f;
import xn.h;
import xn.i;
import xn.q;

/* JADX INFO: loaded from: classes.dex */
public final class c extends b {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final i f16716r = i.d("'\\");

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final i f16717s = i.d("\"\\");

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final i f16718t = i.d("{}[]:, \n\t\r\f/\\;#=");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final h f16719l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f f16720m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16721n = 0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f16722o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16723p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public String f16724q;

    static {
        i.d("\n\r");
        i.d("*/");
    }

    public c(q qVar) {
        this.f16719l = qVar;
        this.f16720m = qVar.f25798e;
        g0(6);
    }

    @Override // l4.b
    public final void N() {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 3) {
            g0(1);
            this.f16715j[this.f16712e - 1] = 0;
            this.f16721n = 0;
        } else {
            throw new y("Expected BEGIN_ARRAY but was " + e.z(f0()) + " at path " + b());
        }
    }

    @Override // l4.b
    public final void U() {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 1) {
            g0(3);
            this.f16721n = 0;
        } else {
            throw new y("Expected BEGIN_OBJECT but was " + e.z(f0()) + " at path " + b());
        }
    }

    @Override // l4.b
    public final void Y() {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 != 4) {
            throw new y("Expected END_ARRAY but was " + e.z(f0()) + " at path " + b());
        }
        int i6 = this.f16712e - 1;
        this.f16712e = i6;
        int[] iArr = this.f16715j;
        int i10 = i6 - 1;
        iArr[i10] = iArr[i10] + 1;
        this.f16721n = 0;
    }

    @Override // l4.b
    public final void Z() {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 != 2) {
            throw new y("Expected END_OBJECT but was " + e.z(f0()) + " at path " + b());
        }
        int i6 = this.f16712e - 1;
        this.f16712e = i6;
        this.f16714i[i6] = null;
        int[] iArr = this.f16715j;
        int i10 = i6 - 1;
        iArr[i10] = iArr[i10] + 1;
        this.f16721n = 0;
    }

    @Override // l4.b
    public final boolean a0() throws a, EOFException {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        return (iM0 == 2 || iM0 == 4 || iM0 == 18) ? false : true;
    }

    @Override // l4.b
    public final boolean b0() throws a, EOFException {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 5) {
            this.f16721n = 0;
            int[] iArr = this.f16715j;
            int i6 = this.f16712e - 1;
            iArr[i6] = iArr[i6] + 1;
            return true;
        }
        if (iM0 == 6) {
            this.f16721n = 0;
            int[] iArr2 = this.f16715j;
            int i10 = this.f16712e - 1;
            iArr2[i10] = iArr2[i10] + 1;
            return false;
        }
        throw new y("Expected a boolean but was " + e.z(f0()) + " at path " + b());
    }

    @Override // l4.b
    public final double c0() {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 16) {
            this.f16721n = 0;
            int[] iArr = this.f16715j;
            int i6 = this.f16712e - 1;
            iArr[i6] = iArr[i6] + 1;
            return this.f16722o;
        }
        if (iM0 == 17) {
            this.f16724q = this.f16720m.f0(this.f16723p);
        } else if (iM0 == 9) {
            this.f16724q = r0(f16717s);
        } else if (iM0 == 8) {
            this.f16724q = r0(f16716r);
        } else if (iM0 == 10) {
            this.f16724q = s0();
        } else if (iM0 != 11) {
            throw new y("Expected a double but was " + e.z(f0()) + " at path " + b());
        }
        this.f16721n = 11;
        try {
            double d3 = Double.parseDouble(this.f16724q);
            if (Double.isNaN(d3) || Double.isInfinite(d3)) {
                throw new a("JSON forbids NaN and infinities: " + d3 + " at path " + b());
            }
            this.f16724q = null;
            this.f16721n = 0;
            int[] iArr2 = this.f16715j;
            int i10 = this.f16712e - 1;
            iArr2[i10] = iArr2[i10] + 1;
            return d3;
        } catch (NumberFormatException unused) {
            throw new y("Expected a double but was " + this.f16724q + " at path " + b());
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f16721n = 0;
        this.f16713h[0] = 8;
        this.f16712e = 1;
        this.f16720m.N();
        this.f16719l.close();
    }

    @Override // l4.b
    public final int d0() {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 16) {
            long j10 = this.f16722o;
            int i6 = (int) j10;
            if (j10 == i6) {
                this.f16721n = 0;
                int[] iArr = this.f16715j;
                int i10 = this.f16712e - 1;
                iArr[i10] = iArr[i10] + 1;
                return i6;
            }
            throw new y("Expected an int but was " + this.f16722o + " at path " + b());
        }
        if (iM0 == 17) {
            this.f16724q = this.f16720m.f0(this.f16723p);
        } else if (iM0 == 9 || iM0 == 8) {
            String strR0 = iM0 == 9 ? r0(f16717s) : r0(f16716r);
            this.f16724q = strR0;
            try {
                int i11 = Integer.parseInt(strR0);
                this.f16721n = 0;
                int[] iArr2 = this.f16715j;
                int i12 = this.f16712e - 1;
                iArr2[i12] = iArr2[i12] + 1;
                return i11;
            } catch (NumberFormatException unused) {
            }
        } else if (iM0 != 11) {
            throw new y("Expected an int but was " + e.z(f0()) + " at path " + b());
        }
        this.f16721n = 11;
        try {
            double d3 = Double.parseDouble(this.f16724q);
            int i13 = (int) d3;
            if (i13 != d3) {
                throw new y("Expected an int but was " + this.f16724q + " at path " + b());
            }
            this.f16724q = null;
            this.f16721n = 0;
            int[] iArr3 = this.f16715j;
            int i14 = this.f16712e - 1;
            iArr3[i14] = iArr3[i14] + 1;
            return i13;
        } catch (NumberFormatException unused2) {
            throw new y("Expected an int but was " + this.f16724q + " at path " + b());
        }
    }

    @Override // l4.b
    public final String e0() {
        String strF0;
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 10) {
            strF0 = s0();
        } else if (iM0 == 9) {
            strF0 = r0(f16717s);
        } else if (iM0 == 8) {
            strF0 = r0(f16716r);
        } else if (iM0 == 11) {
            strF0 = this.f16724q;
            this.f16724q = null;
        } else if (iM0 == 16) {
            strF0 = Long.toString(this.f16722o);
        } else {
            if (iM0 != 17) {
                throw new y("Expected a string but was " + e.z(f0()) + " at path " + b());
            }
            strF0 = this.f16720m.f0(this.f16723p);
        }
        this.f16721n = 0;
        int[] iArr = this.f16715j;
        int i6 = this.f16712e - 1;
        iArr[i6] = iArr[i6] + 1;
        return strF0;
    }

    @Override // l4.b
    public final int f0() throws a, EOFException {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        switch (iM0) {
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
            case 15:
                return 5;
            case 16:
            case 17:
                return 7;
            case 18:
                return 10;
            default:
                throw new AssertionError();
        }
    }

    @Override // l4.b
    public final int h0(n nVar) {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 < 12 || iM0 > 15) {
            return -1;
        }
        if (iM0 == 15) {
            return n0(this.f16724q, nVar);
        }
        int iT = this.f16719l.t((xn.n) nVar.f588i);
        if (iT != -1) {
            this.f16721n = 0;
            this.f16714i[this.f16712e - 1] = ((String[]) nVar.f587h)[iT];
            return iT;
        }
        String str = this.f16714i[this.f16712e - 1];
        String strP0 = p0();
        int iN0 = n0(strP0, nVar);
        if (iN0 == -1) {
            this.f16721n = 15;
            this.f16724q = strP0;
            this.f16714i[this.f16712e - 1] = str;
        }
        return iN0;
    }

    @Override // l4.b
    public final void i0() {
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 14) {
            long jS = this.f16719l.s(f16718t);
            f fVar = this.f16720m;
            if (jS == -1) {
                jS = fVar.f25770h;
            }
            fVar.J(jS);
        } else if (iM0 == 13) {
            u0(f16717s);
        } else if (iM0 == 12) {
            u0(f16716r);
        } else if (iM0 != 15) {
            throw new y("Expected a name but was " + e.z(f0()) + " at path " + b());
        }
        this.f16721n = 0;
        this.f16714i[this.f16712e - 1] = "null";
    }

    @Override // l4.b
    public final void j0() {
        int i6 = 0;
        do {
            int iM0 = this.f16721n;
            if (iM0 == 0) {
                iM0 = m0();
            }
            if (iM0 == 3) {
                g0(1);
            } else {
                if (iM0 == 1) {
                    g0(3);
                } else if (iM0 == 4) {
                    i6--;
                    if (i6 < 0) {
                        throw new y("Expected a value but was " + e.z(f0()) + " at path " + b());
                    }
                    this.f16712e--;
                } else if (iM0 == 2) {
                    i6--;
                    if (i6 < 0) {
                        throw new y("Expected a value but was " + e.z(f0()) + " at path " + b());
                    }
                    this.f16712e--;
                } else {
                    f fVar = this.f16720m;
                    if (iM0 == 14 || iM0 == 10) {
                        long jS = this.f16719l.s(f16718t);
                        if (jS == -1) {
                            jS = fVar.f25770h;
                        }
                        fVar.J(jS);
                    } else if (iM0 == 9 || iM0 == 13) {
                        u0(f16717s);
                    } else if (iM0 == 8 || iM0 == 12) {
                        u0(f16716r);
                    } else if (iM0 == 17) {
                        fVar.J(this.f16723p);
                    } else if (iM0 == 18) {
                        throw new y("Expected a value but was " + e.z(f0()) + " at path " + b());
                    }
                }
                this.f16721n = 0;
            }
            i6++;
            this.f16721n = 0;
        } while (i6 != 0);
        int[] iArr = this.f16715j;
        int i10 = this.f16712e;
        int i11 = i10 - 1;
        iArr[i11] = iArr[i11] + 1;
        this.f16714i[i10 - 1] = "null";
    }

    public final void l0() throws a {
        k0("Use JsonReader.setLenient(true) to accept malformed JSON");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:144:0x01b8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:145:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:158:0x01db  */
    /* JADX WARN: Code duplicated, block: B:160:0x01e1  */
    /* JADX WARN: Code duplicated, block: B:163:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:169:0x01f8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:170:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:172:0x0205  */
    /* JADX WARN: Code duplicated, block: B:174:0x020c  */
    /* JADX WARN: Code duplicated, block: B:184:0x0229  */
    /* JADX WARN: Code duplicated, block: B:192:0x023b  */
    /* JADX WARN: Code duplicated, block: B:194:0x0240  */
    /* JADX WARN: Code duplicated, block: B:231:0x01f5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:232:0x0195 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x0087  */
    /* JADX WARN: Code duplicated, block: B:44:0x008b  */
    /* JADX WARN: Code duplicated, block: B:86:0x0112 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:87:0x0113  */
    /* JADX WARN: Code duplicated, block: B:91:0x0123  */
    /* JADX WARN: Code duplicated, block: B:93:0x012c  */
    public final int m0() throws a, EOFException {
        boolean z2;
        int iQ0;
        int i6;
        int i10;
        String str;
        String str2;
        char cY;
        int i11;
        char c3;
        int i12;
        int i13;
        byte bY;
        h hVar;
        char c7;
        int[] iArr = this.f16713h;
        int i14 = this.f16712e;
        int i15 = iArr[i14 - 1];
        f fVar = this.f16720m;
        boolean z3 = true;
        if (i15 == 1) {
            iArr[i14 - 1] = 2;
        } else if (i15 == 2) {
            int iQ1 = q0(true);
            fVar.G();
            if (iQ1 != 44) {
                if (iQ1 == 59) {
                    l0();
                    throw null;
                }
                if (iQ1 == 93) {
                    this.f16721n = 4;
                    return 4;
                }
                k0("Unterminated array");
                throw null;
            }
        } else {
            if (i15 == 3 || i15 == 5) {
                iArr[i14 - 1] = 4;
                if (i15 == 5) {
                    int iQ2 = q0(true);
                    fVar.G();
                    if (iQ2 != 44) {
                        if (iQ2 == 59) {
                            l0();
                            throw null;
                        }
                        if (iQ2 == 125) {
                            this.f16721n = 2;
                            return 2;
                        }
                        k0("Unterminated object");
                        throw null;
                    }
                    z2 = true;
                } else {
                    z2 = true;
                }
                int iQ3 = q0(z2);
                if (iQ3 == 34) {
                    fVar.G();
                    this.f16721n = 13;
                    return 13;
                }
                if (iQ3 == 39) {
                    fVar.G();
                    l0();
                    throw null;
                }
                if (iQ3 != 125) {
                    l0();
                    throw null;
                }
                if (i15 == 5) {
                    k0("Expected name");
                    throw null;
                }
                fVar.G();
                this.f16721n = 2;
                return 2;
            }
            if (i15 != 4) {
                if (i15 == 6) {
                    iArr[i14 - 1] = 7;
                } else {
                    if (i15 == 7) {
                        if (q0(false) == -1) {
                            this.f16721n = 18;
                            return 18;
                        }
                        l0();
                        throw null;
                    }
                    if (i15 == 8) {
                        throw new IllegalStateException("JsonReader is closed");
                    }
                }
                iQ0 = q0(true);
                if (iQ0 != 34) {
                    fVar.G();
                    this.f16721n = 9;
                    return 9;
                }
                if (iQ0 != 39) {
                    l0();
                    throw null;
                }
                if (iQ0 != 44 || iQ0 == 59) {
                    i6 = 1;
                } else {
                    if (iQ0 == 91) {
                        fVar.G();
                        this.f16721n = 3;
                        return 3;
                    }
                    if (iQ0 != 93) {
                        if (iQ0 == 123) {
                            fVar.G();
                            this.f16721n = 1;
                            return 1;
                        }
                        byte bY2 = fVar.Y(0L);
                        h hVar2 = this.f16719l;
                        if (bY2 == 116 || bY2 == 84) {
                            i10 = 5;
                            str2 = ParserConstants.VALUE_TRUE;
                            str = "TRUE";
                        } else {
                            if (bY2 != 102 && bY2 != 70) {
                                if (bY2 != 110 && bY2 != 78) {
                                    i10 = 0;
                                    break;
                                }
                                i10 = 7;
                                str2 = "null";
                                str = "NULL";
                                if (i10 != 0) {
                                    return i10;
                                }
                                long j10 = 0;
                                boolean z9 = true;
                                i11 = 0;
                                c3 = 0;
                                boolean z10 = false;
                                while (true) {
                                    i12 = i11 + 1;
                                    if (hVar2.K(i12)) {
                                        bY = fVar.Y(i11);
                                        if (bY != 43) {
                                            if (bY != 69 || bY == 101) {
                                                hVar = hVar2;
                                                if (c3 != 2 || c3 == 4) {
                                                    c3 = 5;
                                                    i11 = i12;
                                                    hVar2 = hVar;
                                                    z3 = true;
                                                } else {
                                                    i13 = 0;
                                                }
                                            } else if (bY == 45) {
                                                hVar = hVar2;
                                                c7 = 6;
                                                if (c3 == 0) {
                                                    c3 = 1;
                                                    z10 = true;
                                                } else {
                                                    if (c3 != 5) {
                                                        i13 = 0;
                                                    }
                                                    c3 = c7;
                                                }
                                                i11 = i12;
                                                hVar2 = hVar;
                                                z3 = true;
                                            } else if (bY != 46) {
                                                if (bY >= 48 && bY <= 57) {
                                                    if (c3 == z3 || c3 == 0) {
                                                        hVar = hVar2;
                                                        j10 = -(bY - 48);
                                                        c3 = 2;
                                                    } else if (c3 != 2) {
                                                        hVar = hVar2;
                                                        if (c3 == 3) {
                                                            c3 = 4;
                                                        } else if (c3 == 5 || c3 == 6) {
                                                            c3 = 7;
                                                        }
                                                    } else if (j10 != 0) {
                                                        hVar = hVar2;
                                                        long j11 = (10 * j10) - ((long) (bY - 48));
                                                        z9 = (j10 > -922337203685477580L || (j10 == -922337203685477580L && j11 < j10)) & z9;
                                                        j10 = j11;
                                                    }
                                                    i11 = i12;
                                                    hVar2 = hVar;
                                                    z3 = true;
                                                } else if (!o0(bY)) {
                                                }
                                                i13 = 0;
                                            } else {
                                                hVar = hVar2;
                                                if (c3 == 2) {
                                                    c3 = 3;
                                                    i11 = i12;
                                                    hVar2 = hVar;
                                                    z3 = true;
                                                } else {
                                                    i13 = 0;
                                                }
                                            }
                                            if (i13 != 0) {
                                                return i13;
                                            }
                                            if (o0(fVar.Y(0L))) {
                                                l0();
                                                throw null;
                                            }
                                            k0("Expected value");
                                            throw null;
                                        }
                                        hVar = hVar2;
                                        c7 = 6;
                                        if (c3 != 5) {
                                            i13 = 0;
                                            if (i13 != 0) {
                                                return i13;
                                            }
                                            if (o0(fVar.Y(0L))) {
                                                k0("Expected value");
                                                throw null;
                                            }
                                            l0();
                                            throw null;
                                        }
                                        c3 = c7;
                                        i11 = i12;
                                        hVar2 = hVar;
                                        z3 = true;
                                    }
                                    if (c3 != 2 && z9 && ((j10 != Long.MIN_VALUE || z10) && (j10 != 0 || !z10))) {
                                        if (!z10) {
                                            j10 = -j10;
                                        }
                                        this.f16722o = j10;
                                        fVar.J(i11);
                                        i13 = 16;
                                        this.f16721n = 16;
                                    } else if (c3 != 2 || c3 == 4 || c3 == 7) {
                                        this.f16723p = i11;
                                        i13 = 17;
                                        this.f16721n = 17;
                                    } else {
                                        i13 = 0;
                                    }
                                    if (i13 != 0) {
                                        return i13;
                                    }
                                    if (o0(fVar.Y(0L))) {
                                        k0("Expected value");
                                        throw null;
                                    }
                                    l0();
                                    throw null;
                                }
                            }
                            i10 = 6;
                            str2 = "false";
                            str = "FALSE";
                        }
                        int length = str2.length();
                        int i16 = 1;
                        while (true) {
                            if (i16 >= length) {
                                if (!hVar2.K(length + 1) || !o0(fVar.Y(length))) {
                                    fVar.J(length);
                                    this.f16721n = i10;
                                    break;
                                }
                            } else {
                                int i17 = i16 + 1;
                                if (hVar2.K(i17) && ((cY = fVar.Y(i16)) == str2.charAt(i16) || cY == str.charAt(i16))) {
                                    i16 = i17;
                                }
                            }
                            i10 = 0;
                            break;
                        }
                        if (i10 != 0) {
                            return i10;
                        }
                        long j12 = 0;
                        boolean z11 = true;
                        i11 = 0;
                        c3 = 0;
                        boolean z12 = false;
                        while (true) {
                            i12 = i11 + 1;
                            if (hVar2.K(i12)) {
                                bY = fVar.Y(i11);
                                if (bY != 43) {
                                    if (bY != 69) {
                                        hVar = hVar2;
                                        if (c3 != 2) {
                                        }
                                        c3 = 5;
                                        i11 = i12;
                                        hVar2 = hVar;
                                        z3 = true;
                                    } else {
                                        hVar = hVar2;
                                        if (c3 != 2) {
                                        }
                                        c3 = 5;
                                        i11 = i12;
                                        hVar2 = hVar;
                                        z3 = true;
                                    }
                                    if (i13 != 0) {
                                        return i13;
                                    }
                                    if (o0(fVar.Y(0L))) {
                                        k0("Expected value");
                                        throw null;
                                    }
                                    l0();
                                    throw null;
                                }
                                hVar = hVar2;
                                c7 = 6;
                                if (c3 != 5) {
                                    i13 = 0;
                                    if (i13 != 0) {
                                        return i13;
                                    }
                                    if (o0(fVar.Y(0L))) {
                                        k0("Expected value");
                                        throw null;
                                    }
                                    l0();
                                    throw null;
                                }
                                c3 = c7;
                                i11 = i12;
                                hVar2 = hVar;
                                z3 = true;
                            }
                            if (c3 != 2) {
                                if (c3 != 2) {
                                }
                                this.f16723p = i11;
                                i13 = 17;
                                this.f16721n = 17;
                            } else {
                                if (c3 != 2) {
                                }
                                this.f16723p = i11;
                                i13 = 17;
                                this.f16721n = 17;
                            }
                            if (i13 != 0) {
                                return i13;
                            }
                            if (o0(fVar.Y(0L))) {
                                k0("Expected value");
                                throw null;
                            }
                            l0();
                            throw null;
                        }
                    }
                    i6 = 1;
                    if (i15 == 1) {
                        fVar.G();
                        this.f16721n = 4;
                        return 4;
                    }
                }
                if (i15 != i6 || i15 == 2) {
                    l0();
                    throw null;
                }
                k0("Unexpected value");
                throw null;
            }
            iArr[i14 - 1] = 5;
            int iQ4 = q0(true);
            fVar.G();
            if (iQ4 != 58) {
                if (iQ4 != 61) {
                    k0("Expected ':'");
                    throw null;
                }
                l0();
                throw null;
            }
        }
        iQ0 = q0(true);
        if (iQ0 != 34) {
            fVar.G();
            this.f16721n = 9;
            return 9;
        }
        if (iQ0 != 39) {
            l0();
            throw null;
        }
        if (iQ0 != 44) {
            i6 = 1;
        } else {
            i6 = 1;
        }
        if (i15 != i6) {
        }
        l0();
        throw null;
    }

    public final int n0(String str, n nVar) {
        int length = ((String[]) nVar.f587h).length;
        for (int i6 = 0; i6 < length; i6++) {
            if (str.equals(((String[]) nVar.f587h)[i6])) {
                this.f16721n = 0;
                this.f16714i[this.f16712e - 1] = str;
                return i6;
            }
        }
        return -1;
    }

    public final boolean o0(int i6) throws a {
        if (i6 == 9 || i6 == 10 || i6 == 12 || i6 == 13 || i6 == 32) {
            return false;
        }
        if (i6 != 35) {
            if (i6 == 44) {
                return false;
            }
            if (i6 != 47 && i6 != 61) {
                if (i6 == 123 || i6 == 125 || i6 == 58) {
                    return false;
                }
                if (i6 != 59) {
                    switch (i6) {
                        case 91:
                        case 93:
                            return false;
                        case 92:
                            break;
                        default:
                            return true;
                    }
                }
            }
        }
        l0();
        throw null;
    }

    public final String p0() throws a, EOFException {
        String strR0;
        int iM0 = this.f16721n;
        if (iM0 == 0) {
            iM0 = m0();
        }
        if (iM0 == 14) {
            strR0 = s0();
        } else if (iM0 == 13) {
            strR0 = r0(f16717s);
        } else if (iM0 == 12) {
            strR0 = r0(f16716r);
        } else {
            if (iM0 != 15) {
                throw new y("Expected a name but was " + e.z(f0()) + " at path " + b());
            }
            strR0 = this.f16724q;
        }
        this.f16721n = 0;
        this.f16714i[this.f16712e - 1] = strR0;
        return strR0;
    }

    public final int q0(boolean z2) throws a, EOFException {
        int i6 = 0;
        while (true) {
            int i10 = i6 + 1;
            h hVar = this.f16719l;
            if (!hVar.K(i10)) {
                if (z2) {
                    throw new EOFException("End of input");
                }
                return -1;
            }
            long j10 = i6;
            f fVar = this.f16720m;
            byte bY = fVar.Y(j10);
            if (bY != 10 && bY != 32 && bY != 13 && bY != 9) {
                fVar.J(i10 - 1);
                if (bY == 47) {
                    if (!hVar.K(2L)) {
                        return bY;
                    }
                    l0();
                    throw null;
                }
                if (bY != 35) {
                    return bY;
                }
                l0();
                throw null;
            }
            i6 = i10;
        }
    }

    public final String r0(i iVar) throws a {
        StringBuilder sb2 = null;
        while (true) {
            long jS = this.f16719l.s(iVar);
            if (jS == -1) {
                k0("Unterminated string");
                throw null;
            }
            f fVar = this.f16720m;
            if (fVar.Y(jS) != 92) {
                if (sb2 == null) {
                    String strF0 = fVar.f0(jS);
                    fVar.G();
                    return strF0;
                }
                sb2.append(fVar.f0(jS));
                fVar.G();
                return sb2.toString();
            }
            if (sb2 == null) {
                sb2 = new StringBuilder();
            }
            sb2.append(fVar.f0(jS));
            fVar.G();
            sb2.append(t0());
        }
    }

    public final String s0() {
        long jS = this.f16719l.s(f16718t);
        f fVar = this.f16720m;
        return jS != -1 ? fVar.f0(jS) : fVar.e0();
    }

    public final char t0() throws a, EOFException {
        int i6;
        int i10;
        h hVar = this.f16719l;
        if (!hVar.K(1L)) {
            k0("Unterminated escape sequence");
            throw null;
        }
        f fVar = this.f16720m;
        byte bG = fVar.G();
        if (bG == 10 || bG == 34 || bG == 39 || bG == 47 || bG == 92) {
            return (char) bG;
        }
        if (bG == 98) {
            return '\b';
        }
        if (bG == 102) {
            return '\f';
        }
        if (bG == 110) {
            return '\n';
        }
        if (bG == 114) {
            return '\r';
        }
        if (bG == 116) {
            return '\t';
        }
        if (bG != 117) {
            k0("Invalid escape sequence: \\" + ((char) bG));
            throw null;
        }
        if (!hVar.K(4L)) {
            throw new EOFException("Unterminated escape sequence at path " + b());
        }
        char c3 = 0;
        for (int i11 = 0; i11 < 4; i11++) {
            byte bY = fVar.Y(i11);
            char c7 = (char) (c3 << 4);
            if (bY < 48 || bY > 57) {
                if (bY >= 97 && bY <= 102) {
                    i6 = bY - 97;
                } else {
                    if (bY < 65 || bY > 70) {
                        k0("\\u".concat(fVar.f0(4L)));
                        throw null;
                    }
                    i6 = bY - 65;
                }
                i10 = i6 + 10;
            } else {
                i10 = bY - 48;
            }
            c3 = (char) (i10 + c7);
        }
        fVar.J(4L);
        return c3;
    }

    public final String toString() {
        return "JsonReader(" + this.f16719l + ")";
    }

    public final void u0(i iVar) throws a, EOFException {
        while (true) {
            long jS = this.f16719l.s(iVar);
            if (jS == -1) {
                k0("Unterminated string");
                throw null;
            }
            f fVar = this.f16720m;
            if (fVar.Y(jS) != 92) {
                fVar.J(jS + 1);
                return;
            } else {
                fVar.J(jS + 1);
                t0();
            }
        }
    }
}
