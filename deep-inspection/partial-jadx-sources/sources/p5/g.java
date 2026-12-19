package p5;

import com.honeyspace.transition.data.AppTransitionParams;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final char[] f19715l = new char[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f19716a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public char[] f19717b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f19718c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f19719d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f19720e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f19721f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f19722g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public char[] f19723h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f19724i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f19725j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public char[] f19726k;

    public g(a aVar) {
        this.f19716a = aVar;
    }

    public final char[] a(int i6) {
        a aVar = this.f19716a;
        return aVar != null ? aVar.a(2, i6) : new char[Math.max(i6, 500)];
    }

    public final void b() {
        this.f19721f = false;
        this.f19720e.clear();
        this.f19722g = 0;
        this.f19724i = 0;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0030  */
    public final char[] c() {
        int i6;
        char[] cArrCopyOf = this.f19726k;
        if (cArrCopyOf == null) {
            String str = this.f19725j;
            if (str != null) {
                cArrCopyOf = str.toCharArray();
            } else {
                int i10 = this.f19718c;
                char[] cArr = f19715l;
                if (i10 >= 0) {
                    int i11 = this.f19719d;
                    if (i11 < 1) {
                        cArrCopyOf = cArr;
                    } else {
                        cArrCopyOf = i10 == 0 ? Arrays.copyOf(this.f19717b, i11) : Arrays.copyOfRange(this.f19717b, i10, i11 + i10);
                    }
                } else {
                    int iL = l();
                    if (iL < 1) {
                        cArrCopyOf = cArr;
                    } else {
                        cArrCopyOf = new char[iL];
                        ArrayList arrayList = this.f19720e;
                        if (arrayList != null) {
                            int size = arrayList.size();
                            i6 = 0;
                            for (int i12 = 0; i12 < size; i12++) {
                                char[] cArr2 = (char[]) this.f19720e.get(i12);
                                int length = cArr2.length;
                                System.arraycopy(cArr2, 0, cArrCopyOf, i6, length);
                                i6 += length;
                            }
                        } else {
                            i6 = 0;
                        }
                        System.arraycopy(this.f19723h, 0, cArrCopyOf, i6, this.f19724i);
                    }
                }
            }
            this.f19726k = cArrCopyOf;
        }
        return cArrCopyOf;
    }

    public final int d(boolean z2) {
        char[] cArr;
        int i6 = this.f19718c;
        if (i6 < 0 || (cArr = this.f19717b) == null) {
            return z2 ? -m5.g.a(this.f19723h, 1, this.f19724i - 1) : m5.g.a(this.f19723h, 0, this.f19724i);
        }
        return z2 ? -m5.g.a(cArr, i6 + 1, this.f19719d - 1) : m5.g.a(cArr, i6, this.f19719d);
    }

    public final String e() {
        if (this.f19725j == null) {
            char[] cArr = this.f19726k;
            if (cArr != null) {
                this.f19725j = new String(cArr);
            } else {
                int i6 = this.f19718c;
                if (i6 >= 0) {
                    int i10 = this.f19719d;
                    if (i10 < 1) {
                        this.f19725j = "";
                        return "";
                    }
                    this.f19725j = new String(this.f19717b, i6, i10);
                } else {
                    int i11 = this.f19722g;
                    int i12 = this.f19724i;
                    if (i11 == 0) {
                        this.f19725j = i12 != 0 ? new String(this.f19723h, 0, i12) : "";
                    } else {
                        StringBuilder sb2 = new StringBuilder(i11 + i12);
                        ArrayList arrayList = this.f19720e;
                        if (arrayList != null) {
                            int size = arrayList.size();
                            for (int i13 = 0; i13 < size; i13++) {
                                char[] cArr2 = (char[]) this.f19720e.get(i13);
                                sb2.append(cArr2, 0, cArr2.length);
                            }
                        }
                        sb2.append(this.f19723h, 0, this.f19724i);
                        this.f19725j = sb2.toString();
                    }
                }
            }
        }
        return this.f19725j;
    }

    public final char[] f() {
        this.f19718c = -1;
        this.f19724i = 0;
        this.f19719d = 0;
        this.f19717b = null;
        this.f19725j = null;
        this.f19726k = null;
        if (this.f19721f) {
            b();
        }
        char[] cArr = this.f19723h;
        if (cArr != null) {
            return cArr;
        }
        char[] cArrA = a(0);
        this.f19723h = cArrA;
        return cArrA;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0026 A[PHI: r1
      0x0026: PHI (r1v8 int) = (r1v6 int), (r1v7 int) binds: [B:6:0x0024, B:9:0x002a] A[DONT_GENERATE, DONT_INLINE]] */
    public final void g() {
        if (this.f19720e == null) {
            this.f19720e = new ArrayList();
        }
        char[] cArr = this.f19723h;
        this.f19721f = true;
        this.f19720e.add(cArr);
        this.f19722g += cArr.length;
        this.f19724i = 0;
        int length = cArr.length;
        int i6 = length + (length >> 1);
        int i10 = 500;
        if (i6 < 500) {
            i6 = i10;
        } else {
            i10 = AppTransitionParams.TransitionParams.FLAG_WIDGET;
            if (i6 > 65536) {
                i6 = i10;
            }
        }
        this.f19723h = new char[i6];
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0027 A[PHI: r1
      0x0027: PHI (r1v7 int) = (r1v5 int), (r1v6 int) binds: [B:6:0x0025, B:9:0x002b] A[DONT_GENERATE, DONT_INLINE]] */
    public final char[] h() {
        if (this.f19720e == null) {
            this.f19720e = new ArrayList();
        }
        this.f19721f = true;
        this.f19720e.add(this.f19723h);
        int length = this.f19723h.length;
        this.f19722g += length;
        this.f19724i = 0;
        int i6 = length + (length >> 1);
        int i10 = 500;
        if (i6 < 500) {
            i6 = i10;
        } else {
            i10 = AppTransitionParams.TransitionParams.FLAG_WIDGET;
            if (i6 > 65536) {
                i6 = i10;
            }
        }
        char[] cArr = new char[i6];
        this.f19723h = cArr;
        return cArr;
    }

    public final char[] i() {
        if (this.f19718c >= 0) {
            m(1);
        } else {
            char[] cArr = this.f19723h;
            if (cArr == null) {
                this.f19723h = a(0);
            } else if (this.f19724i >= cArr.length) {
                g();
            }
        }
        return this.f19723h;
    }

    public final char[] j() {
        if (this.f19718c >= 0) {
            return this.f19717b;
        }
        char[] cArr = this.f19726k;
        if (cArr != null) {
            return cArr;
        }
        String str = this.f19725j;
        if (str != null) {
            char[] charArray = str.toCharArray();
            this.f19726k = charArray;
            return charArray;
        }
        if (this.f19721f) {
            return c();
        }
        char[] cArr2 = this.f19723h;
        return cArr2 == null ? f19715l : cArr2;
    }

    public final void k(char[] cArr, int i6, int i10) {
        this.f19725j = null;
        this.f19726k = null;
        this.f19717b = cArr;
        this.f19718c = i6;
        this.f19719d = i10;
        if (this.f19721f) {
            b();
        }
    }

    public final int l() {
        if (this.f19718c >= 0) {
            return this.f19719d;
        }
        char[] cArr = this.f19726k;
        if (cArr != null) {
            return cArr.length;
        }
        String str = this.f19725j;
        return str != null ? str.length() : this.f19722g + this.f19724i;
    }

    public final void m(int i6) {
        int i10 = this.f19719d;
        this.f19719d = 0;
        char[] cArr = this.f19717b;
        this.f19717b = null;
        int i11 = this.f19718c;
        this.f19718c = -1;
        int i12 = i6 + i10;
        char[] cArr2 = this.f19723h;
        if (cArr2 == null || i12 > cArr2.length) {
            this.f19723h = a(i12);
        }
        if (i10 > 0) {
            System.arraycopy(cArr, i11, this.f19723h, 0, i10);
        }
        this.f19722g = 0;
        this.f19724i = i10;
    }

    public final String toString() {
        return e();
    }
}
