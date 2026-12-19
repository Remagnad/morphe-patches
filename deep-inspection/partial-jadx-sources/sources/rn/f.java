package rn;

import com.google.api.client.http.HttpMethods;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.IDN;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.regex.Pattern;
import nn.a0;
import nn.j;
import nn.k;
import nn.o;
import nn.p;
import okhttp3.internal.publicsuffix.PublicSuffixDatabase;
import xn.i;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f {
    static {
        i.d("\"\\");
        i.d("\t ,=");
    }

    public static long a(a0 a0Var) {
        String strC = a0Var.f18339l.c("Content-Length");
        if (strC != null) {
            try {
                return Long.parseLong(strC);
            } catch (NumberFormatException unused) {
            }
        }
        return -1L;
    }

    public static boolean b(a0 a0Var) {
        if (a0Var.f18334e.f18513b.equals(HttpMethods.HEAD)) {
            return false;
        }
        int i6 = a0Var.f18336i;
        return (((i6 >= 100 && i6 < 200) || i6 == 204 || i6 == 304) && a(a0Var) == -1 && !"chunked".equalsIgnoreCase(a0Var.N("Transfer-Encoding"))) ? false : true;
    }

    public static int c(int i6, String str) {
        try {
            long j10 = Long.parseLong(str);
            if (j10 > 2147483647L) {
                return Integer.MAX_VALUE;
            }
            if (j10 < 0) {
                return 0;
            }
            return (int) j10;
        } catch (NumberFormatException unused) {
            return i6;
        }
    }

    /* JADX WARN: Code duplicated, block: B:148:0x0236  */
    /* JADX WARN: Code duplicated, block: B:183:0x02ad  */
    /* JADX WARN: Code duplicated, block: B:186:0x02b2  */
    /* JADX WARN: Code duplicated, block: B:189:0x02bb A[LOOP:9: B:184:0x02ae->B:189:0x02bb, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:190:0x02be A[EDGE_INSN: B:190:0x02be->B:191:0x02bf BREAK  A[LOOP:9: B:184:0x02ae->B:189:0x02bb]] */
    /* JADX WARN: Code duplicated, block: B:192:0x02c1  */
    /* JADX WARN: Code duplicated, block: B:193:0x02ce  */
    /* JADX WARN: Code duplicated, block: B:196:0x02d5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:197:0x02d7  */
    /* JADX WARN: Code duplicated, block: B:198:0x02de  */
    /* JADX WARN: Code duplicated, block: B:200:0x02e2  */
    /* JADX WARN: Code duplicated, block: B:201:0x02e9  */
    /* JADX WARN: Code duplicated, block: B:205:0x02f0  */
    /* JADX WARN: Code duplicated, block: B:208:0x02f7  */
    /* JADX WARN: Code duplicated, block: B:20:0x0063  */
    /* JADX WARN: Code duplicated, block: B:210:0x0300  */
    /* JADX WARN: Code duplicated, block: B:211:0x0302  */
    /* JADX WARN: Code duplicated, block: B:214:0x030b  */
    /* JADX WARN: Code duplicated, block: B:215:0x030e  */
    /* JADX WARN: Code duplicated, block: B:219:0x0321 A[LOOP:10: B:217:0x031e->B:219:0x0321, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:222:0x033d A[PHI: r26
      0x033d: PHI (r26v11 java.util.List) = (r26v6 java.util.List), (r26v12 java.util.List) binds: [B:221:0x033b, B:36:0x0092] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:295:0x02be A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:296:0x02bf A[EDGE_INSN: B:296:0x02bf->B:191:0x02bf BREAK  A[LOOP:9: B:184:0x02ae->B:189:0x02bb], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:35:0x0090  */
    /* JADX WARN: Code duplicated, block: B:72:0x012a  */
    public static void d(k kVar, p pVar, o oVar) {
        int i6;
        long j10;
        List list;
        int i10;
        String strSubstring;
        String str;
        j jVar;
        int i11;
        String strA;
        String strA2;
        String strA3;
        String[] strArrSplit;
        String[] strArrSplit2;
        int i12;
        int length;
        int length2;
        int i13;
        StringBuilder sb2;
        String[] strArrSplit3;
        String string;
        int i14;
        if (kVar == k.f18427d) {
            return;
        }
        Pattern pattern = j.f18414j;
        int length3 = oVar.f18437a.length / 2;
        int i15 = 0;
        ArrayList arrayList = null;
        for (int i16 = 0; i16 < length3; i16++) {
            if ("Set-Cookie".equalsIgnoreCase(oVar.d(i16))) {
                if (arrayList == null) {
                    arrayList = new ArrayList(2);
                }
                arrayList.add(oVar.f(i16));
            }
        }
        List listUnmodifiableList = arrayList != null ? Collections.unmodifiableList(arrayList) : Collections.emptyList();
        int size = listUnmodifiableList.size();
        int i17 = 0;
        ArrayList arrayList2 = null;
        while (i17 < size) {
            String str2 = (String) listUnmodifiableList.get(i17);
            long jCurrentTimeMillis = System.currentTimeMillis();
            int length4 = str2.length();
            int iH = on.c.h(str2, i15, length4, ';');
            int iH2 = on.c.h(str2, i15, iH, '=');
            if (iH2 == iH) {
                list = listUnmodifiableList;
                i10 = i15;
                jVar = null;
            } else {
                String strV = on.c.v(i15, iH2, str2);
                if (strV.isEmpty()) {
                    list = listUnmodifiableList;
                    i10 = i15;
                } else {
                    int length5 = strV.length();
                    while (true) {
                        if (i15 >= length5) {
                            i15 = -1;
                            break;
                        }
                        char cCharAt = strV.charAt(i15);
                        if (cCharAt <= 31 || cCharAt >= 127) {
                            break;
                        } else {
                            i15++;
                        }
                    }
                    if (i15 != -1) {
                        list = listUnmodifiableList;
                        i10 = 0;
                    } else {
                        String strV2 = on.c.v(iH2 + 1, iH, str2);
                        int length6 = strV2.length();
                        int i18 = 0;
                        while (true) {
                            if (i18 >= length6) {
                                i6 = -1;
                                break;
                            }
                            char cCharAt2 = strV2.charAt(i18);
                            if (cCharAt2 <= 31 || cCharAt2 >= 127) {
                                i6 = i18;
                                break;
                            }
                            i18++;
                        }
                        if (i6 == -1) {
                            int i19 = iH + 1;
                            long jB = 253402300799999L;
                            String str3 = null;
                            long j11 = -1;
                            boolean z2 = false;
                            boolean z3 = false;
                            boolean z9 = true;
                            boolean z10 = false;
                            String str4 = null;
                            while (true) {
                                if (i19 < length4) {
                                    int iH3 = on.c.h(str2, i19, length4, ';');
                                    int iH4 = on.c.h(str2, i19, iH3, '=');
                                    String strV3 = on.c.v(i19, iH4, str2);
                                    String strV4 = iH4 < iH3 ? on.c.v(iH4 + 1, iH3, str2) : "";
                                    if (strV3.equalsIgnoreCase("expires")) {
                                        try {
                                            jB = j.b(strV4.length(), strV4);
                                            z10 = true;
                                        } catch (NumberFormatException | IllegalArgumentException unused) {
                                        }
                                    } else if (strV3.equalsIgnoreCase("max-age")) {
                                        try {
                                            j11 = Long.parseLong(strV4);
                                            if (j11 <= 0) {
                                                j11 = Long.MIN_VALUE;
                                            }
                                        } catch (NumberFormatException e3) {
                                            if (!strV4.matches("-?\\d+")) {
                                                throw e3;
                                            }
                                            if (strV4.startsWith("-")) {
                                                j11 = Long.MIN_VALUE;
                                            } else {
                                                j11 = Long.MAX_VALUE;
                                            }
                                        }
                                        z10 = true;
                                    } else if (strV3.equalsIgnoreCase("domain")) {
                                        if (strV4.endsWith(".")) {
                                            throw new IllegalArgumentException();
                                        }
                                        if (strV4.startsWith(".")) {
                                            strV4 = strV4.substring(1);
                                        }
                                        String strC = on.c.c(strV4);
                                        if (strC == null) {
                                            throw new IllegalArgumentException();
                                        }
                                        str3 = strC;
                                        z9 = false;
                                    } else if (strV3.equalsIgnoreCase("path")) {
                                        str4 = strV4;
                                    } else if (strV3.equalsIgnoreCase("secure")) {
                                        z2 = true;
                                    } else if (strV3.equalsIgnoreCase("httponly")) {
                                        z3 = true;
                                    }
                                    i19 = iH3 + 1;
                                } else {
                                    if (j11 == Long.MIN_VALUE) {
                                        j10 = Long.MIN_VALUE;
                                    } else if (j11 != -1) {
                                        long j12 = jCurrentTimeMillis + (j11 <= 9223372036854775L ? j11 * 1000 : Long.MAX_VALUE);
                                        j10 = (j12 < jCurrentTimeMillis || j12 > 253402300799999L) ? 253402300799999L : j12;
                                    } else {
                                        j10 = jB;
                                    }
                                    String str5 = pVar.f18442d;
                                    if (str3 == null) {
                                        str3 = str5;
                                    } else {
                                        if (!(str5.equals(str3) || (str5.endsWith(str3) && str5.charAt((str5.length() - str3.length()) - 1) == '.' && !on.c.f19561q.matcher(str5).matches()))) {
                                        }
                                        i10 = 0;
                                    }
                                    if (str5.length() != str3.length()) {
                                        PublicSuffixDatabase publicSuffixDatabase = PublicSuffixDatabase.f19493h;
                                        publicSuffixDatabase.getClass();
                                        String[] strArrSplit4 = IDN.toUnicode(str3).split("\\.");
                                        if (publicSuffixDatabase.f19494a.get() || !publicSuffixDatabase.f19494a.compareAndSet(false, true)) {
                                            try {
                                                publicSuffixDatabase.f19495b.await();
                                            } catch (InterruptedException unused2) {
                                                Thread.currentThread().interrupt();
                                            }
                                        } else {
                                            boolean z11 = false;
                                            while (true) {
                                                try {
                                                    try {
                                                        publicSuffixDatabase.b();
                                                        break;
                                                    } catch (Throwable th2) {
                                                        if (z11) {
                                                            Thread.currentThread().interrupt();
                                                        }
                                                        throw th2;
                                                    }
                                                } catch (InterruptedIOException unused3) {
                                                    Thread.interrupted();
                                                    z11 = true;
                                                } catch (IOException e10) {
                                                    un.h.f24158a.l(5, "Failed to read public suffix list", e10);
                                                    if (z11) {
                                                        Thread.currentThread().interrupt();
                                                    }
                                                }
                                            }
                                            if (z11) {
                                                Thread.currentThread().interrupt();
                                            }
                                        }
                                        synchronized (publicSuffixDatabase) {
                                            if (publicSuffixDatabase.f19496c == null) {
                                                throw new IllegalStateException("Unable to load publicsuffixes.gz resource from the classpath.");
                                            }
                                        }
                                        int length7 = strArrSplit4.length;
                                        byte[][] bArr = new byte[length7][];
                                        for (int i20 = 0; i20 < strArrSplit4.length; i20++) {
                                            bArr[i20] = strArrSplit4[i20].getBytes(on.c.f19553i);
                                        }
                                        int i21 = 0;
                                        while (true) {
                                            if (i21 >= length7) {
                                                i11 = 1;
                                                strA = null;
                                                break;
                                            } else {
                                                strA = PublicSuffixDatabase.a(publicSuffixDatabase.f19496c, bArr, i21);
                                                if (strA != null) {
                                                    i11 = 1;
                                                    break;
                                                }
                                                i21++;
                                            }
                                        }
                                        if (length7 > i11) {
                                            byte[][] bArr2 = (byte[][]) bArr.clone();
                                            list = listUnmodifiableList;
                                            int i22 = 0;
                                            while (true) {
                                                if (i22 < bArr2.length - i11) {
                                                    bArr2[i22] = PublicSuffixDatabase.f19490e;
                                                    strA2 = PublicSuffixDatabase.a(publicSuffixDatabase.f19496c, bArr2, i22);
                                                    if (strA2 != null) {
                                                        break;
                                                    }
                                                    i22++;
                                                    i11 = 1;
                                                }
                                            }
                                            if (strA2 != null) {
                                                strA3 = null;
                                                break;
                                            }
                                            i14 = 0;
                                            while (true) {
                                                if (i14 < length7 - 1) {
                                                    strA3 = null;
                                                    break;
                                                }
                                                strA3 = PublicSuffixDatabase.a(publicSuffixDatabase.f19497d, bArr, i14);
                                                if (strA3 != null) {
                                                    break;
                                                } else {
                                                    i14++;
                                                }
                                            }
                                            if (strA3 != null) {
                                                strArrSplit = "!".concat(strA3).split("\\.");
                                            } else if (strA == null || strA2 != null) {
                                                if (strA != null) {
                                                    strArrSplit = strA.split("\\.");
                                                } else {
                                                    strArrSplit = PublicSuffixDatabase.f19491f;
                                                }
                                                if (strA2 != null) {
                                                    strArrSplit2 = strA2.split("\\.");
                                                } else {
                                                    strArrSplit2 = PublicSuffixDatabase.f19491f;
                                                }
                                                if (strArrSplit.length <= strArrSplit2.length) {
                                                    strArrSplit = strArrSplit2;
                                                }
                                            } else {
                                                strArrSplit = PublicSuffixDatabase.f19492g;
                                            }
                                            if (strArrSplit4.length == strArrSplit.length) {
                                                i12 = 0;
                                                if (strArrSplit[0].charAt(0) != '!') {
                                                    string = null;
                                                }
                                                if (string == null) {
                                                    i10 = 0;
                                                }
                                            } else {
                                                i12 = 0;
                                            }
                                            if (strArrSplit[i12].charAt(i12) == '!') {
                                                length = strArrSplit4.length;
                                                length2 = strArrSplit.length;
                                            } else {
                                                length = strArrSplit4.length;
                                                length2 = strArrSplit.length + 1;
                                            }
                                            sb2 = new StringBuilder();
                                            strArrSplit3 = str3.split("\\.");
                                            for (i13 = length - length2; i13 < strArrSplit3.length; i13++) {
                                                sb2.append(strArrSplit3[i13]);
                                                sb2.append('.');
                                            }
                                            sb2.deleteCharAt(sb2.length() - 1);
                                            string = sb2.toString();
                                            if (string == null) {
                                                i10 = 0;
                                            }
                                        } else {
                                            list = listUnmodifiableList;
                                        }
                                        strA2 = null;
                                        if (strA2 != null) {
                                            strA3 = null;
                                            break;
                                        }
                                        i14 = 0;
                                        while (true) {
                                            if (i14 < length7 - 1) {
                                                strA3 = null;
                                                break;
                                            }
                                            strA3 = PublicSuffixDatabase.a(publicSuffixDatabase.f19497d, bArr, i14);
                                            if (strA3 != null) {
                                                break;
                                                break;
                                            }
                                            i14++;
                                        }
                                        if (strA3 != null) {
                                            strArrSplit = "!".concat(strA3).split("\\.");
                                        } else if (strA == null) {
                                            if (strA != null) {
                                                strArrSplit = strA.split("\\.");
                                            } else {
                                                strArrSplit = PublicSuffixDatabase.f19491f;
                                            }
                                            if (strA2 != null) {
                                                strArrSplit2 = strA2.split("\\.");
                                            } else {
                                                strArrSplit2 = PublicSuffixDatabase.f19491f;
                                            }
                                            if (strArrSplit.length <= strArrSplit2.length) {
                                                strArrSplit = strArrSplit2;
                                            }
                                        } else {
                                            if (strA != null) {
                                                strArrSplit = strA.split("\\.");
                                            } else {
                                                strArrSplit = PublicSuffixDatabase.f19491f;
                                            }
                                            if (strA2 != null) {
                                                strArrSplit2 = strA2.split("\\.");
                                            } else {
                                                strArrSplit2 = PublicSuffixDatabase.f19491f;
                                            }
                                            if (strArrSplit.length <= strArrSplit2.length) {
                                                strArrSplit = strArrSplit2;
                                            }
                                        }
                                        if (strArrSplit4.length == strArrSplit.length) {
                                            i12 = 0;
                                            if (strArrSplit[0].charAt(0) != '!') {
                                                string = null;
                                            }
                                            if (string == null) {
                                                i10 = 0;
                                            }
                                        } else {
                                            i12 = 0;
                                        }
                                        if (strArrSplit[i12].charAt(i12) == '!') {
                                            length = strArrSplit4.length;
                                            length2 = strArrSplit.length;
                                        } else {
                                            length = strArrSplit4.length;
                                            length2 = strArrSplit.length + 1;
                                        }
                                        sb2 = new StringBuilder();
                                        strArrSplit3 = str3.split("\\.");
                                        while (i13 < strArrSplit3.length) {
                                            sb2.append(strArrSplit3[i13]);
                                            sb2.append('.');
                                        }
                                        sb2.deleteCharAt(sb2.length() - 1);
                                        string = sb2.toString();
                                        if (string == null) {
                                            i10 = 0;
                                        }
                                    } else {
                                        list = listUnmodifiableList;
                                    }
                                    String str6 = str4;
                                    if (str6 == null || !str6.startsWith("/")) {
                                        String strE = pVar.e();
                                        int iLastIndexOf = strE.lastIndexOf(47);
                                        if (iLastIndexOf != 0) {
                                            i10 = 0;
                                            strSubstring = strE.substring(0, iLastIndexOf);
                                        } else {
                                            i10 = 0;
                                            strSubstring = "/";
                                        }
                                        str = strSubstring;
                                    } else {
                                        str = str6;
                                        i10 = 0;
                                    }
                                    jVar = new j(strV, strV2, j10, str3, str, z2, z3, z9, z10);
                                }
                            }
                        }
                        list = listUnmodifiableList;
                        i10 = 0;
                    }
                }
                jVar = null;
            }
            if (jVar != null) {
                if (arrayList2 == null) {
                    arrayList2 = new ArrayList();
                }
                arrayList2.add(jVar);
            }
            i17++;
            i15 = i10;
            listUnmodifiableList = list;
        }
        if ((arrayList2 != null ? Collections.unmodifiableList(arrayList2) : Collections.emptyList()).isEmpty()) {
            return;
        }
        kVar.getClass();
    }

    public static int e(String str, int i6, String str2) {
        while (i6 < str.length() && str2.indexOf(str.charAt(i6)) == -1) {
            i6++;
        }
        return i6;
    }
}
