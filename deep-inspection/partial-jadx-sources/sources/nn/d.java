package nn;

import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f18354a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f18355b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f18356c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f18357d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f18358e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f18359f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f18360g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f18361h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f18362i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f18363j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f18364k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f18365l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f18366m;

    static {
        c cVar = new c();
        cVar.f18351a = true;
        new d(cVar);
        c cVar2 = new c();
        cVar2.f18353c = true;
        long seconds = TimeUnit.SECONDS.toSeconds(Integer.MAX_VALUE);
        cVar2.f18352b = seconds <= 2147483647L ? (int) seconds : Integer.MAX_VALUE;
        new d(cVar2);
    }

    public d(boolean z2, boolean z3, int i6, int i10, boolean z9, boolean z10, boolean z11, int i11, int i12, boolean z12, boolean z13, boolean z14, String str) {
        this.f18354a = z2;
        this.f18355b = z3;
        this.f18356c = i6;
        this.f18357d = i10;
        this.f18358e = z9;
        this.f18359f = z10;
        this.f18360g = z11;
        this.f18361h = i11;
        this.f18362i = i12;
        this.f18363j = z12;
        this.f18364k = z13;
        this.f18365l = z14;
        this.f18366m = str;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0042  */
    /* JADX WARN: Code duplicated, block: B:36:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:39:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:40:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:42:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:43:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:45:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:46:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:48:0x00de  */
    /* JADX WARN: Code duplicated, block: B:49:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:51:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:54:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:55:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:57:0x0102  */
    /* JADX WARN: Code duplicated, block: B:58:0x0105  */
    /* JADX WARN: Code duplicated, block: B:60:0x010d  */
    /* JADX WARN: Code duplicated, block: B:61:0x0116  */
    /* JADX WARN: Code duplicated, block: B:63:0x011e  */
    /* JADX WARN: Code duplicated, block: B:64:0x0124  */
    /* JADX WARN: Code duplicated, block: B:66:0x012d  */
    /* JADX WARN: Code duplicated, block: B:67:0x0130  */
    /* JADX WARN: Code duplicated, block: B:69:0x0138  */
    /* JADX WARN: Code duplicated, block: B:70:0x013b  */
    /* JADX WARN: Code duplicated, block: B:72:0x0143  */
    /* JADX WARN: Code duplicated, block: B:95:0x0145 A[SYNTHETIC] */
    public static d a(o oVar) {
        int i6;
        int iE;
        String strTrim;
        int iE2;
        String strTrim2;
        char cCharAt;
        o oVar2 = oVar;
        int length = oVar2.f18437a.length / 2;
        int i10 = 0;
        boolean z2 = true;
        String str = null;
        boolean z3 = false;
        boolean z9 = false;
        int iC = -1;
        int iC2 = -1;
        boolean z10 = false;
        boolean z11 = false;
        boolean z12 = false;
        int iC3 = -1;
        int iC4 = -1;
        boolean z13 = false;
        boolean z14 = false;
        boolean z15 = false;
        while (i10 < length) {
            String strD = oVar2.d(i10);
            String strF = oVar2.f(i10);
            if (strD.equalsIgnoreCase("Cache-Control")) {
                if (str == null) {
                    str = strF;
                }
                for (i6 = 0; i6 < strF.length(); i6 = iE2) {
                    iE = rn.f.e(strF, i6, "=,;");
                    strTrim = strF.substring(i6, iE).trim();
                    if (iE != strF.length() || strF.charAt(iE) == ',' || strF.charAt(iE) == ';') {
                        iE2 = iE + 1;
                        strTrim2 = null;
                    } else {
                        while (true) {
                            iE++;
                            if (iE >= strF.length() || ((cCharAt = strF.charAt(iE)) != ' ' && cCharAt != '\t')) {
                                break;
                            }
                        }
                        if (iE >= strF.length() || strF.charAt(iE) != '\"') {
                            iE2 = rn.f.e(strF, iE, ",;");
                            strTrim2 = strF.substring(iE, iE2).trim();
                        } else {
                            int i11 = iE + 1;
                            int iE3 = rn.f.e(strF, i11, "\"");
                            strTrim2 = strF.substring(i11, iE3);
                            iE2 = iE3 + 1;
                        }
                    }
                    if ("no-cache".equalsIgnoreCase(strTrim)) {
                        z3 = true;
                    } else if ("no-store".equalsIgnoreCase(strTrim)) {
                        z9 = true;
                    } else if ("max-age".equalsIgnoreCase(strTrim)) {
                        iC = rn.f.c(-1, strTrim2);
                    } else if ("s-maxage".equalsIgnoreCase(strTrim)) {
                        iC2 = rn.f.c(-1, strTrim2);
                    } else if ("private".equalsIgnoreCase(strTrim)) {
                        z10 = true;
                    } else if ("public".equalsIgnoreCase(strTrim)) {
                        z11 = true;
                    } else if ("must-revalidate".equalsIgnoreCase(strTrim)) {
                        z12 = true;
                    } else if ("max-stale".equalsIgnoreCase(strTrim)) {
                        iC3 = rn.f.c(Integer.MAX_VALUE, strTrim2);
                    } else if ("min-fresh".equalsIgnoreCase(strTrim)) {
                        iC4 = rn.f.c(-1, strTrim2);
                    } else if ("only-if-cached".equalsIgnoreCase(strTrim)) {
                        z13 = true;
                    } else if ("no-transform".equalsIgnoreCase(strTrim)) {
                        z14 = true;
                    } else if ("immutable".equalsIgnoreCase(strTrim)) {
                        z15 = true;
                    }
                }
                i10++;
                oVar2 = oVar;
            } else {
                if (strD.equalsIgnoreCase("Pragma")) {
                }
                i10++;
                oVar2 = oVar;
            }
            z2 = false;
            while (i6 < strF.length()) {
                iE = rn.f.e(strF, i6, "=,;");
                strTrim = strF.substring(i6, iE).trim();
                if (iE != strF.length()) {
                    iE2 = iE + 1;
                    strTrim2 = null;
                } else {
                    iE2 = iE + 1;
                    strTrim2 = null;
                }
                if ("no-cache".equalsIgnoreCase(strTrim)) {
                    z3 = true;
                } else if ("no-store".equalsIgnoreCase(strTrim)) {
                    z9 = true;
                } else if ("max-age".equalsIgnoreCase(strTrim)) {
                    iC = rn.f.c(-1, strTrim2);
                } else if ("s-maxage".equalsIgnoreCase(strTrim)) {
                    iC2 = rn.f.c(-1, strTrim2);
                } else if ("private".equalsIgnoreCase(strTrim)) {
                    z10 = true;
                } else if ("public".equalsIgnoreCase(strTrim)) {
                    z11 = true;
                } else if ("must-revalidate".equalsIgnoreCase(strTrim)) {
                    z12 = true;
                } else if ("max-stale".equalsIgnoreCase(strTrim)) {
                    iC3 = rn.f.c(Integer.MAX_VALUE, strTrim2);
                } else if ("min-fresh".equalsIgnoreCase(strTrim)) {
                    iC4 = rn.f.c(-1, strTrim2);
                } else if ("only-if-cached".equalsIgnoreCase(strTrim)) {
                    z13 = true;
                } else if ("no-transform".equalsIgnoreCase(strTrim)) {
                    z14 = true;
                } else if ("immutable".equalsIgnoreCase(strTrim)) {
                    z15 = true;
                }
            }
            i10++;
            oVar2 = oVar;
        }
        return new d(z3, z9, iC, iC2, z10, z11, z12, iC3, iC4, z13, z14, z15, !z2 ? null : str);
    }

    public final String toString() {
        String string = this.f18366m;
        if (string == null) {
            StringBuilder sb2 = new StringBuilder();
            if (this.f18354a) {
                sb2.append("no-cache, ");
            }
            if (this.f18355b) {
                sb2.append("no-store, ");
            }
            int i6 = this.f18356c;
            if (i6 != -1) {
                sb2.append("max-age=");
                sb2.append(i6);
                sb2.append(", ");
            }
            int i10 = this.f18357d;
            if (i10 != -1) {
                sb2.append("s-maxage=");
                sb2.append(i10);
                sb2.append(", ");
            }
            if (this.f18358e) {
                sb2.append("private, ");
            }
            if (this.f18359f) {
                sb2.append("public, ");
            }
            if (this.f18360g) {
                sb2.append("must-revalidate, ");
            }
            int i11 = this.f18361h;
            if (i11 != -1) {
                sb2.append("max-stale=");
                sb2.append(i11);
                sb2.append(", ");
            }
            int i12 = this.f18362i;
            if (i12 != -1) {
                sb2.append("min-fresh=");
                sb2.append(i12);
                sb2.append(", ");
            }
            if (this.f18363j) {
                sb2.append("only-if-cached, ");
            }
            if (this.f18364k) {
                sb2.append("no-transform, ");
            }
            if (this.f18365l) {
                sb2.append("immutable, ");
            }
            if (sb2.length() == 0) {
                string = "";
            } else {
                sb2.delete(sb2.length() - 2, sb2.length());
                string = sb2.toString();
            }
            this.f18366m = string;
        }
        return string;
    }

    public d(c cVar) {
        this.f18354a = cVar.f18351a;
        this.f18355b = false;
        this.f18356c = -1;
        this.f18357d = -1;
        this.f18358e = false;
        this.f18359f = false;
        this.f18360g = false;
        this.f18361h = cVar.f18352b;
        this.f18362i = -1;
        this.f18363j = cVar.f18353c;
        this.f18364k = false;
        this.f18365l = false;
    }
}
