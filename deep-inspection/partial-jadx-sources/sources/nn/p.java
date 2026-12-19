package nn;

import androidx.appcompat.widget.v4;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class p {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final char[] f18438j = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f18439a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f18440b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f18441c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f18442d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f18443e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List f18444f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final List f18445g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f18446h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f18447i;

    public p(v4 v4Var) {
        this.f18439a = (String) v4Var.f1338c;
        String str = (String) v4Var.f1339d;
        this.f18440b = i(str, 0, false, str.length());
        String str2 = (String) v4Var.f1340e;
        this.f18441c = i(str2, 0, false, str2.length());
        this.f18442d = (String) v4Var.f1341f;
        int i6 = v4Var.f1337b;
        this.f18443e = i6 == -1 ? c((String) v4Var.f1338c) : i6;
        this.f18444f = j((List) v4Var.f1342g, false);
        List list = (List) v4Var.f1343h;
        this.f18445g = list != null ? j(list, true) : null;
        String str3 = (String) v4Var.f1344i;
        this.f18446h = str3 != null ? i(str3, 0, false, str3.length()) : null;
        this.f18447i = v4Var.toString();
    }

    public static String a(String str, int i6, int i10, String str2, boolean z2, boolean z3, boolean z9, boolean z10) {
        int iCharCount = i6;
        while (iCharCount < i10) {
            int iCodePointAt = str.codePointAt(iCharCount);
            if (iCodePointAt < 32 || iCodePointAt == 127 || ((iCodePointAt >= 128 && z10) || str2.indexOf(iCodePointAt) != -1 || ((iCodePointAt == 37 && (!z2 || (z3 && !k(iCharCount, i10, str)))) || (iCodePointAt == 43 && z9)))) {
                xn.f fVar = new xn.f();
                fVar.o0(i6, iCharCount, str);
                xn.f fVar2 = null;
                while (iCharCount < i10) {
                    int iCodePointAt2 = str.codePointAt(iCharCount);
                    if (!z2 || (iCodePointAt2 != 9 && iCodePointAt2 != 10 && iCodePointAt2 != 12 && iCodePointAt2 != 13)) {
                        if (iCodePointAt2 == 43 && z9) {
                            String str3 = z2 ? "+" : "%2B";
                            fVar.o0(0, str3.length(), str3);
                        } else if (iCodePointAt2 < 32 || iCodePointAt2 == 127 || ((iCodePointAt2 >= 128 && z10) || str2.indexOf(iCodePointAt2) != -1 || (iCodePointAt2 == 37 && (!z2 || (z3 && !k(iCharCount, i10, str)))))) {
                            if (fVar2 == null) {
                                fVar2 = new xn.f();
                            }
                            fVar2.p0(iCodePointAt2);
                            while (!fVar2.q()) {
                                int iG = fVar2.G() & 255;
                                fVar.k0(37);
                                char[] cArr = f18438j;
                                fVar.k0(cArr[(iG >> 4) & 15]);
                                fVar.k0(cArr[iG & 15]);
                            }
                        } else {
                            fVar.p0(iCodePointAt2);
                        }
                    }
                    iCharCount += Character.charCount(iCodePointAt2);
                }
                return fVar.e0();
            }
            iCharCount += Character.charCount(iCodePointAt);
        }
        return str.substring(i6, i10);
    }

    public static String b(String str, String str2, boolean z2, boolean z3, boolean z9, boolean z10) {
        return a(str, 0, str.length(), str2, z2, z3, z9, z10);
    }

    public static int c(String str) {
        if (str.equals("http")) {
            return 80;
        }
        return str.equals("https") ? 443 : -1;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0052  */
    public static String i(String str, int i6, boolean z2, int i10) {
        int i11;
        int iCharCount = i6;
        while (iCharCount < i10) {
            char cCharAt = str.charAt(iCharCount);
            if (cCharAt == '%' || (cCharAt == '+' && z2)) {
                xn.f fVar = new xn.f();
                fVar.o0(i6, iCharCount, str);
                while (iCharCount < i10) {
                    int iCodePointAt = str.codePointAt(iCharCount);
                    if (iCodePointAt == 37 && (i11 = iCharCount + 2) < i10) {
                        int iF = on.c.f(str.charAt(iCharCount + 1));
                        int iF2 = on.c.f(str.charAt(i11));
                        if (iF == -1 || iF2 == -1) {
                            fVar.p0(iCodePointAt);
                        } else {
                            fVar.k0((iF << 4) + iF2);
                            iCharCount = i11;
                        }
                    } else if (iCodePointAt == 43 && z2) {
                        fVar.k0(32);
                    } else {
                        fVar.p0(iCodePointAt);
                    }
                    iCharCount += Character.charCount(iCodePointAt);
                }
                return fVar.e0();
            }
            iCharCount++;
        }
        return str.substring(i6, i10);
    }

    public static List j(List list, boolean z2) {
        int size = list.size();
        ArrayList arrayList = new ArrayList(size);
        for (int i6 = 0; i6 < size; i6++) {
            String str = (String) list.get(i6);
            arrayList.add(str != null ? i(str, 0, z2, str.length()) : null);
        }
        return Collections.unmodifiableList(arrayList);
    }

    public static boolean k(int i6, int i10, String str) {
        int i11 = i6 + 2;
        return i11 < i10 && str.charAt(i6) == '%' && on.c.f(str.charAt(i6 + 1)) != -1 && on.c.f(str.charAt(i11)) != -1;
    }

    public static ArrayList l(String str) {
        ArrayList arrayList = new ArrayList();
        int i6 = 0;
        while (i6 <= str.length()) {
            int iIndexOf = str.indexOf(38, i6);
            if (iIndexOf == -1) {
                iIndexOf = str.length();
            }
            int iIndexOf2 = str.indexOf(61, i6);
            if (iIndexOf2 == -1 || iIndexOf2 > iIndexOf) {
                arrayList.add(str.substring(i6, iIndexOf));
                arrayList.add(null);
            } else {
                arrayList.add(str.substring(i6, iIndexOf2));
                arrayList.add(str.substring(iIndexOf2 + 1, iIndexOf));
            }
            i6 = iIndexOf + 1;
        }
        return arrayList;
    }

    public final String d() {
        if (this.f18441c.isEmpty()) {
            return "";
        }
        int length = this.f18439a.length() + 3;
        String str = this.f18447i;
        return str.substring(str.indexOf(58, length) + 1, str.indexOf(64));
    }

    public final String e() {
        int length = this.f18439a.length() + 3;
        String str = this.f18447i;
        int iIndexOf = str.indexOf(47, length);
        return str.substring(iIndexOf, on.c.i(str, iIndexOf, str.length(), "?#"));
    }

    public final boolean equals(Object obj) {
        return (obj instanceof p) && ((p) obj).f18447i.equals(this.f18447i);
    }

    public final ArrayList f() {
        int length = this.f18439a.length() + 3;
        String str = this.f18447i;
        int iIndexOf = str.indexOf(47, length);
        int i6 = on.c.i(str, iIndexOf, str.length(), "?#");
        ArrayList arrayList = new ArrayList();
        while (iIndexOf < i6) {
            int i10 = iIndexOf + 1;
            int iH = on.c.h(str, i10, i6, '/');
            arrayList.add(str.substring(i10, iH));
            iIndexOf = iH;
        }
        return arrayList;
    }

    public final String g() {
        if (this.f18445g == null) {
            return null;
        }
        String str = this.f18447i;
        int iIndexOf = str.indexOf(63) + 1;
        return str.substring(iIndexOf, on.c.h(str, iIndexOf, str.length(), '#'));
    }

    public final String h() {
        if (this.f18440b.isEmpty()) {
            return "";
        }
        int length = this.f18439a.length() + 3;
        String str = this.f18447i;
        return str.substring(length, on.c.i(str, length, str.length(), ":@"));
    }

    public final int hashCode() {
        return this.f18447i.hashCode();
    }

    public final URI m() {
        v4 v4Var = new v4();
        String str = this.f18439a;
        v4Var.f1338c = str;
        v4Var.f1339d = h();
        v4Var.f1340e = d();
        v4Var.f1341f = this.f18442d;
        int iC = c(str);
        int i6 = this.f18443e;
        if (i6 == iC) {
            i6 = -1;
        }
        v4Var.f1337b = i6;
        ((List) v4Var.f1342g).clear();
        ((List) v4Var.f1342g).addAll(f());
        String strG = g();
        String strSubstring = null;
        v4Var.f1343h = strG != null ? l(b(strG, " \"'<>#", true, false, true, true)) : null;
        if (this.f18446h != null) {
            String str2 = this.f18447i;
            strSubstring = str2.substring(str2.indexOf(35) + 1);
        }
        v4Var.f1344i = strSubstring;
        int size = ((List) v4Var.f1342g).size();
        for (int i10 = 0; i10 < size; i10++) {
            ((List) v4Var.f1342g).set(i10, b((String) ((List) v4Var.f1342g).get(i10), "[]", true, true, false, true));
        }
        List list = (List) v4Var.f1343h;
        if (list != null) {
            int size2 = list.size();
            for (int i11 = 0; i11 < size2; i11++) {
                String str3 = (String) ((List) v4Var.f1343h).get(i11);
                if (str3 != null) {
                    ((List) v4Var.f1343h).set(i11, b(str3, "\\^`{|}", true, true, true, true));
                }
            }
        }
        String str4 = (String) v4Var.f1344i;
        if (str4 != null) {
            v4Var.f1344i = b(str4, " \"#<>\\^`{|}", true, true, false, false);
        }
        String string = v4Var.toString();
        try {
            return new URI(string);
        } catch (URISyntaxException e3) {
            try {
                return URI.create(string.replaceAll("[\\u0000-\\u001F\\u007F-\\u009F\\p{javaWhitespace}]", ""));
            } catch (Exception unused) {
                throw new RuntimeException(e3);
            }
        }
    }

    public final String toString() {
        return this.f18447i;
    }
}
