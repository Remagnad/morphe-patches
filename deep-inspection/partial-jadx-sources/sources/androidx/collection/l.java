package androidx.collection;

import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Cloneable {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Object f1435j = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int[] f1436e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object[] f1437h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1438i;

    public l() {
        int i6;
        int i10 = 4;
        while (true) {
            i6 = 40;
            if (i10 >= 32) {
                break;
            }
            int i11 = (1 << i10) - 12;
            if (40 <= i11) {
                i6 = i11;
                break;
            }
            i10++;
        }
        int i12 = i6 / 4;
        this.f1436e = new int[i12];
        this.f1437h = new Object[i12];
    }

    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final l clone() {
        try {
            l lVar = (l) super.clone();
            lVar.f1436e = (int[]) this.f1436e.clone();
            lVar.f1437h = (Object[]) this.f1437h.clone();
            return lVar;
        } catch (CloneNotSupportedException e3) {
            throw new AssertionError(e3);
        }
    }

    public final Object b(int i6, Integer num) {
        Object obj;
        int iF = k9.c.f(this.f1438i, i6, this.f1436e);
        return (iF < 0 || (obj = this.f1437h[iF]) == f1435j) ? num : obj;
    }

    public final void c(int i6, Object obj) {
        int iF = k9.c.f(this.f1438i, i6, this.f1436e);
        if (iF >= 0) {
            this.f1437h[iF] = obj;
            return;
        }
        int i10 = ~iF;
        int i11 = this.f1438i;
        if (i10 < i11) {
            Object[] objArr = this.f1437h;
            if (objArr[i10] == f1435j) {
                this.f1436e[i10] = i6;
                objArr[i10] = obj;
                return;
            }
        }
        if (i11 >= this.f1436e.length) {
            int i12 = (i11 + 1) * 4;
            for (int i13 = 4; i13 < 32; i13++) {
                int i14 = (1 << i13) - 12;
                if (i12 <= i14) {
                    i12 = i14;
                    break;
                }
            }
            int i15 = i12 / 4;
            int[] iArr = new int[i15];
            Object[] objArr2 = new Object[i15];
            int[] iArr2 = this.f1436e;
            System.arraycopy(iArr2, 0, iArr, 0, iArr2.length);
            Object[] objArr3 = this.f1437h;
            System.arraycopy(objArr3, 0, objArr2, 0, objArr3.length);
            this.f1436e = iArr;
            this.f1437h = objArr2;
        }
        int i16 = this.f1438i - i10;
        if (i16 != 0) {
            int[] iArr3 = this.f1436e;
            int i17 = i10 + 1;
            System.arraycopy(iArr3, i10, iArr3, i17, i16);
            Object[] objArr4 = this.f1437h;
            System.arraycopy(objArr4, i10, objArr4, i17, this.f1438i - i10);
        }
        this.f1436e[i10] = i6;
        this.f1437h[i10] = obj;
        this.f1438i++;
    }

    public final int d() {
        return this.f1438i;
    }

    public final String toString() {
        int i6 = this.f1438i;
        if (i6 <= 0) {
            return CursorExtendFunctionsKt.UNKNOWN_JSON_STRING;
        }
        StringBuilder sb2 = new StringBuilder(i6 * 28);
        sb2.append('{');
        for (int i10 = 0; i10 < this.f1438i; i10++) {
            if (i10 > 0) {
                sb2.append(", ");
            }
            sb2.append(this.f1436e[i10]);
            sb2.append('=');
            Object obj = this.f1437h[i10];
            if (obj != this) {
                sb2.append(obj);
            } else {
                sb2.append("(this Map)");
            }
        }
        sb2.append('}');
        return sb2.toString();
    }
}
