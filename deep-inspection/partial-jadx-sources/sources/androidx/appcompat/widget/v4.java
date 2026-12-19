package androidx.appcompat.widget;

import android.content.Context;
import android.view.View;
import android.view.WindowManager;
import java.io.IOException;
import java.io.Serializable;
import java.net.Proxy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class v4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1336a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1337b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f1338c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f1339d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f1340e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f1341f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Object f1342g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f1343h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Serializable f1344i;

    public v4(nn.a aVar, r6.c cVar, nn.x xVar, qh.a aVar2) {
        this.f1336a = 3;
        this.f1342g = Collections.emptyList();
        this.f1343h = Collections.emptyList();
        this.f1344i = new ArrayList();
        this.f1338c = aVar;
        this.f1339d = cVar;
        this.f1340e = xVar;
        this.f1341f = aVar2;
        Proxy proxy = aVar.f18330h;
        if (proxy != null) {
            this.f1342g = Collections.singletonList(proxy);
        } else {
            List<Proxy> listSelect = aVar.f18329g.select(aVar.f18323a.m());
            this.f1342g = (listSelect == null || listSelect.isEmpty()) ? on.c.n(Proxy.NO_PROXY) : on.c.m(listSelect);
        }
        this.f1337b = 0;
    }

    public final nn.p a() {
        if (((String) this.f1338c) == null) {
            throw new IllegalStateException("scheme == null");
        }
        if (((String) this.f1341f) != null) {
            return new nn.p(this);
        }
        throw new IllegalStateException("host == null");
    }

    public final void b(nn.d0 d0Var, IOException iOException) {
        if (d0Var.f18368b.type() != Proxy.Type.DIRECT) {
            Object obj = this.f1338c;
            if (((nn.a) obj).f18329g != null) {
                ((nn.a) obj).f18329g.connectFailed(((nn.a) obj).f18323a.m(), d0Var.f18368b.address(), iOException);
            }
        }
        r6.c cVar = (r6.c) this.f1339d;
        synchronized (cVar) {
            ((Set) cVar.f21244h).add(d0Var);
        }
    }

    public final void c() {
        if (d()) {
            ((WindowManager) ((Context) this.f1338c).getSystemService("window")).removeView((View) this.f1339d);
        }
    }

    public final boolean d() {
        return ((View) this.f1339d).getParent() != null;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01f0  */
    /* JADX WARN: Code duplicated, block: B:103:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:110:0x0207  */
    /* JADX WARN: Code duplicated, block: B:119:0x0230  */
    /* JADX WARN: Code duplicated, block: B:122:0x0236  */
    /* JADX WARN: Code duplicated, block: B:123:0x0238  */
    /* JADX WARN: Code duplicated, block: B:125:0x0253  */
    /* JADX WARN: Code duplicated, block: B:128:0x026f  */
    /* JADX WARN: Code duplicated, block: B:193:0x03f3  */
    /* JADX WARN: Code duplicated, block: B:227:0x01fe A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:228:0x0200 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:230:0x01fc A[EDGE_INSN: B:230:0x01fc->B:105:0x01fc BREAK  A[LOOP:5: B:101:0x01f1->B:232:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:33:0x0062  */
    /* JADX WARN: Code duplicated, block: B:68:0x012d  */
    /* JADX WARN: Code duplicated, block: B:71:0x013b  */
    /* JADX WARN: Code duplicated, block: B:72:0x0140  */
    /* JADX WARN: Code duplicated, block: B:95:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:97:0x01ea  */
    /* JADX WARN: Code duplicated, block: B:99:0x01ee  */
    /* JADX WARN: Instruction removed from duplicated block: B:123:0x0238, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:193:0x03f3, please report this as an issue */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 1 */
    public final void e(nn.p pVar, String str) {
        int i6;
        byte b3;
        byte b10;
        int i10;
        int i11;
        byte bCharAt;
        int i12;
        int i13;
        int i14;
        boolean z2;
        char c3;
        int i15;
        char cCharAt;
        int i16;
        int i17;
        String str2;
        int i18;
        int i19;
        String str3;
        int i20;
        String str4;
        int i21;
        String str5;
        char c7;
        char cCharAt2;
        int iS = on.c.s(0, str.length(), str);
        int iT = on.c.t(iS, str.length(), str);
        byte b11 = -1;
        if (iT - iS >= 2) {
            char cCharAt3 = str.charAt(iS);
            char c10 = 'Z';
            if ((cCharAt3 >= 'a' && cCharAt3 <= 'z') || (cCharAt3 >= 'A' && cCharAt3 <= 'Z')) {
                int i22 = iS;
                while (true) {
                    i22++;
                    if (i22 < iT) {
                        char cCharAt4 = str.charAt(i22);
                        if ((cCharAt4 >= 'a' && cCharAt4 <= 'z') || ((cCharAt4 >= 'A' && cCharAt4 <= c10) || ((cCharAt4 >= '0' && cCharAt4 <= '9') || cCharAt4 == '+' || cCharAt4 == '-' || cCharAt4 == '.'))) {
                            c10 = 'Z';
                        } else if (cCharAt4 == ':') {
                            i6 = i22;
                            break;
                        }
                    }
                    i6 = -1;
                    break;
                }
            } else {
                i6 = -1;
                break;
            }
        } else {
            i6 = -1;
            break;
        }
        if (i6 != -1) {
            int i23 = i6;
            if (str.regionMatches(true, iS, "https:", 0, 6)) {
                this.f1338c = "https";
                iS += 6;
            } else {
                if (!str.regionMatches(true, iS, "http:", 0, 5)) {
                    throw new IllegalArgumentException("Expected URL scheme 'http' or 'https' but was '" + str.substring(0, i23) + "'");
                }
                this.f1338c = "http";
                iS += 5;
            }
        } else {
            if (pVar == null) {
                throw new IllegalArgumentException("Expected URL scheme 'http' or 'https' but no colon was found");
            }
            this.f1338c = pVar.f18439a;
        }
        int i24 = iS;
        int i25 = 0;
        while (true) {
            b3 = 92;
            b10 = 47;
            if (i24 >= iT || !((cCharAt2 = str.charAt(i24)) == '\\' || cCharAt2 == '/')) {
                break;
            }
            i25++;
            i24++;
        }
        byte b12 = 63;
        byte b13 = 35;
        if (i25 >= 2 || pVar == null) {
            i10 = iS + i25;
            boolean z3 = false;
            boolean z9 = false;
            while (true) {
                i11 = on.c.i(str, i10, iT, "@/\\?#");
                if (i11 != iT) {
                    bCharAt = str.charAt(i11);
                } else {
                    bCharAt = b11;
                }
                if (bCharAt == b11 || bCharAt == b13 || bCharAt == b10 || bCharAt == b3 || bCharAt == b12) {
                    break;
                }
                if (bCharAt == 64) {
                    if (z3) {
                        i17 = i11;
                        this.f1340e = ((String) this.f1340e) + "%40" + nn.p.a(str, i10, i17, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true);
                    } else {
                        int iH = on.c.h(str, i10, i11, ':');
                        i17 = i11;
                        String strA = nn.p.a(str, i10, iH, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true);
                        if (z9) {
                            strA = ((String) this.f1339d) + "%40" + strA;
                        }
                        this.f1339d = strA;
                        if (iH != i17) {
                            this.f1340e = nn.p.a(str, iH + 1, i17, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true);
                            z3 = true;
                        }
                        z9 = true;
                    }
                    i10 = i17 + 1;
                }
                b13 = 35;
                b12 = 63;
                b10 = 47;
                b11 = -1;
                b3 = 92;
            }
            i12 = i10;
            while (true) {
                if (i12 >= i11) {
                    cCharAt = str.charAt(i12);
                    if (cCharAt != ':') {
                        i13 = i12;
                        break;
                    }
                    if (cCharAt != '[') {
                        i16 = 1;
                        do {
                            i12++;
                            if (i12 < i11) {
                                break;
                            }
                        } while (str.charAt(i12) != ']');
                    } else {
                        i16 = 1;
                    }
                    i12 += i16;
                } else {
                    i13 = i11;
                    break;
                }
            }
            i14 = i13 + 1;
            if (i14 < i11) {
                this.f1341f = on.c.c(nn.p.i(str, i10, false, i13));
                c3 = '\"';
                try {
                    i15 = Integer.parseInt(nn.p.a(str, i14, i11, "", false, false, false, true));
                    if (i15 > 0 || i15 > 65535) {
                        i15 = -1;
                    }
                } catch (NumberFormatException unused) {
                }
                this.f1337b = i15;
                if (i15 != -1) {
                    throw new IllegalArgumentException("Invalid URL port: \"" + str.substring(i14, i11) + '\"');
                }
                z2 = false;
            } else {
                z2 = false;
                c3 = '\"';
                this.f1341f = on.c.c(nn.p.i(str, i10, false, i13));
                this.f1337b = nn.p.c((String) this.f1338c);
            }
            if (((String) this.f1341f) != null) {
                throw new IllegalArgumentException("Invalid URL host: \"" + str.substring(i10, i13) + c3);
            }
            iS = i11;
        } else if (pVar.f18439a.equals((String) this.f1338c)) {
            this.f1339d = pVar.h();
            this.f1340e = pVar.d();
            this.f1341f = pVar.f18442d;
            this.f1337b = pVar.f18443e;
            ((List) this.f1342g).clear();
            ((List) this.f1342g).addAll(pVar.f());
            if (iS == iT || str.charAt(iS) == '#') {
                String strG = pVar.g();
                this.f1343h = strG != null ? nn.p.l(nn.p.b(strG, " \"'<>#", true, false, true, true)) : null;
            }
            z2 = false;
        } else {
            i10 = iS + i25;
            boolean z10 = false;
            boolean z11 = false;
            while (true) {
                i11 = on.c.i(str, i10, iT, "@/\\?#");
                if (i11 != iT) {
                    bCharAt = str.charAt(i11);
                } else {
                    bCharAt = b11;
                }
                if (bCharAt == b11) {
                    break;
                } else {
                    break;
                }
                b13 = 35;
                b12 = 63;
                b10 = 47;
                b11 = -1;
                b3 = 92;
            }
            i12 = i10;
            while (true) {
                if (i12 >= i11) {
                    cCharAt = str.charAt(i12);
                    if (cCharAt != ':') {
                        i13 = i12;
                        break;
                    }
                    if (cCharAt != '[') {
                        i16 = 1;
                        do {
                            i12++;
                            if (i12 < i11) {
                                break;
                                break;
                            }
                        } while (str.charAt(i12) != ']');
                    } else {
                        i16 = 1;
                    }
                    i12 += i16;
                } else {
                    i13 = i11;
                    break;
                }
            }
            i14 = i13 + 1;
            if (i14 < i11) {
                this.f1341f = on.c.c(nn.p.i(str, i10, false, i13));
                c3 = '\"';
                i15 = Integer.parseInt(nn.p.a(str, i14, i11, "", false, false, false, true));
                if (i15 > 0) {
                    i15 = -1;
                } else {
                    i15 = -1;
                }
                this.f1337b = i15;
                if (i15 != -1) {
                    throw new IllegalArgumentException("Invalid URL port: \"" + str.substring(i14, i11) + '\"');
                }
                z2 = false;
            } else {
                z2 = false;
                c3 = '\"';
                this.f1341f = on.c.c(nn.p.i(str, i10, false, i13));
                this.f1337b = nn.p.c((String) this.f1338c);
            }
            if (((String) this.f1341f) != null) {
                throw new IllegalArgumentException("Invalid URL host: \"" + str.substring(i10, i13) + c3);
            }
            iS = i11;
        }
        int i26 = on.c.i(str, iS, iT, "?#");
        if (iS == i26) {
            str2 = str;
            str3 = str2;
        } else {
            char cCharAt5 = str.charAt(iS);
            String str6 = "";
            if (cCharAt5 == '/' || cCharAt5 == '\\') {
                ((List) this.f1342g).clear();
                ((List) this.f1342g).add("");
                str2 = str;
                i18 = i26;
                i19 = i26;
                str3 = str;
                i20 = iT;
                str4 = str;
                i21 = iS + 1;
                str5 = str;
            } else {
                List list = (List) this.f1342g;
                list.set(list.size() - 1, "");
                i18 = i26;
                i19 = i18;
                i21 = iS;
                str4 = str;
                str2 = str4;
                str3 = str2;
                i20 = iT;
                str5 = str3;
            }
            while (i21 < i19) {
                int i27 = on.c.i(str4, i21, i19, "/\\");
                boolean z12 = i27 < i19 ? true : z2;
                String str7 = str6;
                String strA2 = nn.p.a(str5, i21, i27, " \"<>^`{}|/\\?#", true, false, false, true);
                if (!(strA2.equals(".") || strA2.equalsIgnoreCase("%2e"))) {
                    if (strA2.equals("..") || strA2.equalsIgnoreCase("%2e.") || strA2.equalsIgnoreCase(".%2e") || strA2.equalsIgnoreCase("%2e%2e")) {
                        List list2 = (List) this.f1342g;
                        if (!((String) list2.remove(list2.size() - 1)).isEmpty() || ((List) this.f1342g).isEmpty()) {
                            ((List) this.f1342g).add(str7);
                        } else {
                            List list3 = (List) this.f1342g;
                            list3.set(list3.size() - 1, str7);
                        }
                    } else {
                        List list4 = (List) this.f1342g;
                        if (((String) list4.get(list4.size() - 1)).isEmpty()) {
                            List list5 = (List) this.f1342g;
                            list5.set(list5.size() - 1, strA2);
                        } else {
                            ((List) this.f1342g).add(strA2);
                        }
                        if (z12) {
                            ((List) this.f1342g).add(str7);
                        }
                    }
                }
                str6 = str7;
                if (z12) {
                    z2 = false;
                    str2 = str2;
                    i18 = i18;
                    i19 = i19;
                    str3 = str3;
                    i20 = i20;
                    str4 = str4;
                    i21 = i27 + 1;
                    str5 = str5;
                } else {
                    i21 = i27;
                    z2 = false;
                }
            }
            i26 = i18;
            iT = i20;
        }
        if (i26 >= iT || str2.charAt(i26) != '?') {
            c7 = '#';
        } else {
            c7 = '#';
            int iH2 = on.c.h(str2, i26, iT, '#');
            this.f1343h = nn.p.l(nn.p.a(str3, i26 + 1, iH2, " \"'<>#", true, false, true, true));
            i26 = iH2;
        }
        if (i26 >= iT || str2.charAt(i26) != c7) {
            return;
        }
        this.f1344i = nn.p.a(str3, i26 + 1, iT, "", true, false, false, false);
    }

    public final String toString() {
        switch (this.f1336a) {
            case 2:
                StringBuilder sb2 = new StringBuilder();
                String str = (String) this.f1338c;
                if (str != null) {
                    sb2.append(str);
                    sb2.append("://");
                } else {
                    sb2.append("//");
                }
                if (!((String) this.f1339d).isEmpty() || !((String) this.f1340e).isEmpty()) {
                    sb2.append((String) this.f1339d);
                    if (!((String) this.f1340e).isEmpty()) {
                        sb2.append(':');
                        sb2.append((String) this.f1340e);
                    }
                    sb2.append('@');
                }
                String str2 = (String) this.f1341f;
                if (str2 != null) {
                    if (str2.indexOf(58) != -1) {
                        sb2.append('[');
                        sb2.append((String) this.f1341f);
                        sb2.append(']');
                    } else {
                        sb2.append((String) this.f1341f);
                    }
                }
                int iC = this.f1337b;
                if (iC != -1 || ((String) this.f1338c) != null) {
                    if (iC == -1) {
                        iC = nn.p.c((String) this.f1338c);
                    }
                    String str3 = (String) this.f1338c;
                    if (str3 == null || iC != nn.p.c(str3)) {
                        sb2.append(':');
                        sb2.append(iC);
                    }
                }
                List list = (List) this.f1342g;
                int size = list.size();
                for (int i6 = 0; i6 < size; i6++) {
                    sb2.append('/');
                    sb2.append((String) list.get(i6));
                }
                if (((List) this.f1343h) != null) {
                    sb2.append('?');
                    List list2 = (List) this.f1343h;
                    int size2 = list2.size();
                    for (int i10 = 0; i10 < size2; i10 += 2) {
                        String str4 = (String) list2.get(i10);
                        String str5 = (String) list2.get(i10 + 1);
                        if (i10 > 0) {
                            sb2.append('&');
                        }
                        sb2.append(str4);
                        if (str5 != null) {
                            sb2.append('=');
                            sb2.append(str5);
                        }
                    }
                }
                if (((String) this.f1344i) != null) {
                    sb2.append('#');
                    sb2.append((String) this.f1344i);
                }
                return sb2.toString();
            default:
                return super.toString();
        }
    }

    public v4(h7.a aVar, h7.a aVar2, h7.a aVar3, h7.a aVar4, h7.a aVar5, h7.a aVar6, h7.a aVar7, int i6) {
        this.f1336a = 1;
        this.f1338c = aVar;
        this.f1339d = aVar2;
        this.f1340e = aVar3;
        this.f1341f = aVar4;
        this.f1342g = aVar5;
        this.f1343h = aVar6;
        this.f1344i = aVar7;
        this.f1337b = i6;
    }

    public v4() {
        this.f1336a = 2;
        this.f1339d = "";
        this.f1340e = "";
        this.f1337b = -1;
        ArrayList arrayList = new ArrayList();
        this.f1342g = arrayList;
        arrayList.add("");
    }
}
