package androidx.collection;

import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Cloneable {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Object f1410k = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1411e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long[] f1412h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object[] f1413i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f1414j;

    public d() {
        this(10);
    }

    public final void a() {
        int i6 = this.f1414j;
        Object[] objArr = this.f1413i;
        for (int i10 = 0; i10 < i6; i10++) {
            objArr[i10] = null;
        }
        this.f1414j = 0;
        this.f1411e = false;
    }

    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final d clone() {
        try {
            d dVar = (d) super.clone();
            dVar.f1412h = (long[]) this.f1412h.clone();
            dVar.f1413i = (Object[]) this.f1413i.clone();
            return dVar;
        } catch (CloneNotSupportedException e3) {
            throw new AssertionError(e3);
        }
    }

    public final void c() {
        int i6 = this.f1414j;
        long[] jArr = this.f1412h;
        Object[] objArr = this.f1413i;
        int i10 = 0;
        for (int i11 = 0; i11 < i6; i11++) {
            Object obj = objArr[i11];
            if (obj != f1410k) {
                if (i11 != i10) {
                    jArr[i10] = jArr[i11];
                    objArr[i10] = obj;
                    objArr[i11] = null;
                }
                i10++;
            }
        }
        this.f1411e = false;
        this.f1414j = i10;
    }

    public final Object d(Long l10, long j10) {
        Object obj;
        int iG = k9.c.g(this.f1412h, this.f1414j, j10);
        return (iG < 0 || (obj = this.f1413i[iG]) == f1410k) ? l10 : obj;
    }

    public final void e(Object obj, long j10) {
        int iG = k9.c.g(this.f1412h, this.f1414j, j10);
        if (iG >= 0) {
            this.f1413i[iG] = obj;
            return;
        }
        int i6 = ~iG;
        int i10 = this.f1414j;
        if (i6 < i10) {
            Object[] objArr = this.f1413i;
            if (objArr[i6] == f1410k) {
                this.f1412h[i6] = j10;
                objArr[i6] = obj;
                return;
            }
        }
        if (this.f1411e && i10 >= this.f1412h.length) {
            c();
            i6 = ~k9.c.g(this.f1412h, this.f1414j, j10);
        }
        int i11 = this.f1414j;
        if (i11 >= this.f1412h.length) {
            int i12 = (i11 + 1) * 8;
            for (int i13 = 4; i13 < 32; i13++) {
                int i14 = (1 << i13) - 12;
                if (i12 <= i14) {
                    i12 = i14;
                    break;
                }
            }
            int i15 = i12 / 8;
            long[] jArr = new long[i15];
            Object[] objArr2 = new Object[i15];
            long[] jArr2 = this.f1412h;
            System.arraycopy(jArr2, 0, jArr, 0, jArr2.length);
            Object[] objArr3 = this.f1413i;
            System.arraycopy(objArr3, 0, objArr2, 0, objArr3.length);
            this.f1412h = jArr;
            this.f1413i = objArr2;
        }
        int i16 = this.f1414j - i6;
        if (i16 != 0) {
            long[] jArr3 = this.f1412h;
            int i17 = i6 + 1;
            System.arraycopy(jArr3, i6, jArr3, i17, i16);
            Object[] objArr4 = this.f1413i;
            System.arraycopy(objArr4, i6, objArr4, i17, this.f1414j - i6);
        }
        this.f1412h[i6] = j10;
        this.f1413i[i6] = obj;
        this.f1414j++;
    }

    public final int f() {
        if (this.f1411e) {
            c();
        }
        return this.f1414j;
    }

    public final Object g(int i6) {
        if (this.f1411e) {
            c();
        }
        return this.f1413i[i6];
    }

    public final String toString() {
        if (f() <= 0) {
            return CursorExtendFunctionsKt.UNKNOWN_JSON_STRING;
        }
        StringBuilder sb2 = new StringBuilder(this.f1414j * 28);
        sb2.append('{');
        for (int i6 = 0; i6 < this.f1414j; i6++) {
            if (i6 > 0) {
                sb2.append(", ");
            }
            if (this.f1411e) {
                c();
            }
            sb2.append(this.f1412h[i6]);
            sb2.append('=');
            Object objG = g(i6);
            if (objG != this) {
                sb2.append(objG);
            } else {
                sb2.append("(this Map)");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }

    public d(int i6) {
        this.f1411e = false;
        if (i6 == 0) {
            this.f1412h = k9.c.f16207h;
            this.f1413i = k9.c.f16208i;
            return;
        }
        int i10 = i6 * 8;
        for (int i11 = 4; i11 < 32; i11++) {
            int i12 = (1 << i11) - 12;
            if (i10 <= i12) {
                i10 = i12;
                break;
            }
        }
        int i13 = i10 / 8;
        this.f1412h = new long[i13];
        this.f1413i = new Object[i13];
    }
}
