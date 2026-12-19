package k5;

import android.support.v4.media.e;
import androidx.appcompat.widget.b3;
import j5.f;
import j5.h;
import j5.i;
import j5.l;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Arrays;
import m5.c;
import m5.d;
import p5.g;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends i {
    public static final byte[] C = new byte[0];
    public static final BigInteger D;
    public static final BigInteger E;
    public static final BigInteger F;
    public static final BigInteger G;
    public static final BigDecimal H;
    public static final BigDecimal I;
    public static final BigDecimal J;
    public static final BigDecimal K;
    public boolean A;
    public int B;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public l f16120h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c f16121i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f16122j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f16123k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f16124l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f16125m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16126n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f16127o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f16128p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f16129q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public n5.b f16130r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public l f16131s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final g f16132t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f16133u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f16134v;
    public long w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public double f16135x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public BigInteger f16136y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public BigDecimal f16137z;

    static {
        BigInteger bigIntegerValueOf = BigInteger.valueOf(-2147483648L);
        D = bigIntegerValueOf;
        BigInteger bigIntegerValueOf2 = BigInteger.valueOf(2147483647L);
        E = bigIntegerValueOf2;
        BigInteger bigIntegerValueOf3 = BigInteger.valueOf(Long.MIN_VALUE);
        F = bigIntegerValueOf3;
        BigInteger bigIntegerValueOf4 = BigInteger.valueOf(Long.MAX_VALUE);
        G = bigIntegerValueOf4;
        H = new BigDecimal(bigIntegerValueOf3);
        I = new BigDecimal(bigIntegerValueOf4);
        J = new BigDecimal(bigIntegerValueOf);
        K = new BigDecimal(bigIntegerValueOf2);
    }

    public b(c cVar, int i6) {
        super(i6);
        this.f16126n = 1;
        this.f16128p = 1;
        this.f16133u = 0;
        this.f16121i = cVar;
        this.f16132t = new g(cVar.f17449d);
        this.f16130r = new n5.b(null, (h.STRICT_DUPLICATE_DETECTION.f14834h & i6) != 0 ? new h0(this) : null, 0, 1, 0);
    }

    public static final String d0(int i6) {
        char c3 = (char) i6;
        if (Character.isISOControl(c3)) {
            return b3.d("(CTRL-CHAR, code ", i6, ")");
        }
        if (i6 <= 255) {
            return "'" + c3 + "' (code " + i6 + ")";
        }
        return "'" + c3 + "' (code " + i6 + " / 0x" + Integer.toHexString(i6) + ")";
    }

    public static String h0(String str) {
        int length = str.length();
        if (length < 1000) {
            return str;
        }
        if (str.startsWith("-")) {
            length--;
        }
        return String.format("[Integer with %d digits]", Integer.valueOf(length));
    }

    public static String i0(String str) {
        int length = str.length();
        if (length < 1000) {
            return str;
        }
        if (str.startsWith("-")) {
            length--;
        }
        return String.format("[number with %d characters]", Integer.valueOf(length));
    }

    public static int[] u0(int[] iArr, int i6) {
        return iArr == null ? new int[i6] : Arrays.copyOf(iArr, iArr.length + i6);
    }

    public final l A0(int i6, boolean z2) {
        this.A = z2;
        this.B = i6;
        this.f16133u = 0;
        return l.VALUE_NUMBER_INT;
    }

    @Override // j5.i
    public final double U() {
        int i6 = this.f16133u;
        if ((i6 & 8) == 0) {
            if (i6 == 0) {
                j0(8);
            }
            int i10 = this.f16133u;
            if ((i10 & 8) == 0) {
                if ((i10 & 16) != 0) {
                    this.f16135x = this.f16137z.doubleValue();
                } else if ((i10 & 4) != 0) {
                    this.f16135x = this.f16136y.doubleValue();
                } else if ((i10 & 2) != 0) {
                    this.f16135x = this.w;
                } else {
                    if ((i10 & 1) == 0) {
                        p5.i.a();
                        throw null;
                    }
                    this.f16135x = this.f16134v;
                }
                this.f16133u |= 8;
            }
        }
        return this.f16135x;
    }

    @Override // j5.i
    public final int Y() throws l5.a {
        int i6 = this.f16133u;
        if ((i6 & 1) == 0) {
            if (i6 == 0) {
                if (this.f16120h != l.VALUE_NUMBER_INT || this.B > 9) {
                    j0(1);
                    if ((this.f16133u & 1) == 0) {
                        t0();
                    }
                    return this.f16134v;
                }
                int iD = this.f16132t.d(this.A);
                this.f16134v = iD;
                this.f16133u = 1;
                return iD;
            }
            if ((i6 & 1) == 0) {
                t0();
            }
        }
        return this.f16134v;
    }

    public abstract void c0();

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        if (this.f16122j) {
            return;
        }
        this.f16123k = Math.max(this.f16123k, this.f16124l);
        this.f16122j = true;
        try {
            c0();
        } finally {
            k0();
        }
    }

    public final Object e0() {
        if ((h.INCLUDE_SOURCE_IN_LOCATION.f14834h & this.f14835e) != 0) {
            return this.f16121i.f17446a;
        }
        return null;
    }

    public final void f0() {
        if (this.f16130r.d()) {
            return;
        }
        String str = this.f16130r.b() ? "Array" : "Object";
        n5.b bVar = this.f16130r;
        m0(String.format(": expected close marker for %s (start marker at %s)", str, new f(e0(), -1L, -1L, bVar.f18066g, bVar.f18067h)));
        throw null;
    }

    public final void g0(char c3) throws j5.g {
        if (a0(h.ALLOW_BACKSLASH_ESCAPING_ANY_CHARACTER)) {
            return;
        }
        if (c3 == '\'' && a0(h.ALLOW_SINGLE_QUOTES)) {
            return;
        }
        l0("Unrecognized character escape " + d0(c3));
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:60:0x00c3 A[Catch: NumberFormatException -> 0x0104, TryCatch #3 {NumberFormatException -> 0x0104, blocks: (B:36:0x0088, B:40:0x0094, B:42:0x0098, B:44:0x009c, B:46:0x00a1, B:60:0x00c3, B:68:0x00d8, B:69:0x00e3, B:73:0x00f2, B:72:0x00ee, B:77:0x00fa, B:78:0x00ff, B:79:0x0100, B:80:0x0103, B:53:0x00ae, B:57:0x00bd, B:45:0x009f), top: B:136:0x0088 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:71:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:72:0x00ee A[Catch: NumberFormatException -> 0x0104, TryCatch #3 {NumberFormatException -> 0x0104, blocks: (B:36:0x0088, B:40:0x0094, B:42:0x0098, B:44:0x009c, B:46:0x00a1, B:60:0x00c3, B:68:0x00d8, B:69:0x00e3, B:73:0x00f2, B:72:0x00ee, B:77:0x00fa, B:78:0x00ff, B:79:0x0100, B:80:0x0103, B:53:0x00ae, B:57:0x00bd, B:45:0x009f), top: B:136:0x0088 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x00fa A[Catch: NumberFormatException -> 0x0104, TryCatch #3 {NumberFormatException -> 0x0104, blocks: (B:36:0x0088, B:40:0x0094, B:42:0x0098, B:44:0x009c, B:46:0x00a1, B:60:0x00c3, B:68:0x00d8, B:69:0x00e3, B:73:0x00f2, B:72:0x00ee, B:77:0x00fa, B:78:0x00ff, B:79:0x0100, B:80:0x0103, B:53:0x00ae, B:57:0x00bd, B:45:0x009f), top: B:136:0x0088 }] */
    /* JADX WARN: Code duplicated, block: B:79:0x0100 A[Catch: NumberFormatException -> 0x0104, TryCatch #3 {NumberFormatException -> 0x0104, blocks: (B:36:0x0088, B:40:0x0094, B:42:0x0098, B:44:0x009c, B:46:0x00a1, B:60:0x00c3, B:68:0x00d8, B:69:0x00e3, B:73:0x00f2, B:72:0x00ee, B:77:0x00fa, B:78:0x00ff, B:79:0x0100, B:80:0x0103, B:53:0x00ae, B:57:0x00bd, B:45:0x009f), top: B:136:0x0088 }] */
    public final void j0(int i6) {
        BigDecimal bigDecimal;
        char[] cArr;
        char[] cArr2;
        double d3;
        long jB;
        long jB2;
        char[] cArr3;
        l lVar = this.f16120h;
        l lVar2 = l.VALUE_NUMBER_INT;
        boolean z2 = false;
        g gVar = this.f16132t;
        if (lVar != lVar2) {
            if (lVar != l.VALUE_NUMBER_FLOAT) {
                throw new j5.g(this, String.format("Current token (%s) not numeric, can not use numeric value accessors", lVar));
            }
            try {
                if (i6 != 16) {
                    String strE = gVar.e();
                    String str = m5.g.f17460a;
                    this.f16135x = "2.2250738585072012e-308".equals(strE) ? Double.MIN_VALUE : Double.parseDouble(strE);
                    this.f16133u = 8;
                    return;
                }
                char[] cArr4 = gVar.f19726k;
                if (cArr4 != null) {
                    String str2 = m5.g.f17460a;
                    int length = cArr4.length;
                    try {
                        bigDecimal = new BigDecimal(cArr4, 0, length);
                    } catch (NumberFormatException unused) {
                        throw new NumberFormatException("Value \"" + new String(cArr4, 0, length) + "\" can not be represented as BigDecimal");
                    }
                } else {
                    int i10 = gVar.f19718c;
                    if (i10 >= 0 && (cArr2 = gVar.f19717b) != null) {
                        int i11 = gVar.f19719d;
                        String str3 = m5.g.f17460a;
                        try {
                            bigDecimal = new BigDecimal(cArr2, i10, i11);
                        } catch (NumberFormatException unused2) {
                            throw new NumberFormatException("Value \"" + new String(cArr2, i10, i11) + "\" can not be represented as BigDecimal");
                        }
                    } else if (gVar.f19722g != 0 || (cArr = gVar.f19723h) == null) {
                        char[] cArrC = gVar.c();
                        String str4 = m5.g.f17460a;
                        int length2 = cArrC.length;
                        try {
                            bigDecimal = new BigDecimal(cArrC, 0, length2);
                        } catch (NumberFormatException unused3) {
                            throw new NumberFormatException("Value \"" + new String(cArrC, 0, length2) + "\" can not be represented as BigDecimal");
                        }
                    } else {
                        int i12 = gVar.f19724i;
                        String str5 = m5.g.f17460a;
                        try {
                            bigDecimal = new BigDecimal(cArr, 0, i12);
                        } catch (NumberFormatException unused4) {
                            throw new NumberFormatException("Value \"" + new String(cArr, 0, i12) + "\" can not be represented as BigDecimal");
                        }
                    }
                }
                this.f16137z = bigDecimal;
                this.f16133u = 16;
                return;
            } catch (NumberFormatException e3) {
                throw new j5.g(this, "Malformed numeric value (" + i0(gVar.e()) + ")", e3);
            }
        }
        int i13 = this.B;
        if (i13 <= 9) {
            this.f16134v = gVar.d(this.A);
            this.f16133u = 1;
            return;
        }
        if (i13 <= 18) {
            boolean z3 = this.A;
            int i14 = gVar.f19718c;
            if (i14 < 0 || (cArr3 = gVar.f19717b) == null) {
                if (z3) {
                    jB2 = m5.g.b(gVar.f19723h, 1, gVar.f19724i - 1);
                    jB = -jB2;
                } else {
                    jB = m5.g.b(gVar.f19723h, 0, gVar.f19724i);
                }
            } else if (z3) {
                jB2 = m5.g.b(cArr3, i14 + 1, gVar.f19719d - 1);
                jB = -jB2;
            } else {
                jB = m5.g.b(cArr3, i14, gVar.f19719d);
            }
            if (i13 == 10) {
                if (this.A) {
                    if (jB >= -2147483648L) {
                        this.f16134v = (int) jB;
                        this.f16133u = 1;
                        return;
                    }
                } else if (jB <= 2147483647L) {
                    this.f16134v = (int) jB;
                    this.f16133u = 1;
                    return;
                }
            }
            this.w = jB;
            this.f16133u = 2;
            return;
        }
        String strE2 = gVar.e();
        try {
            int i15 = this.B;
            char[] cArrJ = gVar.j();
            int i16 = gVar.f19718c;
            if (i16 < 0) {
                i16 = 0;
            }
            boolean z9 = this.A;
            if (z9) {
                i16++;
            }
            String str6 = z9 ? m5.g.f17460a : m5.g.f17461b;
            int length3 = str6.length();
            if (i15 >= length3) {
                if (i15 <= length3) {
                    int i17 = 0;
                    while (true) {
                        if (i17 < length3) {
                            int iCharAt = cArrJ[i16 + i17] - str6.charAt(i17);
                            if (iCharAt == 0) {
                                i17++;
                            } else if (iCharAt >= 0) {
                                break;
                            }
                        }
                    }
                }
                if (z2) {
                    this.w = Long.parseLong(strE2);
                    this.f16133u = 2;
                    return;
                }
                if (i6 != 1 && i6 != 2) {
                    if (i6 != 8 && i6 != 32) {
                        this.f16136y = new BigInteger(strE2);
                        this.f16133u = 4;
                        return;
                    }
                    String str7 = m5.g.f17460a;
                    if ("2.2250738585072012e-308".equals(strE2)) {
                        d3 = Double.MIN_VALUE;
                    } else {
                        d3 = Double.parseDouble(strE2);
                    }
                    this.f16135x = d3;
                    this.f16133u = 8;
                    return;
                }
                if (i6 == 1) {
                    w0(strE2);
                    throw null;
                }
                l lVar3 = l.NOT_AVAILABLE;
                v0(strE2);
                throw null;
            }
            z2 = true;
            if (z2) {
                this.w = Long.parseLong(strE2);
                this.f16133u = 2;
                return;
            }
            if (i6 != 1) {
                if (i6 != 8) {
                    this.f16136y = new BigInteger(strE2);
                    this.f16133u = 4;
                    return;
                }
                String str8 = m5.g.f17460a;
                if ("2.2250738585072012e-308".equals(strE2)) {
                    d3 = Double.MIN_VALUE;
                } else {
                    d3 = Double.parseDouble(strE2);
                }
                this.f16135x = d3;
                this.f16133u = 8;
                return;
            }
            if (i6 == 1) {
                w0(strE2);
                throw null;
            }
            l lVar4 = l.NOT_AVAILABLE;
            v0(strE2);
            throw null;
        } catch (NumberFormatException e10) {
            throw new j5.g(this, "Malformed numeric value (" + i0(strE2) + ")", e10);
        }
    }

    public void k0() {
        g gVar = this.f16132t;
        p5.a aVar = gVar.f19716a;
        if (aVar == null) {
            gVar.f19718c = -1;
            gVar.f19724i = 0;
            gVar.f19719d = 0;
            gVar.f19717b = null;
            gVar.f19725j = null;
            gVar.f19726k = null;
            if (gVar.f19721f) {
                gVar.b();
                return;
            }
            return;
        }
        if (gVar.f19723h != null) {
            gVar.f19718c = -1;
            gVar.f19724i = 0;
            gVar.f19719d = 0;
            gVar.f19717b = null;
            gVar.f19725j = null;
            gVar.f19726k = null;
            if (gVar.f19721f) {
                gVar.b();
            }
            char[] cArr = gVar.f19723h;
            gVar.f19723h = null;
            aVar.f19694b.set(2, cArr);
        }
    }

    public final void l0(String str) throws j5.g {
        throw new j5.g(this, str);
    }

    public final void m0(String str) throws d {
        throw new d(this, e.q("Unexpected end-of-input", str));
    }

    public final void n0(l lVar) throws d {
        String str;
        if (lVar != l.VALUE_STRING) {
            str = (lVar == l.VALUE_NUMBER_INT || lVar == l.VALUE_NUMBER_FLOAT) ? " in a Number value" : " in a value";
        } else {
            str = " in a String value";
        }
        m0(str);
        throw null;
    }

    public final void o0(char c3, int i6) throws j5.g {
        n5.b bVar = this.f16130r;
        l0(String.format("Unexpected close marker '%s': expected '%c' (for %s starting at %s)", Character.valueOf((char) i6), Character.valueOf(c3), bVar.e(), new f(e0(), -1L, -1L, bVar.f18066g, bVar.f18067h)));
        throw null;
    }

    public final void p0(int i6, String str) throws j5.g {
        if (i6 < 0) {
            m0(" in " + this.f16120h);
            throw null;
        }
        String strK = String.format("Unexpected character (%s)", d0(i6));
        if (str != null) {
            strK = com.honeyspace.ui.common.parser.a.k(strK, ": ", str);
        }
        l0(strK);
        throw null;
    }

    public final void q0(int i6) throws j5.g {
        l0("Illegal character (" + d0((char) i6) + "): only regular white space (\\r, \\n, \\t) is allowed between tokens");
        throw null;
    }

    public final void r0(int i6, String str) throws j5.g {
        if (!a0(h.ALLOW_UNQUOTED_CONTROL_CHARS) || i6 > 32) {
            l0("Illegal unquoted character (" + d0((char) i6) + "): has to be escaped using backslash to be included in " + str);
            throw null;
        }
    }

    public final String s0() {
        return a0(h.ALLOW_NON_NUMERIC_NUMBERS) ? "(JSON String, Number (or 'NaN'/'INF'/'+INF'), Array, Object or token 'null', 'true' or 'false')" : "(JSON String, Number, Array, Object or token 'null', 'true' or 'false')";
    }

    public final void t0() throws l5.a {
        int i6 = this.f16133u;
        if ((i6 & 2) != 0) {
            long j10 = this.w;
            int i10 = (int) j10;
            if (i10 != j10) {
                v0(Z());
                throw null;
            }
            this.f16134v = i10;
        } else if ((i6 & 4) != 0) {
            if (D.compareTo(this.f16136y) > 0 || E.compareTo(this.f16136y) < 0) {
                String strZ = Z();
                l lVar = l.NOT_AVAILABLE;
                v0(strZ);
                throw null;
            }
            this.f16134v = this.f16136y.intValue();
        } else if ((i6 & 8) != 0) {
            double d3 = this.f16135x;
            if (d3 < -2.147483648E9d || d3 > 2.147483647E9d) {
                String strZ2 = Z();
                l lVar2 = l.NOT_AVAILABLE;
                v0(strZ2);
                throw null;
            }
            this.f16134v = (int) d3;
        } else {
            if ((i6 & 16) == 0) {
                p5.i.a();
                throw null;
            }
            if (J.compareTo(this.f16137z) > 0 || K.compareTo(this.f16137z) < 0) {
                String strZ3 = Z();
                l lVar3 = l.NOT_AVAILABLE;
                v0(strZ3);
                throw null;
            }
            this.f16134v = this.f16137z.intValue();
        }
        this.f16133u |= 1;
    }

    public final void v0(String str) throws l5.a {
        throw new l5.a(this, String.format("Numeric value (%s) out of range of int (%d - %s)", h0(str), Integer.MIN_VALUE, Integer.MAX_VALUE));
    }

    public final void w0(String str) throws l5.a {
        l lVar = l.NOT_AVAILABLE;
        throw new l5.a(this, String.format("Numeric value (%s) out of range of long (%d - %s)", h0(str), Long.MIN_VALUE, Long.MAX_VALUE));
    }

    public final void x0() {
        w0(Z());
        throw null;
    }

    public final void y0(int i6, String str) throws j5.g {
        l0(String.format("Unexpected character (%s) in numeric value", d0(i6)) + ": " + str);
        throw null;
    }

    public final l z0(String str, double d3) {
        g gVar = this.f16132t;
        gVar.f19717b = null;
        gVar.f19718c = -1;
        gVar.f19719d = 0;
        gVar.f19725j = str;
        gVar.f19726k = null;
        if (gVar.f19721f) {
            gVar.b();
        }
        gVar.f19724i = 0;
        this.f16135x = d3;
        this.f16133u = 8;
        return l.VALUE_NUMBER_FLOAT;
    }
}
