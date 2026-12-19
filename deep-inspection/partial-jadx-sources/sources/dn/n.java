package dn;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.NoSuchElementException;
import nm.t;

/* JADX INFO: loaded from: classes2.dex */
public abstract class n extends l {
    public static final StringBuilder A0(CharSequence charSequence, an.c cVar, String str) {
        gi.k.m(charSequence, "<this>");
        gi.k.m(str, "replacement");
        return z0(charSequence, Integer.valueOf(cVar.f533e).intValue(), Integer.valueOf(cVar.f534h).intValue() + 1, str);
    }

    public static final void B0(int i6) {
        if (!(i6 >= 0)) {
            throw new IllegalArgumentException(android.support.v4.media.e.l("Limit must be non-negative, but was ", i6).toString());
        }
    }

    public static final List C0(int i6, CharSequence charSequence, String str, boolean z2) {
        B0(i6);
        int length = 0;
        int iO0 = o0(0, charSequence, str, z2);
        if (iO0 == -1 || i6 == 1) {
            return uh.a.O(charSequence.toString());
        }
        boolean z3 = i6 > 0;
        int i10 = 10;
        if (z3 && i6 <= 10) {
            i10 = i6;
        }
        ArrayList arrayList = new ArrayList(i10);
        do {
            arrayList.add(charSequence.subSequence(length, iO0).toString());
            length = str.length() + iO0;
            if (z3 && arrayList.size() == i6 - 1) {
                break;
            }
            iO0 = o0(length, charSequence, str, z2);
        } while (iO0 != -1);
        arrayList.add(charSequence.subSequence(length, charSequence.length()).toString());
        return arrayList;
    }

    public static List D0(CharSequence charSequence, String[] strArr) {
        gi.k.m(charSequence, "<this>");
        if (strArr.length == 1) {
            String str = strArr[0];
            if (!(str.length() == 0)) {
                return C0(0, charSequence, str, false);
            }
        }
        nm.i iVar = new nm.i(2, u0(charSequence, strArr, false, 0));
        ArrayList arrayList = new ArrayList(cn.n.u0(iVar, 10));
        Iterator it = iVar.iterator();
        while (it.hasNext()) {
            arrayList.add(G0(charSequence, (an.c) it.next()));
        }
        return arrayList;
    }

    public static boolean E0(CharSequence charSequence, String str) {
        return charSequence instanceof String ? F0((String) charSequence, str) : w0(charSequence, 0, str, 0, str.length(), false);
    }

    public static boolean F0(String str, String str2) {
        gi.k.m(str, "<this>");
        gi.k.m(str2, "prefix");
        return str.startsWith(str2);
    }

    public static final String G0(CharSequence charSequence, an.c cVar) {
        gi.k.m(charSequence, "<this>");
        gi.k.m(cVar, "range");
        return charSequence.subSequence(Integer.valueOf(cVar.f533e).intValue(), Integer.valueOf(cVar.f534h).intValue() + 1).toString();
    }

    public static String H0(String str, String str2) {
        gi.k.m(str2, "delimiter");
        int iQ0 = q0(str, str2, 0, false, 6);
        if (iQ0 == -1) {
            return str;
        }
        String strSubstring = str.substring(str2.length() + iQ0, str.length());
        gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public static final String I0(String str, String str2) {
        gi.k.m(str, "<this>");
        gi.k.m(str2, "missingDelimiterValue");
        int iLastIndexOf = str.lastIndexOf(46, n0(str));
        if (iLastIndexOf == -1) {
            return str2;
        }
        String strSubstring = str.substring(iLastIndexOf + 1, str.length());
        gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public static char[] J0(String str) {
        int length = str.length();
        gi.k.m(str, "<this>");
        oc.a.m(0, length, str.length());
        char[] cArr = new char[length + 0];
        str.getChars(0, length, cArr, 0);
        return cArr;
    }

    public static final CharSequence K0(CharSequence charSequence) {
        gi.k.m(charSequence, "<this>");
        int length = charSequence.length() - 1;
        int i6 = 0;
        boolean z2 = false;
        while (i6 <= length) {
            boolean Z = tm.a.Z(charSequence.charAt(!z2 ? i6 : length));
            if (z2) {
                if (!Z) {
                    break;
                }
                length--;
            } else if (Z) {
                i6++;
            } else {
                z2 = true;
            }
        }
        return charSequence.subSequence(i6, length + 1);
    }

    public static final String L0(String str, char... cArr) {
        gi.k.m(str, "<this>");
        int length = str.length() - 1;
        int i6 = 0;
        boolean z2 = false;
        while (i6 <= length) {
            char cCharAt = str.charAt(!z2 ? i6 : length);
            int length2 = cArr.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length2) {
                    i10 = -1;
                    break;
                }
                if (cCharAt == cArr[i10]) {
                    break;
                }
                i10++;
            }
            boolean z3 = i10 >= 0;
            if (z2) {
                if (!z3) {
                    break;
                }
                length--;
            } else if (z3) {
                i6++;
            } else {
                z2 = true;
            }
        }
        return str.subSequence(i6, length + 1).toString();
    }

    public static final CharSequence M0(String str) {
        gi.k.m(str, "<this>");
        int length = str.length();
        for (int i6 = 0; i6 < length; i6++) {
            if (!tm.a.Z(str.charAt(i6))) {
                return str.subSequence(i6, str.length());
            }
        }
        return "";
    }

    public static final String g0(String str) {
        Locale locale = Locale.getDefault();
        gi.k.l(locale, "getDefault()");
        if (!(str.length() > 0)) {
            return str;
        }
        char cCharAt = str.charAt(0);
        if (!Character.isLowerCase(cCharAt)) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder();
        char titleCase = Character.toTitleCase(cCharAt);
        if (titleCase != Character.toUpperCase(cCharAt)) {
            sb2.append(titleCase);
        } else {
            String strSubstring = str.substring(0, 1);
            gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
            String upperCase = strSubstring.toUpperCase(locale);
            gi.k.l(upperCase, "this as java.lang.String).toUpperCase(locale)");
            sb2.append(upperCase);
        }
        String strSubstring2 = str.substring(1);
        gi.k.l(strSubstring2, "this as java.lang.String).substring(startIndex)");
        sb2.append(strSubstring2);
        String string = sb2.toString();
        gi.k.l(string, "StringBuilder().apply(builderAction).toString()");
        return string;
    }

    public static final boolean h0(CharSequence charSequence, CharSequence charSequence2, boolean z2) {
        gi.k.m(charSequence, "<this>");
        gi.k.m(charSequence2, "other");
        if (charSequence2 instanceof String) {
            if (q0(charSequence, (String) charSequence2, 0, z2, 2) < 0) {
                return false;
            }
        } else if (p0(charSequence, charSequence2, 0, charSequence.length(), z2, false) < 0) {
            return false;
        }
        return true;
    }

    public static final boolean j0(String str, String str2, boolean z2) {
        gi.k.m(str, "<this>");
        gi.k.m(str2, "suffix");
        return !z2 ? str.endsWith(str2) : v0(str.length() - str2.length(), 0, str2.length(), str, str2, true);
    }

    public static final boolean k0(String str, String str2, boolean z2) {
        if (str == null) {
            return str2 == null;
        }
        return !z2 ? str.equals(str2) : str.equalsIgnoreCase(str2);
    }

    public static final an.c m0(CharSequence charSequence) {
        gi.k.m(charSequence, "<this>");
        return new an.c(0, charSequence.length() - 1);
    }

    public static final int n0(CharSequence charSequence) {
        gi.k.m(charSequence, "<this>");
        return charSequence.length() - 1;
    }

    public static final int o0(int i6, CharSequence charSequence, String str, boolean z2) {
        gi.k.m(charSequence, "<this>");
        gi.k.m(str, "string");
        return (z2 || !(charSequence instanceof String)) ? p0(charSequence, str, i6, charSequence.length(), z2, false) : ((String) charSequence).indexOf(str, i6);
    }

    public static final int p0(CharSequence charSequence, CharSequence charSequence2, int i6, int i10, boolean z2, boolean z3) {
        an.a aVar;
        if (z3) {
            int iN0 = n0(charSequence);
            if (i6 > iN0) {
                i6 = iN0;
            }
            if (i10 < 0) {
                i10 = 0;
            }
            aVar = new an.a(i6, i10, -1);
        } else {
            if (i6 < 0) {
                i6 = 0;
            }
            int length = charSequence.length();
            if (i10 > length) {
                i10 = length;
            }
            aVar = new an.c(i6, i10);
        }
        boolean z9 = charSequence instanceof String;
        int i11 = aVar.f533e;
        int i12 = aVar.f535i;
        int i13 = aVar.f534h;
        if (z9 && (charSequence2 instanceof String)) {
            if ((i12 > 0 && i11 <= i13) || (i12 < 0 && i13 <= i11)) {
                while (!v0(0, i11, charSequence2.length(), (String) charSequence2, (String) charSequence, z2)) {
                    if (i11 != i13) {
                        i11 += i12;
                    }
                }
                return i11;
            }
        } else if ((i12 > 0 && i11 <= i13) || (i12 < 0 && i13 <= i11)) {
            while (!w0(charSequence2, 0, charSequence, i11, charSequence2.length(), z2)) {
                if (i11 != i13) {
                    i11 += i12;
                }
            }
            return i11;
        }
        return -1;
    }

    public static /* synthetic */ int q0(CharSequence charSequence, String str, int i6, boolean z2, int i10) {
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        if ((i10 & 4) != 0) {
            z2 = false;
        }
        return o0(i6, charSequence, str, z2);
    }

    public static final int r0(int i6, CharSequence charSequence, boolean z2, char[] cArr) {
        boolean z3;
        gi.k.m(charSequence, "<this>");
        gi.k.m(cArr, "chars");
        if (!z2 && cArr.length == 1 && (charSequence instanceof String)) {
            int length = cArr.length;
            if (length == 0) {
                throw new NoSuchElementException("Array is empty.");
            }
            if (length != 1) {
                throw new IllegalArgumentException("Array has more than one element.");
            }
            return ((String) charSequence).indexOf(cArr[0], i6);
        }
        if (i6 < 0) {
            i6 = 0;
        }
        an.b bVarU = new an.c(i6, n0(charSequence)).iterator();
        while (bVarU.f538i) {
            int iA = bVarU.a();
            char cCharAt = charSequence.charAt(iA);
            int length2 = cArr.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length2) {
                    z3 = false;
                    break;
                }
                if (tm.a.w(cArr[i10], cCharAt, z2)) {
                    z3 = true;
                    break;
                }
                i10++;
            }
            if (z3) {
                return iA;
            }
        }
        return -1;
    }

    public static final boolean s0(CharSequence charSequence) {
        boolean z2;
        gi.k.m(charSequence, "<this>");
        if (charSequence.length() == 0) {
            return true;
        }
        Iterable iterableM0 = m0(charSequence);
        if ((iterableM0 instanceof Collection) && ((Collection) iterableM0).isEmpty()) {
            z2 = true;
        } else {
            Iterator it = iterableM0.iterator();
            while (it.hasNext()) {
                if (!tm.a.Z(charSequence.charAt(((t) it).a()))) {
                    z2 = false;
                }
            }
            z2 = true;
        }
        return z2;
    }

    public static int t0(String str, String str2, int i6) {
        int iN0 = (i6 & 2) != 0 ? n0(str) : 0;
        gi.k.m(str, "<this>");
        gi.k.m(str2, "string");
        return str.lastIndexOf(str2, iN0);
    }

    public static c u0(CharSequence charSequence, String[] strArr, boolean z2, int i6) {
        B0(i6);
        return new c(charSequence, 0, i6, new m(z2, 1, nm.j.a1(strArr)));
    }

    public static final boolean v0(int i6, int i10, int i11, String str, String str2, boolean z2) {
        gi.k.m(str, "<this>");
        gi.k.m(str2, "other");
        return !z2 ? str.regionMatches(i6, str2, i10, i11) : str.regionMatches(z2, i6, str2, i10, i11);
    }

    public static final boolean w0(CharSequence charSequence, int i6, CharSequence charSequence2, int i10, int i11, boolean z2) {
        gi.k.m(charSequence, "<this>");
        gi.k.m(charSequence2, "other");
        if (i10 < 0 || i6 < 0 || i6 > charSequence.length() - i11 || i10 > charSequence2.length() - i11) {
            return false;
        }
        for (int i12 = 0; i12 < i11; i12++) {
            if (!tm.a.w(charSequence.charAt(i6 + i12), charSequence2.charAt(i10 + i12), z2)) {
                return false;
            }
        }
        return true;
    }

    public static final String x0(String str) {
        if (!j0(str, "_full_sync_backup", false)) {
            return str;
        }
        String strSubstring = str.substring(0, str.length() - "_full_sync_backup".length());
        gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public static String y0(String str, String str2, String str3) {
        gi.k.m(str, "<this>");
        gi.k.m(str2, "oldValue");
        int iO0 = o0(0, str, str2, false);
        if (iO0 < 0) {
            return str;
        }
        int length = str2.length();
        int i6 = length >= 1 ? length : 1;
        int length2 = str3.length() + (str.length() - length);
        if (length2 < 0) {
            throw new OutOfMemoryError();
        }
        StringBuilder sb2 = new StringBuilder(length2);
        int i10 = 0;
        do {
            sb2.append((CharSequence) str, i10, iO0);
            sb2.append(str3);
            i10 = iO0 + length;
            if (iO0 >= str.length()) {
                break;
            }
            iO0 = o0(iO0 + i6, str, str2, false);
        } while (iO0 > 0);
        sb2.append((CharSequence) str, i10, str.length());
        String string = sb2.toString();
        gi.k.l(string, "stringBuilder.append(this, i, length).toString()");
        return string;
    }

    public static final StringBuilder z0(CharSequence charSequence, int i6, int i10, String str) {
        gi.k.m(charSequence, "<this>");
        gi.k.m(str, "replacement");
        if (i10 < i6) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.n("End index (", i10, ") is less than start index (", i6, ")."));
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(charSequence, 0, i6);
        sb2.append((CharSequence) str);
        sb2.append(charSequence, i10, charSequence.length());
        return sb2;
    }
}
