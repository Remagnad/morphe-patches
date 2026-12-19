package m5;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final char[] f17437a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final byte[] f17438b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f17439c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f17440d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f17441e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int[] f17442f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int[] f17443g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int[] f17444h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int[] f17445i;

    static {
        int i6;
        char[] charArray = "0123456789ABCDEF".toCharArray();
        f17437a = charArray;
        int length = charArray.length;
        f17438b = new byte[length];
        for (int i10 = 0; i10 < length; i10++) {
            f17438b[i10] = (byte) f17437a[i10];
        }
        int[] iArr = new int[256];
        for (int i11 = 0; i11 < 32; i11++) {
            iArr[i11] = -1;
        }
        iArr[34] = 1;
        iArr[92] = 1;
        f17439c = iArr;
        int length2 = iArr.length;
        int[] iArr2 = new int[length2];
        System.arraycopy(iArr, 0, iArr2, 0, length2);
        for (int i12 = 128; i12 < 256; i12++) {
            if ((i12 & 224) == 192) {
                i6 = 2;
            } else if ((i12 & 240) == 224) {
                i6 = 3;
            } else {
                i6 = (i12 & 248) == 240 ? 4 : -1;
            }
            iArr2[i12] = i6;
        }
        f17440d = iArr2;
        int[] iArr3 = new int[256];
        Arrays.fill(iArr3, -1);
        for (int i13 = 33; i13 < 256; i13++) {
            if (Character.isJavaIdentifierPart((char) i13)) {
                iArr3[i13] = 0;
            }
        }
        iArr3[64] = 0;
        iArr3[35] = 0;
        iArr3[42] = 0;
        iArr3[45] = 0;
        iArr3[43] = 0;
        f17441e = iArr3;
        int[] iArr4 = new int[256];
        System.arraycopy(iArr3, 0, iArr4, 0, 256);
        Arrays.fill(iArr4, 128, 128, 0);
        f17442f = iArr4;
        int[] iArr5 = new int[256];
        int[] iArr6 = f17440d;
        System.arraycopy(iArr6, 128, iArr5, 128, 128);
        Arrays.fill(iArr5, 0, 32, -1);
        iArr5[9] = 0;
        iArr5[10] = 10;
        iArr5[13] = 13;
        iArr5[42] = 42;
        f17443g = iArr5;
        int[] iArr7 = new int[256];
        System.arraycopy(iArr6, 128, iArr7, 128, 128);
        Arrays.fill(iArr7, 0, 32, -1);
        iArr7[32] = 1;
        iArr7[9] = 1;
        iArr7[10] = 10;
        iArr7[13] = 13;
        iArr7[47] = 47;
        iArr7[35] = 35;
        int[] iArr8 = new int[128];
        for (int i14 = 0; i14 < 32; i14++) {
            iArr8[i14] = -1;
        }
        iArr8[34] = 34;
        iArr8[92] = 92;
        iArr8[8] = 98;
        iArr8[9] = 116;
        iArr8[12] = 102;
        iArr8[10] = 110;
        iArr8[13] = 114;
        f17444h = iArr8;
        int[] iArr9 = new int[256];
        f17445i = iArr9;
        Arrays.fill(iArr9, -1);
        for (int i15 = 0; i15 < 10; i15++) {
            f17445i[i15 + 48] = i15;
        }
        for (int i16 = 0; i16 < 6; i16++) {
            int[] iArr10 = f17445i;
            int i17 = i16 + 10;
            iArr10[i16 + 97] = i17;
            iArr10[i16 + 65] = i17;
        }
    }

    public static int[] a(int i6) {
        int[] iArr = f17444h;
        if (i6 == 34) {
            return iArr;
        }
        int[][] iArr2 = a.f17435b.f17436a;
        int[] iArrCopyOf = iArr2[i6];
        if (iArrCopyOf == null) {
            iArrCopyOf = Arrays.copyOf(iArr, 128);
            if (iArrCopyOf[i6] == 0) {
                iArrCopyOf[i6] = -1;
            }
            iArr2[i6] = iArrCopyOf;
        }
        return iArrCopyOf;
    }
}
