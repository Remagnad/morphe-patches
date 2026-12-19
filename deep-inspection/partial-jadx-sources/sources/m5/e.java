package m5;

import com.honeyspace.transition.data.AppTransitionParams;
import java.util.Arrays;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final e f17454a;

    static {
        b.f17437a.clone();
        b.f17438b.clone();
        f17454a = new e();
    }

    /* JADX WARN: Code duplicated, block: B:56:0x0129  */
    /* JADX WARN: Code duplicated, block: B:87:0x0133 A[SYNTHETIC] */
    public static byte[] a(String str) {
        int i6;
        int i10;
        int i11;
        int length = str.length();
        int length2 = 200;
        byte[] bArr = new byte[200];
        p5.c cVar = null;
        int i12 = 0;
        int i13 = 0;
        loop0: while (i12 < length) {
            int i14 = i12 + 1;
            char cCharAt = str.charAt(i12);
            while (cCharAt <= 127) {
                if (i13 >= length2) {
                    if (cVar == null) {
                        cVar = new p5.c(bArr, i13);
                    }
                    cVar.N();
                    byte[] bArr2 = cVar.f19700i;
                    i13 = 0;
                    bArr = bArr2;
                    length2 = bArr2.length;
                }
                int i15 = i13 + 1;
                bArr[i13] = (byte) cCharAt;
                if (i14 >= length) {
                    i13 = i15;
                    break loop0;
                }
                char cCharAt2 = str.charAt(i14);
                i14++;
                cCharAt = cCharAt2;
                i13 = i15;
            }
            if (cVar == null) {
                cVar = new p5.c(bArr, i13);
            }
            if (i13 >= length2) {
                cVar.N();
                bArr = cVar.f19700i;
                length2 = bArr.length;
                i13 = 0;
            }
            if (cCharAt < 2048) {
                i6 = i13 + 1;
                bArr[i13] = (byte) ((cCharAt >> 6) | 192);
            } else {
                if (cCharAt < 55296 || cCharAt > 57343) {
                    int i16 = i13 + 1;
                    bArr[i13] = (byte) ((cCharAt >> '\f') | 224);
                    if (i16 >= length2) {
                        cVar.N();
                        bArr = cVar.f19700i;
                        length2 = bArr.length;
                        i16 = 0;
                    }
                    bArr[i16] = (byte) (((cCharAt >> 6) & 63) | 128);
                    i6 = i16 + 1;
                } else {
                    if (cCharAt > 56319) {
                        throw new IllegalArgumentException(k.Y(cCharAt));
                    }
                    if (i14 >= length) {
                        throw new IllegalArgumentException(k.Y(cCharAt));
                    }
                    int i17 = i14 + 1;
                    char cCharAt3 = str.charAt(i14);
                    if (cCharAt3 < 56320 || cCharAt3 > 57343) {
                        throw new IllegalArgumentException("Broken surrogate pair: first char 0x" + Integer.toHexString(cCharAt) + ", second 0x" + Integer.toHexString(cCharAt3) + "; illegal combination");
                    }
                    int i18 = ((cCharAt - 55296) << 10) + AppTransitionParams.TransitionParams.FLAG_WIDGET + (cCharAt3 - 56320);
                    if (i18 > 1114111) {
                        throw new IllegalArgumentException(k.Y(i18));
                    }
                    int i19 = i13 + 1;
                    bArr[i13] = (byte) ((i18 >> 18) | 240);
                    if (i19 >= length2) {
                        cVar.N();
                        bArr = cVar.f19700i;
                        length2 = bArr.length;
                        i19 = 0;
                    }
                    int i20 = i19 + 1;
                    bArr[i19] = (byte) (((i18 >> 12) & 63) | 128);
                    if (i20 >= length2) {
                        cVar.N();
                        bArr = cVar.f19700i;
                        length2 = bArr.length;
                        i20 = 0;
                    }
                    i10 = i20 + 1;
                    bArr[i20] = (byte) (((i18 >> 6) & 63) | 128);
                    i11 = i18;
                    i12 = i17;
                }
                if (i10 >= length2) {
                    cVar.N();
                    byte[] bArr3 = cVar.f19700i;
                    i10 = 0;
                    bArr = bArr3;
                    length2 = bArr3.length;
                }
                bArr[i10] = (byte) ((i11 & 63) | 128);
                i13 = i10 + 1;
            }
            i11 = cCharAt;
            i12 = i14;
            i10 = i6;
            if (i10 >= length2) {
                cVar.N();
                byte[] bArr4 = cVar.f19700i;
                i10 = 0;
                bArr = bArr4;
                length2 = bArr4.length;
            }
            bArr[i10] = (byte) ((i11 & 63) | 128);
            i13 = i10 + 1;
        }
        if (cVar == null) {
            return Arrays.copyOfRange(bArr, 0, i13);
        }
        cVar.f19701j = i13;
        int i21 = cVar.f19699h + i13;
        if (i21 == 0) {
            return p5.c.f19697k;
        }
        byte[] bArr5 = new byte[i21];
        LinkedList<byte[]> linkedList = cVar.f19698e;
        int i22 = 0;
        for (byte[] bArr6 : linkedList) {
            int length3 = bArr6.length;
            System.arraycopy(bArr6, 0, bArr5, i22, length3);
            i22 += length3;
        }
        System.arraycopy(cVar.f19700i, 0, bArr5, i22, cVar.f19701j);
        int i23 = i22 + cVar.f19701j;
        if (i23 != i21) {
            throw new RuntimeException(android.support.v4.media.e.n("Internal error: total len assumed to be ", i21, ", copied ", i23, " bytes"));
        }
        if (!linkedList.isEmpty()) {
            cVar.f19699h = 0;
            cVar.f19701j = 0;
            if (!linkedList.isEmpty()) {
                linkedList.clear();
            }
        }
        return bArr5;
    }
}
