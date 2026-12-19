package n5;

import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.constants.ParserConstants;
import j5.h;
import j5.l;
import java.io.IOException;
import java.io.Reader;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public final class d extends k5.b {
    public static final int R = h.ALLOW_TRAILING_COMMA.f14834h;
    public static final int S = h.ALLOW_NUMERIC_LEADING_ZEROS.f14834h;
    public static final int T = h.ALLOW_NON_NUMERIC_NUMBERS.f14834h;
    public static final int U = h.ALLOW_MISSING_VALUES.f14834h;
    public static final int V = h.ALLOW_SINGLE_QUOTES.f14834h;
    public static final int W = h.ALLOW_UNQUOTED_FIELD_NAMES.f14834h;
    public static final int X = h.ALLOW_COMMENTS.f14834h;
    public static final int Y = h.ALLOW_YAML_COMMENTS.f14834h;
    public static final int[] Z = m5.b.f17439c;
    public Reader L;
    public char[] M;
    public final boolean N;
    public final o5.e O;
    public final int P;
    public boolean Q;

    public d(m5.c cVar, int i6, o5.e eVar, char[] cArr, int i10, int i11, boolean z2) {
        super(cVar, i6);
        this.L = null;
        this.M = cArr;
        this.f16123k = i10;
        this.f16124l = i11;
        this.O = eVar;
        this.P = eVar.f18584c;
        this.N = z2;
    }

    public final void B0(int i6) throws j5.g {
        if (i6 == 93) {
            int i10 = this.f16123k;
            this.f16128p = this.f16126n;
            this.f16129q = i10 - this.f16127o;
            if (!this.f16130r.b()) {
                o0('}', i6);
                throw null;
            }
            this.f16130r = this.f16130r.f18062c;
            this.f16120h = l.END_ARRAY;
        }
        if (i6 == 125) {
            int i11 = this.f16123k;
            this.f16128p = this.f16126n;
            this.f16129q = i11 - this.f16127o;
            if (!this.f16130r.c()) {
                o0(']', i6);
                throw null;
            }
            this.f16130r = this.f16130r.f18062c;
            this.f16120h = l.END_OBJECT;
        }
    }

    public final char C0() throws j5.g {
        if (this.f16123k >= this.f16124l && !E0()) {
            l lVar = l.NOT_AVAILABLE;
            m0(" in character escape sequence");
            throw null;
        }
        char[] cArr = this.M;
        int i6 = this.f16123k;
        this.f16123k = i6 + 1;
        char c3 = cArr[i6];
        if (c3 == '\"' || c3 == '/' || c3 == '\\') {
            return c3;
        }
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
            g0(c3);
            return c3;
        }
        int i10 = 0;
        for (int i11 = 0; i11 < 4; i11++) {
            if (this.f16123k >= this.f16124l && !E0()) {
                l lVar2 = l.NOT_AVAILABLE;
                m0(" in character escape sequence");
                throw null;
            }
            char[] cArr2 = this.M;
            int i12 = this.f16123k;
            this.f16123k = i12 + 1;
            char c7 = cArr2[i12];
            int i13 = m5.b.f17445i[c7 & 255];
            if (i13 < 0) {
                p0(c7, "expected a hex-digit for character escape sequence");
                throw null;
            }
            i10 = (i10 << 4) | i13;
        }
        return (char) i10;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: InitCodeVariables
        jadx.core.utils.exceptions.JadxRuntimeException: Several immutable types in one variable: [int, char], vars: [r12v0 ??, r12v1 ??, r12v4 ??]
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVarType(InitCodeVariables.java:107)
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVar(InitCodeVariables.java:83)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:74)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:57)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVars(InitCodeVariables.java:45)
        	at jadx.core.dex.visitors.InitCodeVariables.visit(InitCodeVariables.java:29)
        */
    public final j5.l D0(
    /*  JADX ERROR: JadxRuntimeException in pass: InitCodeVariables
        jadx.core.utils.exceptions.JadxRuntimeException: Several immutable types in one variable: [int, char], vars: [r12v0 ??, r12v1 ??, r12v4 ??]
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVarType(InitCodeVariables.java:107)
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVar(InitCodeVariables.java:83)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:74)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:57)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVars(InitCodeVariables.java:45)
        */
    /*  JADX ERROR: Method generation error
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r12v0 ??
        	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
        	at jadx.core.codegen.MethodGen.addMethodArguments(MethodGen.java:215)
        	at jadx.core.codegen.MethodGen.addDefinition(MethodGen.java:150)
        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:415)
        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
        	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
        */

    public final boolean E0() throws IOException {
        int i6 = this.f16124l;
        Reader reader = this.L;
        if (reader != null) {
            char[] cArr = this.M;
            int i10 = reader.read(cArr, 0, cArr.length);
            if (i10 > 0) {
                this.f16123k = 0;
                this.f16124l = i10;
                this.f16125m += (long) i6;
                this.f16127o -= i6;
                return true;
            }
            c0();
            if (i10 == 0) {
                throw new IOException("Reader returned 0 characters when trying to read " + this.f16124l);
            }
        }
        return false;
    }

    public final void F0(int i6, String str) throws j5.g {
        int i10;
        char c3;
        int length = str.length();
        if (this.f16123k + length < this.f16124l) {
            while (this.M[this.f16123k] == str.charAt(i6)) {
                int i11 = this.f16123k + 1;
                this.f16123k = i11;
                i6++;
                if (i6 >= length) {
                    char c7 = this.M[i11];
                    if (c7 < '0' || c7 == ']' || c7 == '}' || !Character.isJavaIdentifierPart(c7)) {
                        return;
                    }
                    J0(str.substring(0, i6), s0());
                    throw null;
                }
            }
            J0(str.substring(0, i6), s0());
            throw null;
        }
        int length2 = str.length();
        do {
            if ((this.f16123k >= this.f16124l && !E0()) || this.M[this.f16123k] != str.charAt(i6)) {
                J0(str.substring(0, i6), s0());
                throw null;
            }
            i10 = this.f16123k + 1;
            this.f16123k = i10;
            i6++;
        } while (i6 < length2);
        if ((i10 < this.f16124l || E0()) && (c3 = this.M[this.f16123k]) >= '0' && c3 != ']' && c3 != '}' && Character.isJavaIdentifierPart(c3)) {
            J0(str.substring(0, i6), s0());
            throw null;
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: InitCodeVariables
        jadx.core.utils.exceptions.JadxRuntimeException: Several immutable types in one variable: [int, char], vars: [r8v0 ??, r8v1 ??, r8v14 ??, r8v9 ??, r8v5 ??, r8v4 ??, r8v3 ??, r8v8 ??, r8v7 ??]
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVarType(InitCodeVariables.java:107)
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVar(InitCodeVariables.java:83)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:74)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:57)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVars(InitCodeVariables.java:45)
        	at jadx.core.dex.visitors.InitCodeVariables.visit(InitCodeVariables.java:29)
        */
    public final j5.l G0(
    /*  JADX ERROR: JadxRuntimeException in pass: InitCodeVariables
        jadx.core.utils.exceptions.JadxRuntimeException: Several immutable types in one variable: [int, char], vars: [r8v0 ??, r8v1 ??, r8v14 ??, r8v9 ??, r8v5 ??, r8v4 ??, r8v3 ??, r8v8 ??, r8v7 ??]
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVarType(InitCodeVariables.java:107)
        	at jadx.core.dex.visitors.InitCodeVariables.setCodeVar(InitCodeVariables.java:83)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:74)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVar(InitCodeVariables.java:57)
        	at jadx.core.dex.visitors.InitCodeVariables.initCodeVars(InitCodeVariables.java:45)
        */
    /*  JADX ERROR: Method generation error
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r8v0 ??
        	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
        	at jadx.core.codegen.MethodGen.addMethodArguments(MethodGen.java:215)
        	at jadx.core.codegen.MethodGen.addDefinition(MethodGen.java:150)
        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:415)
        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
        	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:261)
        */

    public final String H0(int i6, int i10, int i11) throws j5.g {
        char[] cArr = this.M;
        int i12 = this.f16123k - i6;
        p5.g gVar = this.f16132t;
        gVar.k(cArr, i6, i12);
        char[] cArrI = gVar.i();
        int i13 = gVar.f19724i;
        while (true) {
            if (this.f16123k >= this.f16124l && !E0()) {
                l lVar = l.NOT_AVAILABLE;
                m0(" in field name");
                throw null;
            }
            char[] cArr2 = this.M;
            int i14 = this.f16123k;
            this.f16123k = i14 + 1;
            char cC0 = cArr2[i14];
            if (cC0 <= '\\') {
                if (cC0 == '\\') {
                    cC0 = C0();
                } else if (cC0 <= i11) {
                    if (cC0 == i11) {
                        gVar.f19724i = i13;
                        char[] cArrJ = gVar.j();
                        int i15 = gVar.f19718c;
                        return this.O.b(i15 >= 0 ? i15 : 0, gVar.l(), i10, cArrJ);
                    }
                    if (cC0 < ' ') {
                        r0(cC0, FlagManager.EXTRA_NAME);
                    }
                }
            }
            i10 = (i10 * 33) + cC0;
            int i16 = i13 + 1;
            cArrI[i13] = cC0;
            if (i16 >= cArrI.length) {
                cArrI = gVar.h();
                i13 = 0;
            } else {
                i13 = i16;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:47:0x008f A[EDGE_INSN: B:47:0x008f->B:48:0x0090 BREAK  A[LOOP:0: B:34:0x006b->B:142:?]] */
    public final l I0(int i6, boolean z2) throws j5.g {
        int i10;
        char cR0;
        boolean z3;
        int i11;
        char cR1;
        char cR2;
        int i12;
        char c3;
        this.f16123k = z2 ? i6 + 1 : i6;
        p5.g gVar = this.f16132t;
        char[] cArrF = gVar.f();
        if (z2) {
            cArrF[0] = '-';
            i10 = 1;
        } else {
            i10 = 0;
        }
        int i13 = this.f16123k;
        if (i13 < this.f16124l) {
            char[] cArr = this.M;
            this.f16123k = i13 + 1;
            cR0 = cArr[i13];
        } else {
            l lVar = l.NOT_AVAILABLE;
            cR0 = R0("No digit following minus sign");
        }
        if (cR0 == '0') {
            int i14 = this.f16123k;
            int i15 = this.f16124l;
            if ((i14 < i15 && ((c3 = this.M[i14]) < '0' || c3 > '9')) || (i14 >= i15 && !E0())) {
                cR0 = '0';
                break;
            }
            char[] cArr2 = this.M;
            int i16 = this.f16123k;
            cR0 = cArr2[i16];
            if (cR0 < '0' || cR0 > '9') {
                cR0 = '0';
                break;
            }
            if ((this.f14835e & S) == 0) {
                l0("Invalid numeric value: Leading zeroes not allowed");
                throw null;
            }
            this.f16123k = i16 + 1;
            if (cR0 == '0') {
                do {
                    if (this.f16123k >= this.f16124l && !E0()) {
                        break;
                    }
                    char[] cArr3 = this.M;
                    int i17 = this.f16123k;
                    cR0 = cArr3[i17];
                    if (cR0 < '0' || cR0 > '9') {
                        cR0 = '0';
                        break;
                    }
                    this.f16123k = i17 + 1;
                } while (cR0 == '0');
            }
        }
        int i18 = 0;
        while (true) {
            if (cR0 >= '0' && cR0 <= '9') {
                i18++;
                if (i10 >= cArrF.length) {
                    cArrF = gVar.h();
                    i10 = 0;
                }
                int i19 = i10 + 1;
                cArrF[i10] = cR0;
                if (this.f16123k >= this.f16124l && !E0()) {
                    cR0 = 0;
                    i10 = i19;
                    z3 = true;
                    break;
                }
                char[] cArr4 = this.M;
                int i20 = this.f16123k;
                this.f16123k = i20 + 1;
                cR0 = cArr4[i20];
                i10 = i19;
            } else {
                z3 = false;
                break;
            }
        }
        if (i18 == 0) {
            return D0(cR0, z2);
        }
        if (cR0 == '.') {
            if (i10 >= cArrF.length) {
                cArrF = gVar.h();
                i10 = 0;
            }
            cArrF[i10] = cR0;
            i10++;
            i11 = 0;
            while (true) {
                if (this.f16123k >= this.f16124l && !E0()) {
                    z3 = true;
                    break;
                }
                char[] cArr5 = this.M;
                int i21 = this.f16123k;
                this.f16123k = i21 + 1;
                cR0 = cArr5[i21];
                if (cR0 < '0' || cR0 > '9') {
                    break;
                }
                i11++;
                if (i10 >= cArrF.length) {
                    cArrF = gVar.h();
                    i10 = 0;
                }
                cArrF[i10] = cR0;
                i10++;
            }
            if (i11 == 0) {
                y0(cR0, "Decimal point not followed by a digit");
                throw null;
            }
        } else {
            i11 = 0;
        }
        if (cR0 == 'e' || cR0 == 'E') {
            if (i10 >= cArrF.length) {
                cArrF = gVar.h();
                i10 = 0;
            }
            int i22 = i10 + 1;
            cArrF[i10] = cR0;
            int i23 = this.f16123k;
            if (i23 < this.f16124l) {
                char[] cArr6 = this.M;
                this.f16123k = i23 + 1;
                cR1 = cArr6[i23];
            } else {
                cR1 = R0("expected a digit for number exponent");
            }
            if (cR1 == '-' || cR1 == '+') {
                if (i22 >= cArrF.length) {
                    cArrF = gVar.h();
                    i22 = 0;
                }
                int i24 = i22 + 1;
                cArrF[i22] = cR1;
                int i25 = this.f16123k;
                if (i25 < this.f16124l) {
                    char[] cArr7 = this.M;
                    this.f16123k = i25 + 1;
                    cR2 = cArr7[i25];
                } else {
                    cR2 = R0("expected a digit for number exponent");
                }
                cR1 = cR2;
                i22 = i24;
            }
            cR0 = cR1;
            i12 = 0;
            while (true) {
                if (cR0 <= '9' && cR0 >= '0') {
                    i12++;
                    if (i22 >= cArrF.length) {
                        cArrF = gVar.h();
                        i22 = 0;
                    }
                    i10 = i22 + 1;
                    cArrF[i22] = cR0;
                    if (this.f16123k >= this.f16124l && !E0()) {
                        z3 = true;
                        break;
                    }
                    char[] cArr8 = this.M;
                    int i26 = this.f16123k;
                    this.f16123k = i26 + 1;
                    cR0 = cArr8[i26];
                    i22 = i10;
                } else {
                    i10 = i22;
                    break;
                }
            }
            if (i12 == 0) {
                y0(cR0, "Exponent indicator not followed by a digit");
                throw null;
            }
        } else {
            i12 = 0;
        }
        if (!z3) {
            this.f16123k--;
            if (this.f16130r.d()) {
                Q0(cR0);
            }
        }
        gVar.f19724i = i10;
        if (i11 < 1 && i12 < 1) {
            return A0(i18, z2);
        }
        this.A = z2;
        this.B = i18;
        this.f16133u = 0;
        return l.VALUE_NUMBER_FLOAT;
    }

    public final void J0(String str, String str2) throws j5.g {
        StringBuilder sb2 = new StringBuilder(str);
        do {
            if (this.f16123k < this.f16124l || E0()) {
                char c3 = this.M[this.f16123k];
                if (Character.isJavaIdentifierPart(c3)) {
                    this.f16123k++;
                    sb2.append(c3);
                }
            }
            throw new j5.g(this, String.format("Unrecognized token '%s': was expecting %s", sb2, str2));
        } while (sb2.length() < 256);
        sb2.append("...");
        throw new j5.g(this, String.format("Unrecognized token '%s': was expecting %s", sb2, str2));
    }

    public final int K0() throws j5.g {
        while (true) {
            if (this.f16123k >= this.f16124l && !E0()) {
                throw new j5.g(this, "Unexpected end-of-input within/between " + this.f16130r.e() + " entries");
            }
            char[] cArr = this.M;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            char c3 = cArr[i6];
            boolean z2 = true;
            if (c3 > ' ') {
                if (c3 != '/') {
                    if (c3 == '#') {
                        if ((this.f14835e & Y) == 0) {
                            z2 = false;
                        } else {
                            O0();
                        }
                        if (z2) {
                        }
                    }
                    return c3;
                }
                N0();
            } else if (c3 >= ' ') {
                continue;
            } else if (c3 == '\n') {
                this.f16126n++;
                this.f16127o = i10;
            } else if (c3 == '\r') {
                L0();
            } else if (c3 != '\t') {
                q0(c3);
                throw null;
            }
        }
    }

    public final void L0() {
        if (this.f16123k < this.f16124l || E0()) {
            char[] cArr = this.M;
            int i6 = this.f16123k;
            if (cArr[i6] == '\n') {
                this.f16123k = i6 + 1;
            }
        }
        this.f16126n++;
        this.f16127o = this.f16123k;
    }

    public final int M0(boolean z2) throws j5.g {
        boolean z3;
        while (true) {
            if (this.f16123k >= this.f16124l && !E0()) {
                m0(" within/between " + this.f16130r.e() + " entries");
                throw null;
            }
            char[] cArr = this.M;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            char c3 = cArr[i6];
            if (c3 > ' ') {
                if (c3 == '/') {
                    N0();
                } else {
                    if (c3 == '#') {
                        if ((this.f14835e & Y) == 0) {
                            z3 = false;
                        } else {
                            O0();
                            z3 = true;
                        }
                        if (z3) {
                            continue;
                        }
                    }
                    if (z2) {
                        return c3;
                    }
                    if (c3 != ':') {
                        p0(c3, "was expecting a colon to separate field name and value");
                        throw null;
                    }
                    z2 = true;
                }
            } else if (c3 >= ' ') {
                continue;
            } else if (c3 == '\n') {
                this.f16126n++;
                this.f16127o = i10;
            } else if (c3 == '\r') {
                L0();
            } else if (c3 != '\t') {
                q0(c3);
                throw null;
            }
        }
    }

    @Override // j5.i
    public final j5.f N() {
        return new j5.f(e0(), -1L, this.f16125m + ((long) this.f16123k), this.f16126n, (this.f16123k - this.f16127o) + 1);
    }

    public final void N0() throws j5.g {
        if ((this.f14835e & X) == 0) {
            p0(47, "maybe a (non-standard) comment? (not recognized as one since Feature 'ALLOW_COMMENTS' not enabled for parser)");
            throw null;
        }
        if (this.f16123k >= this.f16124l && !E0()) {
            m0(" in a comment");
            throw null;
        }
        char[] cArr = this.M;
        int i6 = this.f16123k;
        this.f16123k = i6 + 1;
        char c3 = cArr[i6];
        if (c3 == '/') {
            O0();
            return;
        }
        if (c3 != '*') {
            p0(c3, "was expecting either '*' or '/' for a comment");
            throw null;
        }
        while (true) {
            if (this.f16123k >= this.f16124l && !E0()) {
                break;
            }
            char[] cArr2 = this.M;
            int i10 = this.f16123k;
            int i11 = i10 + 1;
            this.f16123k = i11;
            char c7 = cArr2[i10];
            if (c7 <= '*') {
                if (c7 == '*') {
                    if (i11 >= this.f16124l && !E0()) {
                        break;
                    }
                    char[] cArr3 = this.M;
                    int i12 = this.f16123k;
                    if (cArr3[i12] == '/') {
                        this.f16123k = i12 + 1;
                        return;
                    }
                } else if (c7 >= ' ') {
                    continue;
                } else if (c7 == '\n') {
                    this.f16126n++;
                    this.f16127o = i11;
                } else if (c7 == '\r') {
                    L0();
                } else if (c7 != '\t') {
                    q0(c7);
                    throw null;
                }
            }
        }
        m0(" in a comment");
        throw null;
    }

    public final void O0() throws j5.g {
        while (true) {
            if (this.f16123k >= this.f16124l && !E0()) {
                return;
            }
            char[] cArr = this.M;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            char c3 = cArr[i6];
            if (c3 < ' ') {
                if (c3 == '\n') {
                    this.f16126n++;
                    this.f16127o = i10;
                    return;
                } else if (c3 == '\r') {
                    L0();
                    return;
                } else if (c3 != '\t') {
                    q0(c3);
                    throw null;
                }
            }
        }
    }

    public final int P0() throws j5.g {
        while (true) {
            if (this.f16123k >= this.f16124l && !E0()) {
                f0();
                return -1;
            }
            char[] cArr = this.M;
            int i6 = this.f16123k;
            int i10 = i6 + 1;
            this.f16123k = i10;
            char c3 = cArr[i6];
            boolean z2 = true;
            if (c3 > ' ') {
                if (c3 != '/') {
                    if (c3 == '#') {
                        if ((this.f14835e & Y) == 0) {
                            z2 = false;
                        } else {
                            O0();
                        }
                        if (z2) {
                        }
                    }
                    return c3;
                }
                N0();
            } else if (c3 == ' ') {
                continue;
            } else if (c3 == '\n') {
                this.f16126n++;
                this.f16127o = i10;
            } else if (c3 == '\r') {
                L0();
            } else if (c3 != '\t') {
                q0(c3);
                throw null;
            }
        }
    }

    public final void Q0(int i6) throws j5.g {
        int i10 = this.f16123k + 1;
        this.f16123k = i10;
        if (i6 != 9) {
            if (i6 == 10) {
                this.f16126n++;
                this.f16127o = i10;
            } else if (i6 == 13) {
                L0();
            } else {
                if (i6 == 32) {
                    return;
                }
                p0(i6, "Expected space separating root-level values");
                throw null;
            }
        }
    }

    public final char R0(String str) throws m5.d {
        if (this.f16123k >= this.f16124l && !E0()) {
            m0(str);
            throw null;
        }
        char[] cArr = this.M;
        int i6 = this.f16123k;
        this.f16123k = i6 + 1;
        return cArr[i6];
    }

    /* JADX WARN: Code duplicated, block: B:19:0x004d  */
    /* JADX WARN: Code duplicated, block: B:20:0x0051  */
    /* JADX WARN: Code duplicated, block: B:22:0x0055  */
    /* JADX WARN: Code duplicated, block: B:25:0x0063  */
    /* JADX WARN: Code duplicated, block: B:28:0x0072  */
    /* JADX WARN: Code duplicated, block: B:29:0x007b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:30:0x007d  */
    /* JADX WARN: Code duplicated, block: B:47:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:49:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:50:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:52:0x00da  */
    /* JADX WARN: Code duplicated, block: B:55:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:77:0x00ca A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x00e7 A[SYNTHETIC] */
    @Override // j5.i
    public final String Z() throws j5.g {
        char[] cArr;
        int i6;
        int i10;
        char[] cArr2;
        int i11;
        int i12;
        char[] cArrI;
        int i13;
        int length;
        char cC0;
        l lVar = this.f16120h;
        l lVar2 = l.VALUE_STRING;
        p5.g gVar = this.f16132t;
        if (lVar != lVar2) {
            if (lVar == null) {
                return null;
            }
            int i14 = lVar.f14854j;
            if (i14 != 5) {
                return (i14 == 6 || i14 == 7 || i14 == 8) ? gVar.e() : lVar.f14851e;
            }
            return this.f16130r.f18065f;
        }
        if (this.Q) {
            this.Q = false;
            int i15 = this.f16123k;
            int i16 = this.f16124l;
            int[] iArr = Z;
            if (i15 < i16) {
                int length2 = iArr.length;
                do {
                    char[] cArr3 = this.M;
                    char c3 = cArr3[i15];
                    if (c3 >= length2 || iArr[c3] == 0) {
                        i15++;
                    } else if (c3 == '\"') {
                        int i17 = this.f16123k;
                        gVar.k(cArr3, i17, i15 - i17);
                        this.f16123k = i15 + 1;
                    }
                } while (i15 < i16);
                cArr = this.M;
                i6 = this.f16123k;
                i10 = i15 - i6;
                gVar.f19717b = null;
                gVar.f19718c = -1;
                gVar.f19719d = 0;
                gVar.f19725j = null;
                gVar.f19726k = null;
                if (gVar.f19721f) {
                    gVar.b();
                } else if (gVar.f19723h == null) {
                    gVar.f19723h = gVar.a(i10);
                }
                gVar.f19722g = 0;
                gVar.f19724i = 0;
                if (gVar.f19718c >= 0) {
                    gVar.m(i10);
                }
                gVar.f19725j = null;
                gVar.f19726k = null;
                cArr2 = gVar.f19723h;
                int length3 = cArr2.length;
                i11 = gVar.f19724i;
                i12 = length3 - i11;
                if (i12 >= i10) {
                    System.arraycopy(cArr, i6, cArr2, i11, i10);
                    gVar.f19724i += i10;
                } else {
                    if (i12 > 0) {
                        System.arraycopy(cArr, i6, cArr2, i11, i12);
                        i6 += i12;
                        i10 -= i12;
                    }
                    do {
                        gVar.g();
                        int iMin = Math.min(gVar.f19723h.length, i10);
                        System.arraycopy(cArr, i6, gVar.f19723h, 0, iMin);
                        gVar.f19724i += iMin;
                        i6 += iMin;
                        i10 -= iMin;
                    } while (i10 > 0);
                }
                this.f16123k = i15;
                cArrI = gVar.i();
                i13 = gVar.f19724i;
                length = iArr.length;
                while (true) {
                    if (this.f16123k < this.f16124l && !E0()) {
                        l lVar3 = l.NOT_AVAILABLE;
                        m0(": was expecting closing quote for a string value");
                        throw null;
                    }
                    char[] cArr4 = this.M;
                    int i18 = this.f16123k;
                    this.f16123k = i18 + 1;
                    cC0 = cArr4[i18];
                    if (cC0 < length && iArr[cC0] != 0) {
                        if (cC0 == '\"') {
                            gVar.f19724i = i13;
                        } else if (cC0 == '\\') {
                            cC0 = C0();
                        } else if (cC0 < ' ') {
                            r0(cC0, "string value");
                        }
                    }
                    if (i13 >= cArrI.length) {
                        cArrI = gVar.h();
                        i13 = 0;
                    }
                    cArrI[i13] = cC0;
                    i13++;
                }
            } else {
                cArr = this.M;
                i6 = this.f16123k;
                i10 = i15 - i6;
                gVar.f19717b = null;
                gVar.f19718c = -1;
                gVar.f19719d = 0;
                gVar.f19725j = null;
                gVar.f19726k = null;
                if (gVar.f19721f) {
                    gVar.b();
                } else if (gVar.f19723h == null) {
                    gVar.f19723h = gVar.a(i10);
                }
                gVar.f19722g = 0;
                gVar.f19724i = 0;
                if (gVar.f19718c >= 0) {
                    gVar.m(i10);
                }
                gVar.f19725j = null;
                gVar.f19726k = null;
                cArr2 = gVar.f19723h;
                int length4 = cArr2.length;
                i11 = gVar.f19724i;
                i12 = length4 - i11;
                if (i12 >= i10) {
                    System.arraycopy(cArr, i6, cArr2, i11, i10);
                    gVar.f19724i += i10;
                } else {
                    if (i12 > 0) {
                        System.arraycopy(cArr, i6, cArr2, i11, i12);
                        i6 += i12;
                        i10 -= i12;
                    }
                    do {
                        gVar.g();
                        int iMin2 = Math.min(gVar.f19723h.length, i10);
                        System.arraycopy(cArr, i6, gVar.f19723h, 0, iMin2);
                        gVar.f19724i += iMin2;
                        i6 += iMin2;
                        i10 -= iMin2;
                    } while (i10 > 0);
                }
                this.f16123k = i15;
                cArrI = gVar.i();
                i13 = gVar.f19724i;
                length = iArr.length;
                while (true) {
                    if (this.f16123k < this.f16124l) {
                    }
                    char[] cArr5 = this.M;
                    int i19 = this.f16123k;
                    this.f16123k = i19 + 1;
                    cC0 = cArr5[i19];
                    if (cC0 < length) {
                        if (cC0 == '\"') {
                            gVar.f19724i = i13;
                        } else if (cC0 == '\\') {
                            cC0 = C0();
                        } else if (cC0 < ' ') {
                            r0(cC0, "string value");
                        }
                    }
                    if (i13 >= cArrI.length) {
                        cArrI = gVar.h();
                        i13 = 0;
                    }
                    cArrI[i13] = cC0;
                    i13++;
                }
            }
        }
        return gVar.e();
    }

    /* JADX WARN: Code duplicated, block: B:167:0x0296  */
    /* JADX WARN: Code duplicated, block: B:170:0x029d  */
    /* JADX WARN: Code duplicated, block: B:172:0x02a5  */
    /* JADX WARN: Code duplicated, block: B:176:0x02b3  */
    /* JADX WARN: Code duplicated, block: B:181:0x02c4  */
    /* JADX WARN: Code duplicated, block: B:312:0x0494  */
    /* JADX WARN: Code duplicated, block: B:314:0x0499  */
    /* JADX WARN: Code duplicated, block: B:354:0x0532  */
    /* JADX WARN: Code duplicated, block: B:356:0x054a  */
    /* JADX WARN: Code duplicated, block: B:378:0x0599  */
    /* JADX WARN: Code duplicated, block: B:395:0x05cc  */
    /* JADX WARN: Code duplicated, block: B:414:0x0606  */
    /* JADX WARN: Code duplicated, block: B:480:0x027d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:482:? A[LOOP:4: B:153:0x0243->B:482:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:484:0x02b9 A[EDGE_INSN: B:484:0x02b9->B:178:0x02b9 BREAK  A[LOOP:5: B:165:0x0290->B:488:0x0290], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:485:0x02b9 A[EDGE_INSN: B:485:0x02b9->B:178:0x02b9 BREAK  A[LOOP:5: B:165:0x0290->B:488:0x0290], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:486:0x03a3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:487:0x039a A[SYNTHETIC] */
    /* JADX WARN: Code restructure failed: missing block: B:106:0x017a, code lost:
    
        if (r1 == 125(0x7d, float:1.75E-43)) goto L107;
     */
    /* JADX WARN: Instruction removed from duplicated block: B:354:0x0532, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v106, types: [int] */
    /* JADX WARN: Type inference failed for: r1v107, types: [int] */
    /* JADX WARN: Type inference failed for: r1v108, types: [char, int] */
    /* JADX WARN: Type inference failed for: r1v109, types: [int] */
    /* JADX WARN: Type inference failed for: r1v113 */
    /* JADX WARN: Type inference failed for: r1v12, types: [int] */
    /* JADX WARN: Type inference failed for: r1v129 */
    /* JADX WARN: Type inference failed for: r1v13, types: [int] */
    /* JADX WARN: Type inference failed for: r1v130 */
    /* JADX WARN: Type inference failed for: r1v131 */
    /* JADX WARN: Type inference failed for: r1v132 */
    /* JADX WARN: Type inference failed for: r1v133 */
    /* JADX WARN: Type inference failed for: r1v134 */
    /* JADX WARN: Type inference failed for: r1v135 */
    /* JADX WARN: Type inference failed for: r1v136 */
    /* JADX WARN: Type inference failed for: r1v137 */
    /* JADX WARN: Type inference failed for: r1v138 */
    /* JADX WARN: Type inference failed for: r1v139 */
    /* JADX WARN: Type inference failed for: r1v14, types: [int] */
    /* JADX WARN: Type inference failed for: r1v15, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4, types: [char, int] */
    /* JADX WARN: Type inference failed for: r1v6, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8, types: [char, int] */
    /* JADX WARN: Type inference failed for: r1v9, types: [int] */
    /* JADX WARN: Type inference failed for: r1v90 */
    /* JADX WARN: Type inference failed for: r1v91 */
    /* JADX WARN: Type inference failed for: r21v0, types: [j5.i, k5.b, n5.d] */
    @Override // j5.i
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final l b0() throws IOException {
        char cP0;
        l lVarD0;
        int i6;
        char c3;
        int i10;
        char c7;
        int i11;
        char c10;
        char[] cArrI;
        int i12;
        int length;
        char c11;
        int i13;
        int i14;
        String strB;
        char c12;
        int iM0;
        char cK0;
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
        if (this.Q) {
            this.Q = false;
            int i15 = this.f16123k;
            int i16 = this.f16124l;
            char[] cArr = this.M;
            while (true) {
                if (i15 >= i16) {
                    this.f16123k = i15;
                    if (!E0()) {
                        l lVar2 = l.NOT_AVAILABLE;
                        m0(": was expecting closing quote for a string value");
                        throw null;
                    }
                    i15 = this.f16123k;
                    i16 = this.f16124l;
                }
                int i17 = i15 + 1;
                char c13 = cArr[i15];
                if (c13 <= '\\') {
                    if (c13 == '\\') {
                        this.f16123k = i17;
                        C0();
                        i15 = this.f16123k;
                        i16 = this.f16124l;
                    } else if (c13 <= '\"') {
                        if (c13 == '\"') {
                            this.f16123k = i17;
                            break;
                        }
                        if (c13 < ' ') {
                            this.f16123k = i17;
                            r0(c13, "string value");
                        }
                    }
                }
                i15 = i17;
            }
        }
        if (this.f16123k < this.f16124l || E0()) {
            char[] cArr2 = this.M;
            int i18 = this.f16123k;
            int i19 = i18 + 1;
            this.f16123k = i19;
            cP0 = cArr2[i18];
            if (cP0 <= 32) {
                if (cP0 != 32) {
                    if (cP0 == 10) {
                        this.f16126n++;
                        this.f16127o = i19;
                    } else if (cP0 == 13) {
                        L0();
                    } else if (cP0 != 9) {
                        q0(cP0);
                        throw null;
                    }
                }
                while (true) {
                    int i20 = this.f16123k;
                    if (i20 >= this.f16124l) {
                        cP0 = P0();
                        break;
                    }
                    char[] cArr3 = this.M;
                    int i21 = i20 + 1;
                    this.f16123k = i21;
                    cP0 = cArr3[i20];
                    if (cP0 > 32) {
                        if (cP0 != 47 && cP0 != 35) {
                            break;
                        }
                        this.f16123k = i21 - 1;
                        cP0 = P0();
                        break;
                    }
                    if (cP0 != 32) {
                        if (cP0 == 10) {
                            this.f16126n++;
                            this.f16127o = i21;
                        } else if (cP0 == 13) {
                            L0();
                        } else if (cP0 != 9) {
                            q0(cP0);
                            throw null;
                        }
                    }
                }
            } else if (cP0 == 47 || cP0 == 35) {
                this.f16123k = i19 - 1;
                cP0 = P0();
            }
        } else {
            f0();
            cP0 = -1;
        }
        if (cP0 < 0) {
            close();
            this.f16120h = null;
            return null;
        }
        if (cP0 == 93 || cP0 == 125) {
            B0(cP0);
            return this.f16120h;
        }
        b bVar = this.f16130r;
        int i22 = bVar.f14838b + 1;
        bVar.f14838b = i22;
        boolean z2 = bVar.f14837a != 0 && i22 > 0;
        int i23 = this.f14835e;
        ?? r10 = cP0;
        if (z2) {
            if (cP0 != 44) {
                p0(cP0, "was expecting comma to separate " + this.f16130r.e() + " entries");
                throw null;
            }
            while (true) {
                int i24 = this.f16123k;
                if (i24 >= this.f16124l) {
                    cK0 = K0();
                    break;
                }
                char[] cArr4 = this.M;
                int i25 = i24 + 1;
                this.f16123k = i25;
                cK0 = cArr4[i24];
                if (cK0 > 32) {
                    if (cK0 != 47 && cK0 != 35) {
                        break;
                    }
                    this.f16123k = i25 - 1;
                    cK0 = K0();
                    break;
                }
                if (cK0 < 32) {
                    if (cK0 == 10) {
                        this.f16126n++;
                        this.f16127o = i25;
                    } else if (cK0 == 13) {
                        L0();
                    } else if (cK0 != 9) {
                        q0(cK0);
                        throw null;
                    }
                }
            }
            r10 = cK0;
            if ((R & i23) != 0) {
                if (cK0 != 93) {
                    r10 = cK0;
                }
                B0(cK0);
                return this.f16120h;
            }
        }
        boolean zC = this.f16130r.c();
        int i26 = V;
        p5.g gVar = this.f16132t;
        ?? M0 = r10;
        if (zC) {
            int i27 = this.f16123k;
            int[] iArr = Z;
            o5.e eVar = this.O;
            int i28 = this.P;
            char c14 = '\"';
            if (r10 == 34) {
                while (true) {
                    if (i27 < this.f16124l) {
                        char[] cArr5 = this.M;
                        char c15 = cArr5[i27];
                        if (c15 >= iArr.length || iArr[c15] == 0) {
                            i28 = (i28 * 33) + c15;
                            i27++;
                            c14 = '\"';
                        } else if (c15 == c14) {
                            int i29 = this.f16123k;
                            this.f16123k = i27 + 1;
                            strB = eVar.b(i29, i27 - i29, i28, cArr5);
                            break;
                        }
                    }
                    int i30 = this.f16123k;
                    this.f16123k = i27;
                    strB = H0(i30, i28, 34);
                    break;
                }
            }
            if (r10 == 39 && (i26 & i23) != 0) {
                int i31 = this.f16124l;
                if (i27 >= i31) {
                    int i32 = this.f16123k;
                    this.f16123k = i27;
                    strB = H0(i32, i28, 39);
                    break;
                }
                int length2 = iArr.length;
                while (true) {
                    char[] cArr6 = this.M;
                    char c16 = cArr6[i27];
                    if (c16 != '\'') {
                        if (c16 >= length2 || iArr[c16] == 0) {
                            i28 = (i28 * 33) + c16;
                            i27++;
                            if (i27 >= i31) {
                            }
                        }
                        int i33 = this.f16123k;
                        this.f16123k = i27;
                        strB = H0(i33, i28, 39);
                        break;
                    }
                    int i34 = this.f16123k;
                    this.f16123k = i27 + 1;
                    strB = eVar.b(i34, i27 - i34, i28, cArr6);
                    break;
                }
            }
            if ((W & i23) == 0) {
                p0(r10, "was expecting double-quote to start field name");
                throw null;
            }
            int[] iArr2 = m5.b.f17441e;
            int length3 = iArr2.length;
            if (!(r10 < length3 ? iArr2[r10] == 0 : Character.isJavaIdentifierPart((char) r10))) {
                p0(r10, "was expecting either valid name character (for unquoted name) or double-quote (for quoted) to start field name");
                throw null;
            }
            int i35 = this.f16123k;
            int i36 = this.f16124l;
            if (i35 < i36) {
                while (true) {
                    char[] cArr7 = this.M;
                    char c17 = cArr7[i35];
                    if (c17 < length3) {
                        if (iArr2[c17] != 0) {
                            int i37 = this.f16123k - 1;
                            this.f16123k = i35;
                            strB = eVar.b(i37, i35 - i37, i28, cArr7);
                        } else {
                            i28 = (i28 * 33) + c17;
                            i35++;
                            if (i35 >= i36) {
                                int i38 = this.f16123k - 1;
                                this.f16123k = i35;
                                gVar.k(this.M, i38, i35 - i38);
                                cArrI = gVar.i();
                                i12 = gVar.f19724i;
                                length = iArr2.length;
                                while (true) {
                                    if (this.f16123k < this.f16124l && !E0()) {
                                        break;
                                    }
                                    c11 = this.M[this.f16123k];
                                    if (c11 < length) {
                                        if (iArr2[c11] != 0) {
                                            break;
                                        }
                                        this.f16123k++;
                                        i28 = (i28 * 33) + c11;
                                        i13 = i12 + 1;
                                        cArrI[i12] = c11;
                                        if (i13 >= cArrI.length) {
                                            cArrI = gVar.h();
                                            i12 = 0;
                                        } else {
                                            i12 = i13;
                                        }
                                    } else {
                                        if (!Character.isJavaIdentifierPart(c11)) {
                                            break;
                                        }
                                        this.f16123k++;
                                        i28 = (i28 * 33) + c11;
                                        i13 = i12 + 1;
                                        cArrI[i12] = c11;
                                        if (i13 >= cArrI.length) {
                                            cArrI = gVar.h();
                                            i12 = 0;
                                        } else {
                                            i12 = i13;
                                        }
                                    }
                                }
                                gVar.f19724i = i12;
                                char[] cArrJ = gVar.j();
                                i14 = gVar.f19718c;
                                if (i14 < 0) {
                                    i14 = 0;
                                }
                                strB = eVar.b(i14, gVar.l(), i28, cArrJ);
                            }
                        }
                    } else if (Character.isJavaIdentifierPart(c17)) {
                        i28 = (i28 * 33) + c17;
                        i35++;
                        if (i35 >= i36) {
                            int i39 = this.f16123k - 1;
                            this.f16123k = i35;
                            gVar.k(this.M, i39, i35 - i39);
                            cArrI = gVar.i();
                            i12 = gVar.f19724i;
                            length = iArr2.length;
                            while (true) {
                                if (this.f16123k < this.f16124l) {
                                    c11 = this.M[this.f16123k];
                                    if (c11 < length) {
                                        if (iArr2[c11] != 0) {
                                            break;
                                            break;
                                        }
                                        this.f16123k++;
                                        i28 = (i28 * 33) + c11;
                                        i13 = i12 + 1;
                                        cArrI[i12] = c11;
                                        if (i13 >= cArrI.length) {
                                            cArrI = gVar.h();
                                            i12 = 0;
                                        } else {
                                            i12 = i13;
                                        }
                                    } else {
                                        if (!Character.isJavaIdentifierPart(c11)) {
                                            break;
                                            break;
                                        }
                                        this.f16123k++;
                                        i28 = (i28 * 33) + c11;
                                        i13 = i12 + 1;
                                        cArrI[i12] = c11;
                                        if (i13 >= cArrI.length) {
                                            cArrI = gVar.h();
                                            i12 = 0;
                                        } else {
                                            i12 = i13;
                                        }
                                    }
                                } else {
                                    c11 = this.M[this.f16123k];
                                    if (c11 < length) {
                                        if (iArr2[c11] != 0) {
                                            break;
                                            break;
                                        }
                                        this.f16123k++;
                                        i28 = (i28 * 33) + c11;
                                        i13 = i12 + 1;
                                        cArrI[i12] = c11;
                                        if (i13 >= cArrI.length) {
                                            cArrI = gVar.h();
                                            i12 = 0;
                                        } else {
                                            i12 = i13;
                                        }
                                    } else {
                                        if (!Character.isJavaIdentifierPart(c11)) {
                                            break;
                                            break;
                                        }
                                        this.f16123k++;
                                        i28 = (i28 * 33) + c11;
                                        i13 = i12 + 1;
                                        cArrI[i12] = c11;
                                        if (i13 >= cArrI.length) {
                                            cArrI = gVar.h();
                                            i12 = 0;
                                        } else {
                                            i12 = i13;
                                        }
                                    }
                                }
                            }
                            gVar.f19724i = i12;
                            char[] cArrJ2 = gVar.j();
                            i14 = gVar.f19718c;
                            if (i14 < 0) {
                                i14 = 0;
                            }
                            strB = eVar.b(i14, gVar.l(), i28, cArrJ2);
                        }
                    } else {
                        int i40 = this.f16123k - 1;
                        this.f16123k = i35;
                        strB = eVar.b(i40, i35 - i40, i28, this.M);
                    }
                }
            } else {
                int i310 = this.f16123k - 1;
                this.f16123k = i35;
                gVar.k(this.M, i310, i35 - i310);
                cArrI = gVar.i();
                i12 = gVar.f19724i;
                length = iArr2.length;
                while (true) {
                    if (this.f16123k < this.f16124l) {
                        c11 = this.M[this.f16123k];
                        if (c11 < length) {
                            if (iArr2[c11] != 0) {
                                break;
                                break;
                            }
                            this.f16123k++;
                            i28 = (i28 * 33) + c11;
                            i13 = i12 + 1;
                            cArrI[i12] = c11;
                            if (i13 >= cArrI.length) {
                                cArrI = gVar.h();
                                i12 = 0;
                            } else {
                                i12 = i13;
                            }
                        } else {
                            if (!Character.isJavaIdentifierPart(c11)) {
                                break;
                                break;
                            }
                            this.f16123k++;
                            i28 = (i28 * 33) + c11;
                            i13 = i12 + 1;
                            cArrI[i12] = c11;
                            if (i13 >= cArrI.length) {
                                cArrI = gVar.h();
                                i12 = 0;
                            } else {
                                i12 = i13;
                            }
                        }
                    } else {
                        c11 = this.M[this.f16123k];
                        if (c11 < length) {
                            if (iArr2[c11] != 0) {
                                break;
                                break;
                            }
                            this.f16123k++;
                            i28 = (i28 * 33) + c11;
                            i13 = i12 + 1;
                            cArrI[i12] = c11;
                            if (i13 >= cArrI.length) {
                                cArrI = gVar.h();
                                i12 = 0;
                            } else {
                                i12 = i13;
                            }
                        } else {
                            if (!Character.isJavaIdentifierPart(c11)) {
                                break;
                                break;
                            }
                            this.f16123k++;
                            i28 = (i28 * 33) + c11;
                            i13 = i12 + 1;
                            cArrI[i12] = c11;
                            if (i13 >= cArrI.length) {
                                cArrI = gVar.h();
                                i12 = 0;
                            } else {
                                i12 = i13;
                            }
                        }
                    }
                }
                gVar.f19724i = i12;
                char[] cArrJ3 = gVar.j();
                i14 = gVar.f19718c;
                if (i14 < 0) {
                    i14 = 0;
                }
                strB = eVar.b(i14, gVar.l(), i28, cArrJ3);
            }
            this.f16130r.h(strB);
            this.f16120h = l.FIELD_NAME;
            int i41 = this.f16123k;
            if (i41 + 4 >= this.f16124l) {
                M0 = M0(false);
            } else {
                char[] cArr8 = this.M;
                char c18 = cArr8[i41];
                if (c18 == ':') {
                    int i42 = i41 + 1;
                    this.f16123k = i42;
                    c12 = cArr8[i42];
                    if (c12 > ' ') {
                        if (c12 == '/' || c12 == '#') {
                            M0 = M0(true);
                        } else {
                            this.f16123k = i42 + 1;
                            M0 = c12;
                        }
                    } else if (c12 == ' ' || c12 == '\t') {
                        int i43 = i42 + 1;
                        this.f16123k = i43;
                        char c19 = cArr8[i43];
                        if (c19 <= ' ' || c19 == '/' || c19 == '#') {
                            M0 = M0(true);
                        } else {
                            this.f16123k = i43 + 1;
                            iM0 = c19;
                            M0 = iM0;
                        }
                    } else {
                        M0 = M0(true);
                    }
                } else {
                    if (c18 == ' ' || c18 == '\t') {
                        int i44 = i41 + 1;
                        this.f16123k = i44;
                        c18 = cArr8[i44];
                    }
                    if (c18 == ':') {
                        int i45 = this.f16123k + 1;
                        this.f16123k = i45;
                        c12 = cArr8[i45];
                        if (c12 > ' ') {
                            if (c12 == '/' || c12 == '#') {
                                M0 = M0(true);
                            } else {
                                this.f16123k = i45 + 1;
                                M0 = c12;
                            }
                        } else if (c12 == ' ' || c12 == '\t') {
                            int i46 = i45 + 1;
                            this.f16123k = i46;
                            char c20 = cArr8[i46];
                            if (c20 <= ' ' || c20 == '/' || c20 == '#') {
                                M0 = M0(true);
                            } else {
                                this.f16123k = i46 + 1;
                                iM0 = c20;
                            }
                        } else {
                            M0 = M0(true);
                        }
                    } else {
                        iM0 = M0(false);
                    }
                    M0 = iM0;
                }
            }
        }
        int i47 = this.f16123k;
        int i48 = this.f16126n;
        this.f16128p = i48;
        int i49 = i47 - this.f16127o;
        this.f16129q = i49;
        if (M0 != 34) {
            if (M0 != 45) {
                if (M0 != 91) {
                    if (M0 != 102) {
                        if (M0 != 110) {
                            if (M0 != 116) {
                                if (M0 != 123) {
                                    if (M0 == 125) {
                                        p0(M0, "expected a value");
                                        throw null;
                                    }
                                    switch (M0) {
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
                                            int i50 = i47 - 1;
                                            int i51 = this.f16124l;
                                            if (M0 == 48) {
                                                lVarD0 = I0(i50, false);
                                            } else {
                                                boolean z3 = false;
                                                int i52 = 1;
                                                while (true) {
                                                    if (i47 >= i51) {
                                                        this.f16123k = i50;
                                                        lVarD0 = I0(i50, z3);
                                                    } else {
                                                        int i53 = i47 + 1;
                                                        char c21 = this.M[i47];
                                                        if (c21 >= '0' && c21 <= '9') {
                                                            i52++;
                                                            i47 = i53;
                                                            z3 = false;
                                                        } else if (c21 == '.' || c21 == 'e' || c21 == 'E') {
                                                            this.f16123k = i53;
                                                            lVarD0 = G0(c21, i50, i53, i52, false);
                                                        } else {
                                                            int i54 = i53 - 1;
                                                            this.f16123k = i54;
                                                            if (this.f16130r.d()) {
                                                                Q0(c21);
                                                            }
                                                            gVar.k(this.M, i50, i54 - i50);
                                                            lVarD0 = A0(i52, false);
                                                        }
                                                    }
                                                }
                                            }
                                            break;
                                        default:
                                            if (M0 == 39) {
                                                if ((i23 & i26) != 0) {
                                                    char[] cArrF = gVar.f();
                                                    int i55 = gVar.f19724i;
                                                    while (true) {
                                                        if (this.f16123k >= this.f16124l && !E0()) {
                                                            l lVar3 = l.NOT_AVAILABLE;
                                                            m0(": was expecting closing quote for a string value");
                                                            throw null;
                                                        }
                                                        char[] cArr9 = this.M;
                                                        int i56 = this.f16123k;
                                                        this.f16123k = i56 + 1;
                                                        char cC0 = cArr9[i56];
                                                        if (cC0 <= '\\') {
                                                            if (cC0 == '\\') {
                                                                cC0 = C0();
                                                            } else if (cC0 <= '\'') {
                                                                if (cC0 == '\'') {
                                                                    gVar.f19724i = i55;
                                                                    lVarD0 = l.VALUE_STRING;
                                                                } else if (cC0 < ' ') {
                                                                    r0(cC0, "string value");
                                                                }
                                                                break;
                                                            }
                                                        }
                                                        if (i55 >= cArrF.length) {
                                                            cArrF = gVar.h();
                                                            i55 = 0;
                                                        }
                                                        cArrF[i55] = cC0;
                                                        i55++;
                                                    }
                                                }
                                                if (!Character.isJavaIdentifierStart((int) M0)) {
                                                    p0(M0, "expected a valid value ".concat(s0()));
                                                    throw null;
                                                }
                                                J0("" + ((char) M0), s0());
                                                throw null;
                                            }
                                            int i57 = T;
                                            if (M0 == 73) {
                                                F0(1, "Infinity");
                                                if ((i23 & i57) == 0) {
                                                    l0("Non-standard token 'Infinity': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow");
                                                    throw null;
                                                }
                                                lVarD0 = z0("Infinity", Double.POSITIVE_INFINITY);
                                            } else if (M0 == 78) {
                                                F0(1, "NaN");
                                                if ((i23 & i57) == 0) {
                                                    l0("Non-standard token 'NaN': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow");
                                                    throw null;
                                                }
                                                lVarD0 = z0("NaN", Double.NaN);
                                            } else {
                                                if (M0 == 93) {
                                                    if (this.f16130r.b()) {
                                                        if ((i23 & U) != 0) {
                                                            this.f16123k--;
                                                            lVarD0 = l.VALUE_NULL;
                                                        }
                                                        break;
                                                    }
                                                    if (!Character.isJavaIdentifierStart((int) M0)) {
                                                        p0(M0, "expected a valid value ".concat(s0()));
                                                        throw null;
                                                    }
                                                    J0("" + ((char) M0), s0());
                                                    throw null;
                                                }
                                                if (M0 != 43) {
                                                    if (M0 == 44) {
                                                        if ((i23 & U) != 0) {
                                                            this.f16123k--;
                                                            lVarD0 = l.VALUE_NULL;
                                                        }
                                                        break;
                                                    }
                                                    if (!Character.isJavaIdentifierStart((int) M0)) {
                                                        p0(M0, "expected a valid value ".concat(s0()));
                                                        throw null;
                                                    }
                                                    J0("" + ((char) M0), s0());
                                                    throw null;
                                                }
                                                if (i47 >= this.f16124l && !E0()) {
                                                    n0(l.VALUE_NUMBER_INT);
                                                    throw null;
                                                }
                                                char[] cArr10 = this.M;
                                                int i58 = this.f16123k;
                                                this.f16123k = i58 + 1;
                                                lVarD0 = D0(cArr10[i58], false);
                                            }
                                            break;
                                            break;
                                    }
                                } else {
                                    if (!zC) {
                                        this.f16130r = this.f16130r.g(i48, i49);
                                    }
                                    lVarD0 = l.START_OBJECT;
                                }
                            } else {
                                if (i47 + 3 < this.f16124l) {
                                    char[] cArr11 = this.M;
                                    if (cArr11[i47] == 'r') {
                                        int i59 = i47 + 1;
                                        if (cArr11[i59] == 'u') {
                                            int i60 = i59 + 1;
                                            if (cArr11[i60] == 'e' && ((c10 = cArr11[(i11 = i60 + 1)]) < '0' || c10 == ']' || c10 == '}')) {
                                                this.f16123k = i11;
                                            } else {
                                                F0(1, ParserConstants.VALUE_TRUE);
                                            }
                                        } else {
                                            F0(1, ParserConstants.VALUE_TRUE);
                                        }
                                    } else {
                                        F0(1, ParserConstants.VALUE_TRUE);
                                    }
                                } else {
                                    F0(1, ParserConstants.VALUE_TRUE);
                                }
                                lVarD0 = l.VALUE_TRUE;
                            }
                        } else {
                            if (i47 + 3 < this.f16124l) {
                                char[] cArr12 = this.M;
                                if (cArr12[i47] == 'u') {
                                    int i61 = i47 + 1;
                                    if (cArr12[i61] == 'l') {
                                        int i62 = i61 + 1;
                                        if (cArr12[i62] == 'l' && ((c7 = cArr12[(i10 = i62 + 1)]) < '0' || c7 == ']' || c7 == '}')) {
                                            this.f16123k = i10;
                                        } else {
                                            F0(1, "null");
                                        }
                                    } else {
                                        F0(1, "null");
                                    }
                                } else {
                                    F0(1, "null");
                                }
                            } else {
                                F0(1, "null");
                            }
                            lVarD0 = l.VALUE_NULL;
                        }
                    } else {
                        if (i47 + 4 < this.f16124l) {
                            char[] cArr13 = this.M;
                            if (cArr13[i47] == 'a') {
                                int i63 = i47 + 1;
                                if (cArr13[i63] == 'l') {
                                    int i64 = i63 + 1;
                                    if (cArr13[i64] == 's') {
                                        int i65 = i64 + 1;
                                        if (cArr13[i65] == 'e' && ((c3 = cArr13[(i6 = i65 + 1)]) < '0' || c3 == ']' || c3 == '}')) {
                                            this.f16123k = i6;
                                        } else {
                                            F0(1, "false");
                                        }
                                    } else {
                                        F0(1, "false");
                                    }
                                } else {
                                    F0(1, "false");
                                }
                            } else {
                                F0(1, "false");
                            }
                        } else {
                            F0(1, "false");
                        }
                        lVarD0 = l.VALUE_FALSE;
                    }
                } else {
                    if (!zC) {
                        this.f16130r = this.f16130r.f(i48, i49);
                    }
                    lVarD0 = l.START_ARRAY;
                }
            } else {
                int i66 = i47 - 1;
                int i67 = this.f16124l;
                if (i47 >= i67) {
                    lVarD0 = I0(i66, true);
                } else {
                    boolean z9 = true;
                    int i68 = i47 + 1;
                    char c22 = this.M[i47];
                    if (c22 > '9' || c22 < '0') {
                        this.f16123k = i68;
                        lVarD0 = D0(c22, true);
                    } else if (c22 == '0') {
                        lVarD0 = I0(i66, true);
                    } else {
                        int i69 = 1;
                        while (true) {
                            if (i68 >= i67) {
                                lVarD0 = I0(i66, z9);
                                break;
                            }
                            int i70 = i68 + 1;
                            char c23 = this.M[i68];
                            if (c23 < '0' || c23 > '9') {
                                if (c23 != '.' && c23 != 'e' && c23 != 'E') {
                                    int i71 = i70 - 1;
                                    this.f16123k = i71;
                                    if (this.f16130r.d()) {
                                        Q0(c23);
                                    }
                                    gVar.k(this.M, i66, i71 - i66);
                                    lVarD0 = A0(i69, true);
                                    break;
                                }
                                this.f16123k = i70;
                                lVarD0 = G0(c23, i66, i70, i69, true);
                                break;
                            }
                            i69++;
                            i68 = i70;
                            z9 = true;
                        }
                    }
                }
            }
        } else {
            this.Q = true;
            lVarD0 = l.VALUE_STRING;
        }
        if (zC) {
            this.f16131s = lVarD0;
            return this.f16120h;
        }
        this.f16120h = lVarD0;
        return lVarD0;
    }

    @Override // k5.b
    public final void c0() throws IOException {
        if (this.L != null) {
            if (this.f16121i.f17448c || a0(h.AUTO_CLOSE_SOURCE)) {
                this.L.close();
            }
            this.L = null;
        }
    }

    @Override // k5.b
    public final void k0() {
        char[] cArr;
        o5.e eVar;
        super.k0();
        o5.e eVar2 = this.O;
        if ((!eVar2.f18593l) && (eVar = eVar2.f18582a) != null && eVar2.f18586e) {
            o5.d dVar = new o5.d(eVar2);
            AtomicReference atomicReference = eVar.f18583b;
            o5.d dVar2 = (o5.d) atomicReference.get();
            int i6 = dVar2.f18578a;
            int i10 = dVar.f18578a;
            if (i10 != i6) {
                if (i10 > 12000) {
                    dVar = new o5.d(new String[64], new o5.c[32]);
                }
                atomicReference.compareAndSet(dVar2, dVar);
            }
            eVar2.f18593l = true;
        }
        if (!this.N || (cArr = this.M) == null) {
            return;
        }
        this.M = null;
        m5.c cVar = this.f16121i;
        char[] cArr2 = cVar.f17452g;
        if (cArr != cArr2 && cArr.length < cArr2.length) {
            throw new IllegalArgumentException("Trying to release buffer smaller than original");
        }
        cVar.f17452g = null;
        cVar.f17449d.f19694b.set(0, cArr);
    }

    public d(m5.c cVar, int i6, Reader reader, o5.e eVar) {
        super(cVar, i6);
        this.L = reader;
        m5.c.a(cVar.f17452g);
        char[] cArrA = cVar.f17449d.a(0, 0);
        cVar.f17452g = cArrA;
        this.M = cArrA;
        this.f16123k = 0;
        this.f16124l = 0;
        this.O = eVar;
        this.P = eVar.f18584c;
        this.N = true;
    }
}
