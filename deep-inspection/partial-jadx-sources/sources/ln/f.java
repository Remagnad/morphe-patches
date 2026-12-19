package ln;

import com.honeyspace.common.log.SALoggingUtils;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f17331a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public byte f17332b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f17333c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f17334d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17335e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public char[] f17336f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f17337g;

    public f(String str) {
        gi.k.m(str, SALoggingUtils.SA_SOURCE);
        this.f17337g = str;
        this.f17332b = (byte) 12;
        this.f17334d = -1;
        this.f17336f = new char[16];
        g();
    }

    public static /* synthetic */ void d(f fVar, String str) {
        fVar.c(fVar.f17331a, str);
        throw null;
    }

    public final void a(char c3) {
        int i6 = this.f17335e;
        char[] cArr = this.f17336f;
        if (i6 >= cArr.length) {
            char[] cArrCopyOf = Arrays.copyOf(cArr, cArr.length * 2);
            gi.k.l(cArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f17336f = cArrCopyOf;
        }
        char[] cArr2 = this.f17336f;
        int i10 = this.f17335e;
        this.f17335e = i10 + 1;
        cArr2[i10] = c3;
    }

    public final void b(int i6, int i10, String str) {
        int i11 = i10 - i6;
        int i12 = this.f17335e;
        int i13 = i12 + i11;
        char[] cArr = this.f17336f;
        if (i13 > cArr.length) {
            int length = cArr.length * 2;
            if (i13 < length) {
                i13 = length;
            }
            char[] cArrCopyOf = Arrays.copyOf(cArr, i13);
            gi.k.l(cArrCopyOf, "java.util.Arrays.copyOf(this, newSize)");
            this.f17336f = cArrCopyOf;
        }
        for (int i14 = 0; i14 < i11; i14++) {
            this.f17336f[i12 + i14] = str.charAt(i6 + i14);
        }
        this.f17335e += i11;
    }

    public final void c(int i6, String str) {
        gi.k.m(str, "message");
        throw t5.f.f(str, i6, this.f17337g);
    }

    public final int e(int i6, String str) {
        if (!(i6 < str.length())) {
            c(i6, "Unexpected EOF during unicode escape");
            throw null;
        }
        char cCharAt = str.charAt(i6);
        if ('0' <= cCharAt && '9' >= cCharAt) {
            return cCharAt - '0';
        }
        char c3 = 'a';
        if ('a' > cCharAt || 'f' < cCharAt) {
            c3 = 'A';
            if ('A' > cCharAt || 'F' < cCharAt) {
                c(this.f17331a, "Invalid toHexChar char '" + cCharAt + "' in unicode escape");
                throw null;
            }
        }
        return (cCharAt - c3) + 10;
    }

    public final boolean f() {
        byte b3 = this.f17332b;
        return b3 == 0 || b3 == 1 || b3 == 6 || b3 == 8 || b3 == 10;
    }

    public final void g() {
        int i6 = this.f17331a;
        while (true) {
            String str = this.f17337g;
            if (i6 >= str.length()) {
                this.f17333c = i6;
                this.f17332b = (byte) 12;
                return;
            }
            char cCharAt = str.charAt(i6);
            byte b3 = cCharAt < '~' ? b.f17319b[cCharAt] : (byte) 0;
            boolean z2 = true;
            if (b3 == 0) {
                this.f17333c = i6;
                this.f17334d = i6;
                while (i6 < str.length()) {
                    char cCharAt2 = str.charAt(i6);
                    if ((cCharAt2 < '~' ? b.f17319b[cCharAt2] : (byte) 0) != 0) {
                        break;
                    } else {
                        i6++;
                    }
                }
                this.f17331a = i6;
                int i10 = this.f17334d;
                int i11 = i6 - i10;
                this.f17335e = i11;
                if (i11 != 4) {
                    z2 = false;
                    break;
                }
                for (int i12 = 0; i12 < 4; i12++) {
                    if (str.charAt(i10 + i12) != "null".charAt(i12)) {
                        z2 = false;
                        break;
                    }
                }
                this.f17332b = z2 ? (byte) 10 : (byte) 0;
                return;
            }
            if (b3 == 1) {
                this.f17333c = i6;
                this.f17335e = 0;
                int i13 = i6 + 1;
                if (i13 >= str.length()) {
                    c(i13, "EOF");
                    throw null;
                }
                int i14 = i13;
                int i15 = i14;
                while (str.charAt(i14) != '\"') {
                    if (str.charAt(i14) == '\\') {
                        b(i15, i14, str);
                        int i16 = i14 + 1;
                        if (!(i16 < str.length())) {
                            c(i16, "Unexpected EOF after escape character");
                            throw null;
                        }
                        i15 = i16 + 1;
                        char cCharAt3 = str.charAt(i16);
                        if (cCharAt3 == 'u') {
                            int i17 = i15 + 1;
                            int i18 = i17 + 1;
                            int iE = (e(i15, str) << 12) + (e(i17, str) << 8);
                            int i19 = i18 + 1;
                            a((char) (e(i19, str) + iE + (e(i18, str) << 4)));
                            i15 = i19 + 1;
                        } else {
                            char c3 = cCharAt3 < 'u' ? b.f17318a[cCharAt3] : (char) 0;
                            if (!(c3 != 0)) {
                                c(i15, "Invalid escaped char '" + cCharAt3 + '\'');
                                throw null;
                            }
                            a(c3);
                        }
                        i14 = i15;
                    } else {
                        i14++;
                        if (i14 >= str.length()) {
                            c(i14, "EOF");
                            throw null;
                        }
                    }
                }
                if (i15 == i13) {
                    this.f17334d = i15;
                    this.f17335e = i14 - i15;
                } else {
                    b(i15, i14, str);
                    this.f17334d = -1;
                }
                this.f17331a = i14 + 1;
                this.f17332b = (byte) 1;
                return;
            }
            if (b3 != 3) {
                this.f17333c = i6;
                this.f17332b = b3;
                this.f17331a = i6 + 1;
                return;
            }
            i6++;
        }
    }

    public final String h() {
        byte b3 = this.f17332b;
        if (b3 == 0 || b3 == 1) {
            return i(true);
        }
        c(this.f17333c, "Expected string or non-null literal");
        throw null;
    }

    public final String i(boolean z2) {
        String strSubstring;
        int i6 = this.f17334d;
        if (i6 < 0) {
            char[] cArr = this.f17336f;
            int i10 = this.f17335e + 0;
            gi.k.m(cArr, "<this>");
            oc.a.m(0, i10, cArr.length);
            strSubstring = new String(cArr, 0, i10 - 0);
        } else {
            int i11 = this.f17335e + i6;
            String str = this.f17337g;
            if (str == null) {
                throw new NullPointerException("null cannot be cast to non-null type java.lang.String");
            }
            strSubstring = str.substring(i6, i11);
            gi.k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        }
        if (z2) {
            g();
        }
        return strSubstring;
    }

    public final String j() {
        byte b3 = this.f17332b;
        if (b3 == 1) {
            return i(true);
        }
        if (b3 != 10) {
            c(this.f17333c, "Expected string literal with quotes.\nUse 'isLenient = true' in 'Json {}` builder to accept non-compliant JSON.");
            throw null;
        }
        c(this.f17333c, "Expected string literal but 'null' literal was found.\nUse 'coerceInputValues = true' in 'Json {}` builder to coerce nulls to default values.");
        throw null;
    }

    public final String toString() {
        return "JsonReader(source='" + this.f17337g + "', currentPosition=" + this.f17331a + ", tokenClass=" + ((int) this.f17332b) + ", tokenPosition=" + this.f17333c + ", offset=" + this.f17334d + ')';
    }
}
