package nm;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public abstract class j extends k9.c {
    public static final List a1(Object[] objArr) {
        gi.k.m(objArr, "<this>");
        List listAsList = Arrays.asList(objArr);
        gi.k.l(listAsList, "asList(this)");
        return listAsList;
    }

    public static final boolean b1(Object obj, Object[] objArr) {
        gi.k.m(objArr, "<this>");
        return i1(obj, objArr) >= 0;
    }

    public static final void c1(int i6, int i10, int i11, Object[] objArr, Object[] objArr2) {
        gi.k.m(objArr, "<this>");
        gi.k.m(objArr2, "destination");
        System.arraycopy(objArr, i10, objArr2, i6, i11 - i10);
    }

    public static /* synthetic */ void d1(Object[] objArr, Object[] objArr2, int i6, int i10, int i11, int i12) {
        if ((i12 & 2) != 0) {
            i6 = 0;
        }
        if ((i12 & 4) != 0) {
            i10 = 0;
        }
        if ((i12 & 8) != 0) {
            i11 = objArr.length;
        }
        c1(i6, i10, i11, objArr, objArr2);
    }

    public static final Object[] e1(Object[] objArr, int i6, int i10) {
        gi.k.m(objArr, "<this>");
        int length = objArr.length;
        if (i10 > length) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.n("toIndex (", i10, ") is greater than size (", length, ")."));
        }
        Object[] objArrCopyOfRange = Arrays.copyOfRange(objArr, i6, i10);
        gi.k.l(objArrCopyOfRange, "copyOfRange(this, fromIndex, toIndex)");
        return objArrCopyOfRange;
    }

    public static final Object f1(Object[] objArr) {
        if (objArr.length == 0) {
            throw new NoSuchElementException("Array is empty.");
        }
        return objArr[0];
    }

    public static final Object g1(Object[] objArr) {
        gi.k.m(objArr, "<this>");
        if (objArr.length == 0) {
            return null;
        }
        return objArr[0];
    }

    public static final an.c h1(Object[] objArr) {
        gi.k.m(objArr, "<this>");
        return new an.c(0, objArr.length - 1);
    }

    public static final int i1(Object obj, Object[] objArr) {
        gi.k.m(objArr, "<this>");
        int i6 = 0;
        if (obj == null) {
            int length = objArr.length;
            while (i6 < length) {
                if (objArr[i6] == null) {
                    return i6;
                }
                i6++;
            }
            return -1;
        }
        int length2 = objArr.length;
        while (i6 < length2) {
            if (gi.k.d(obj, objArr[i6])) {
                return i6;
            }
            i6++;
        }
        return -1;
    }

    public static String j1(Object[] objArr, String str, int i6, int i10) {
        if ((i10 & 1) != 0) {
            str = ", ";
        }
        CharSequence charSequence = (i10 & 2) != 0 ? "" : null;
        String str2 = (i10 & 4) == 0 ? null : "";
        if ((i10 & 8) != 0) {
            i6 = -1;
        }
        String str3 = (i10 & 16) != 0 ? "..." : null;
        gi.k.m(objArr, "<this>");
        gi.k.m(str, "separator");
        gi.k.m(charSequence, "prefix");
        gi.k.m(str2, "postfix");
        gi.k.m(str3, "truncated");
        StringBuilder sb2 = new StringBuilder();
        sb2.append(charSequence);
        int i11 = 0;
        for (Object obj : objArr) {
            i11++;
            if (i11 > 1) {
                sb2.append((CharSequence) str);
            }
            if (i6 >= 0 && i11 > i6) {
                break;
            }
            gi.k.b(sb2, obj, null);
        }
        if (i6 >= 0 && i11 > i6) {
            sb2.append((CharSequence) str3);
        }
        sb2.append((CharSequence) str2);
        String string = sb2.toString();
        gi.k.l(string, "joinTo(StringBuilder(), …ed, transform).toString()");
        return string;
    }

    public static final void k1(Object[] objArr, Comparator comparator) {
        gi.k.m(objArr, "<this>");
        gi.k.m(comparator, "comparator");
        if (objArr.length > 1) {
            Arrays.sort(objArr, comparator);
        }
    }

    public static final List l1(int[] iArr) {
        int length = iArr.length;
        if (length == 0) {
            return o.f18313e;
        }
        if (length == 1) {
            return uh.a.O(Integer.valueOf(iArr[0]));
        }
        ArrayList arrayList = new ArrayList(iArr.length);
        for (int i6 : iArr) {
            arrayList.add(Integer.valueOf(i6));
        }
        return arrayList;
    }

    public static final List m1(Object[] objArr) {
        gi.k.m(objArr, "<this>");
        int length = objArr.length;
        if (length != 0) {
            return length != 1 ? n1(objArr) : uh.a.O(objArr[0]);
        }
        return o.f18313e;
    }

    public static final ArrayList n1(Object[] objArr) {
        gi.k.m(objArr, "<this>");
        return new ArrayList(new h(objArr, false));
    }
}
