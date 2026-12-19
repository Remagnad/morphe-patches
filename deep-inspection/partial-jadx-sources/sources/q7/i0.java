package q7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends p {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final i0 f20735m = new i0(new Object[0], 0, null);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient Object f20736j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final transient Object[] f20737k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final transient int f20738l;

    public i0(Object[] objArr, int i6, Object obj) {
        this.f20736j = obj;
        this.f20737k = objArr;
        this.f20738l = i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v3, types: [int[]] */
    public static i0 b(int i6, Object[] objArr) {
        int i10;
        int i11;
        int i12;
        if (i6 == 0) {
            return f20735m;
        }
        byte[] bArr = 0;
        if (i6 == 1) {
            k9.c.h(objArr[0], objArr[1]);
            return new i0(objArr, 1, null);
        }
        xn.s.i(i6, objArr.length >> 1);
        int iW = q.w(i6);
        if (i6 == 1) {
            k9.c.h(objArr[0], objArr[1]);
        } else {
            int i13 = iW - 1;
            if (iW <= 128) {
                bArr = new byte[iW];
                Arrays.fill(bArr, (byte) -1);
                for (int i14 = 0; i14 < i6; i14++) {
                    int i15 = (i14 * 2) + 0;
                    Object obj = objArr[i15];
                    Object obj2 = objArr[i15 ^ 1];
                    k9.c.h(obj, obj2);
                    int iR0 = k9.c.R0(obj.hashCode());
                    while (true) {
                        i12 = iR0 & i13;
                        int i16 = bArr[i12] & 255;
                        if (i16 == 255) {
                            break;
                        }
                        if (objArr[i16].equals(obj)) {
                            throw c(obj, obj2, objArr, i16);
                        }
                        iR0 = i12 + 1;
                    }
                    bArr[i12] = (byte) i15;
                }
            } else if (iW <= 32768) {
                bArr = new short[iW];
                Arrays.fill(bArr, (short) -1);
                for (int i17 = 0; i17 < i6; i17++) {
                    int i18 = (i17 * 2) + 0;
                    Object obj3 = objArr[i18];
                    Object obj4 = objArr[i18 ^ 1];
                    k9.c.h(obj3, obj4);
                    int iR1 = k9.c.R0(obj3.hashCode());
                    while (true) {
                        i11 = iR1 & i13;
                        int i19 = bArr[i11] & 65535;
                        if (i19 == 65535) {
                            break;
                        }
                        if (objArr[i19].equals(obj3)) {
                            throw c(obj3, obj4, objArr, i19);
                        }
                        iR1 = i11 + 1;
                    }
                    bArr[i11] = (short) i18;
                }
            } else {
                bArr = new int[iW];
                Arrays.fill((int[]) bArr, -1);
                for (int i20 = 0; i20 < i6; i20++) {
                    int i21 = (i20 * 2) + 0;
                    Object obj5 = objArr[i21];
                    Object obj6 = objArr[i21 ^ 1];
                    k9.c.h(obj5, obj6);
                    int iR2 = k9.c.R0(obj5.hashCode());
                    while (true) {
                        i10 = iR2 & i13;
                        char c3 = bArr[i10];
                        if (c3 == -1) {
                            break;
                        }
                        if (objArr[c3].equals(obj5)) {
                            throw c(obj5, obj6, objArr, c3);
                        }
                        iR2 = i10 + 1;
                    }
                    bArr[i10] = i21;
                }
            }
        }
        return new i0(objArr, i6, bArr);
    }

    public static IllegalArgumentException c(Object obj, Object obj2, Object[] objArr, int i6) {
        return new IllegalArgumentException("Multiple entries with same key: " + obj + "=" + obj2 + " and " + objArr[i6] + "=" + objArr[i6 ^ 1]);
    }

    @Override // q7.p, java.util.Map
    public final Object get(Object obj) {
        if (obj == null) {
            return null;
        }
        Object[] objArr = this.f20737k;
        if (this.f20738l == 1) {
            if (objArr[0].equals(obj)) {
                return objArr[1];
            }
            return null;
        }
        Object obj2 = this.f20736j;
        if (obj2 == null) {
            return null;
        }
        if (obj2 instanceof byte[]) {
            byte[] bArr = (byte[]) obj2;
            int length = bArr.length - 1;
            int iR0 = k9.c.R0(obj.hashCode());
            while (true) {
                int i6 = iR0 & length;
                int i10 = bArr[i6] & 255;
                if (i10 == 255) {
                    return null;
                }
                if (objArr[i10].equals(obj)) {
                    return objArr[i10 ^ 1];
                }
                iR0 = i6 + 1;
            }
        } else if (obj2 instanceof short[]) {
            short[] sArr = (short[]) obj2;
            int length2 = sArr.length - 1;
            int iR1 = k9.c.R0(obj.hashCode());
            while (true) {
                int i11 = iR1 & length2;
                int i12 = sArr[i11] & 65535;
                if (i12 == 65535) {
                    return null;
                }
                if (objArr[i12].equals(obj)) {
                    return objArr[i12 ^ 1];
                }
                iR1 = i11 + 1;
            }
        } else {
            int[] iArr = (int[]) obj2;
            int length3 = iArr.length - 1;
            int iR2 = k9.c.R0(obj.hashCode());
            while (true) {
                int i13 = iR2 & length3;
                int i14 = iArr[i13];
                if (i14 == -1) {
                    return null;
                }
                if (objArr[i14].equals(obj)) {
                    return objArr[i14 ^ 1];
                }
                iR2 = i13 + 1;
            }
        }
    }

    @Override // java.util.Map
    public final int size() {
        return this.f20738l;
    }
}
