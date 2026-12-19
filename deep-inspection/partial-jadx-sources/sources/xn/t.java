package xn;

import java.nio.charset.Charset;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends i {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final transient byte[][] f25813l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final transient int[] f25814m;

    public t(f fVar, int i6) {
        super(null);
        y.a(fVar.f25770h, 0L, i6);
        r rVar = fVar.f25769e;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        while (i11 < i6) {
            int i13 = rVar.f25803c;
            int i14 = rVar.f25802b;
            if (i13 == i14) {
                throw new AssertionError("s.limit == s.pos");
            }
            i11 += i13 - i14;
            i12++;
            rVar = rVar.f25806f;
        }
        this.f25813l = new byte[i12][];
        this.f25814m = new int[i12 * 2];
        r rVar2 = fVar.f25769e;
        int i15 = 0;
        while (i10 < i6) {
            byte[][] bArr = this.f25813l;
            bArr[i15] = rVar2.f25801a;
            int i16 = rVar2.f25803c;
            int i17 = rVar2.f25802b;
            int i18 = (i16 - i17) + i10;
            i10 = i18 > i6 ? i6 : i18;
            int[] iArr = this.f25814m;
            iArr[i15] = i10;
            iArr[bArr.length + i15] = i17;
            rVar2.f25804d = true;
            i15++;
            rVar2 = rVar2.f25806f;
        }
    }

    @Override // xn.i
    public final String a() {
        return q().a();
    }

    @Override // xn.i
    public final byte e(int i6) {
        byte[][] bArr = this.f25813l;
        int length = bArr.length - 1;
        int[] iArr = this.f25814m;
        y.a(iArr[length], i6, 1L);
        int iO = o(i6);
        return bArr[iO][(i6 - (iO == 0 ? 0 : iArr[iO - 1])) + iArr[bArr.length + iO]];
    }

    @Override // xn.i
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof i) {
            i iVar = (i) obj;
            if (iVar.j() == j() && i(iVar, j())) {
                return true;
            }
        }
        return false;
    }

    @Override // xn.i
    public final String f() {
        return q().f();
    }

    @Override // xn.i
    public final boolean h(int i6, int i10, int i11, byte[] bArr) {
        if (i6 < 0 || i6 > j() - i11 || i10 < 0 || i10 > bArr.length - i11) {
            return false;
        }
        int iO = o(i6);
        while (true) {
            boolean z2 = true;
            if (i11 <= 0) {
                return true;
            }
            int[] iArr = this.f25814m;
            int i12 = iO == 0 ? 0 : iArr[iO - 1];
            int iMin = Math.min(i11, ((iArr[iO] - i12) + i12) - i6);
            byte[][] bArr2 = this.f25813l;
            int i13 = (i6 - i12) + iArr[bArr2.length + iO];
            byte[] bArr3 = bArr2[iO];
            Charset charset = y.f25819a;
            for (int i14 = 0; i14 < iMin; i14++) {
                if (bArr3[i14 + i13] != bArr[i14 + i10]) {
                    z2 = false;
                    break;
                }
            }
            if (!z2) {
                return false;
            }
            i6 += iMin;
            i10 += iMin;
            i11 -= iMin;
            iO++;
        }
    }

    @Override // xn.i
    public final int hashCode() {
        int i6 = this.f25774h;
        if (i6 != 0) {
            return i6;
        }
        byte[][] bArr = this.f25813l;
        int length = bArr.length;
        int i10 = 0;
        int i11 = 1;
        int i12 = 0;
        while (i10 < length) {
            byte[] bArr2 = bArr[i10];
            int[] iArr = this.f25814m;
            int i13 = iArr[length + i10];
            int i14 = iArr[i10];
            int i15 = (i14 - i12) + i13;
            while (i13 < i15) {
                i11 = (i11 * 31) + bArr2[i13];
                i13++;
            }
            i10++;
            i12 = i14;
        }
        this.f25774h = i11;
        return i11;
    }

    @Override // xn.i
    public final boolean i(i iVar, int i6) {
        if (j() - i6 < 0) {
            return false;
        }
        int iO = o(0);
        int i10 = 0;
        int i11 = 0;
        while (i6 > 0) {
            int[] iArr = this.f25814m;
            int i12 = iO == 0 ? 0 : iArr[iO - 1];
            int iMin = Math.min(i6, ((iArr[iO] - i12) + i12) - i10);
            byte[][] bArr = this.f25813l;
            if (!iVar.h(i11, (i10 - i12) + iArr[bArr.length + iO], iMin, bArr[iO])) {
                return false;
            }
            i10 += iMin;
            i11 += iMin;
            i6 -= iMin;
            iO++;
        }
        return true;
    }

    @Override // xn.i
    public final int j() {
        return this.f25814m[this.f25813l.length - 1];
    }

    @Override // xn.i
    public final i k() {
        return q().k();
    }

    @Override // xn.i
    public final i l() {
        return q().l();
    }

    @Override // xn.i
    public final String m() {
        return q().m();
    }

    @Override // xn.i
    public final void n(f fVar) {
        byte[][] bArr = this.f25813l;
        int length = bArr.length;
        int i6 = 0;
        int i10 = 0;
        while (i6 < length) {
            int[] iArr = this.f25814m;
            int i11 = iArr[length + i6];
            int i12 = iArr[i6];
            r rVar = new r(bArr[i6], i11, (i11 + i12) - i10);
            r rVar2 = fVar.f25769e;
            if (rVar2 == null) {
                rVar.f25807g = rVar;
                rVar.f25806f = rVar;
                fVar.f25769e = rVar;
            } else {
                rVar2.f25807g.b(rVar);
            }
            i6++;
            i10 = i12;
        }
        fVar.f25770h += (long) i10;
    }

    public final int o(int i6) {
        int iBinarySearch = Arrays.binarySearch(this.f25814m, 0, this.f25813l.length, i6 + 1);
        return iBinarySearch >= 0 ? iBinarySearch : ~iBinarySearch;
    }

    public final byte[] p() {
        byte[][] bArr = this.f25813l;
        int length = bArr.length - 1;
        int[] iArr = this.f25814m;
        byte[] bArr2 = new byte[iArr[length]];
        int length2 = bArr.length;
        int i6 = 0;
        int i10 = 0;
        while (i6 < length2) {
            int i11 = iArr[length2 + i6];
            int i12 = iArr[i6];
            System.arraycopy(bArr[i6], i11, bArr2, i10, i12 - i10);
            i6++;
            i10 = i12;
        }
        return bArr2;
    }

    public final i q() {
        return new i(p());
    }

    @Override // xn.i
    public final String toString() {
        return q().toString();
    }
}
