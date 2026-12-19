package m5;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f17462a = String.valueOf(Integer.MIN_VALUE);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f17463b = String.valueOf(Long.MIN_VALUE);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int[] f17464c = new int[1000];

    static {
        int i6 = 0;
        for (int i10 = 0; i10 < 10; i10++) {
            for (int i11 = 0; i11 < 10; i11++) {
                int i12 = 0;
                while (i12 < 10) {
                    f17464c[i6] = ((i10 + 48) << 16) | ((i11 + 48) << 8) | (i12 + 48);
                    i12++;
                    i6++;
                }
            }
        }
    }

    public static int a(byte[] bArr, int i6, int i10) {
        int i11 = f17464c[i6];
        int i12 = i10 + 1;
        bArr[i10] = (byte) (i11 >> 16);
        int i13 = i12 + 1;
        bArr[i12] = (byte) (i11 >> 8);
        int i14 = i13 + 1;
        bArr[i13] = (byte) i11;
        return i14;
    }

    public static int b(char[] cArr, int i6, int i10) {
        int i11 = f17464c[i6];
        int i12 = i10 + 1;
        cArr[i10] = (char) (i11 >> 16);
        int i13 = i12 + 1;
        cArr[i12] = (char) ((i11 >> 8) & 127);
        int i14 = i13 + 1;
        cArr[i13] = (char) (i11 & 127);
        return i14;
    }

    public static int c(byte[] bArr, int i6, int i10) {
        int i11 = f17464c[i6];
        if (i6 > 9) {
            if (i6 > 99) {
                bArr[i10] = (byte) (i11 >> 16);
                i10++;
            }
            bArr[i10] = (byte) (i11 >> 8);
            i10++;
        }
        int i12 = i10 + 1;
        bArr[i10] = (byte) i11;
        return i12;
    }

    public static int d(char[] cArr, int i6, int i10) {
        int i11 = f17464c[i6];
        if (i6 > 9) {
            if (i6 > 99) {
                cArr[i10] = (char) (i11 >> 16);
                i10++;
            }
            cArr[i10] = (char) ((i11 >> 8) & 127);
            i10++;
        }
        int i12 = i10 + 1;
        cArr[i10] = (char) (i11 & 127);
        return i12;
    }

    public static int e(byte[] bArr, int i6, int i10) {
        int i11 = i6 / 1000;
        int i12 = i6 - (i11 * 1000);
        int i13 = i11 / 1000;
        int i14 = i11 - (i13 * 1000);
        int[] iArr = f17464c;
        int i15 = iArr[i13];
        int i16 = i10 + 1;
        bArr[i10] = (byte) (i15 >> 16);
        int i17 = i16 + 1;
        bArr[i16] = (byte) (i15 >> 8);
        int i18 = i17 + 1;
        bArr[i17] = (byte) i15;
        int i19 = iArr[i14];
        int i20 = i18 + 1;
        bArr[i18] = (byte) (i19 >> 16);
        int i21 = i20 + 1;
        bArr[i20] = (byte) (i19 >> 8);
        int i22 = i21 + 1;
        bArr[i21] = (byte) i19;
        int i23 = iArr[i12];
        int i24 = i22 + 1;
        bArr[i22] = (byte) (i23 >> 16);
        int i25 = i24 + 1;
        bArr[i24] = (byte) (i23 >> 8);
        int i26 = i25 + 1;
        bArr[i25] = (byte) i23;
        return i26;
    }

    public static int f(char[] cArr, int i6, int i10) {
        int i11 = i6 / 1000;
        int i12 = i6 - (i11 * 1000);
        int i13 = i11 / 1000;
        int[] iArr = f17464c;
        int i14 = iArr[i13];
        int i15 = i10 + 1;
        cArr[i10] = (char) (i14 >> 16);
        int i16 = i15 + 1;
        cArr[i15] = (char) ((i14 >> 8) & 127);
        int i17 = i16 + 1;
        cArr[i16] = (char) (i14 & 127);
        int i18 = iArr[i11 - (i13 * 1000)];
        int i19 = i17 + 1;
        cArr[i17] = (char) (i18 >> 16);
        int i20 = i19 + 1;
        cArr[i19] = (char) ((i18 >> 8) & 127);
        int i21 = i20 + 1;
        cArr[i20] = (char) (i18 & 127);
        int i22 = iArr[i12];
        int i23 = i21 + 1;
        cArr[i21] = (char) (i22 >> 16);
        int i24 = i23 + 1;
        cArr[i23] = (char) ((i22 >> 8) & 127);
        int i25 = i24 + 1;
        cArr[i24] = (char) (i22 & 127);
        return i25;
    }

    public static int g(byte[] bArr, int i6, int i10) {
        int i11;
        if (i6 < 0) {
            if (i6 == Integer.MIN_VALUE) {
                String str = f17462a;
                int length = str.length();
                int i12 = 0;
                while (i12 < length) {
                    bArr[i10] = (byte) str.charAt(i12);
                    i12++;
                    i10++;
                }
                return i10;
            }
            bArr[i10] = 45;
            i6 = -i6;
            i10++;
        }
        if (i6 < 1000000) {
            if (i6 >= 1000) {
                int i13 = i6 / 1000;
                return a(bArr, i6 - (i13 * 1000), c(bArr, i13, i10));
            }
            if (i6 >= 10) {
                return c(bArr, i6, i10);
            }
            int i14 = i10 + 1;
            bArr[i10] = (byte) (i6 + 48);
            return i14;
        }
        if (i6 < 1000000000) {
            int i15 = i6 / 1000;
            int i16 = i15 / 1000;
            return a(bArr, i6 - (i15 * 1000), a(bArr, i15 - (i16 * 1000), c(bArr, i16, i10)));
        }
        int i17 = i6 - 1000000000;
        if (i17 >= 1000000000) {
            i17 -= 1000000000;
            i11 = i10 + 1;
            bArr[i10] = 50;
        } else {
            i11 = i10 + 1;
            bArr[i10] = 49;
        }
        return e(bArr, i17, i11);
    }

    public static int h(char[] cArr, int i6, int i10) {
        int i11;
        if (i6 < 0) {
            if (i6 == Integer.MIN_VALUE) {
                String str = f17462a;
                int length = str.length();
                str.getChars(0, length, cArr, i10);
                return length + i10;
            }
            cArr[i10] = '-';
            i6 = -i6;
            i10++;
        }
        if (i6 < 1000000) {
            if (i6 >= 1000) {
                int i12 = i6 / 1000;
                return b(cArr, i6 - (i12 * 1000), d(cArr, i12, i10));
            }
            if (i6 >= 10) {
                return d(cArr, i6, i10);
            }
            cArr[i10] = (char) (i6 + 48);
            return i10 + 1;
        }
        if (i6 < 1000000000) {
            int i13 = i6 / 1000;
            int i14 = i13 / 1000;
            return b(cArr, i6 - (i13 * 1000), b(cArr, i13 - (i14 * 1000), d(cArr, i14, i10)));
        }
        int i15 = i6 - 1000000000;
        if (i15 >= 1000000000) {
            i15 -= 1000000000;
            i11 = i10 + 1;
            cArr[i10] = '2';
        } else {
            i11 = i10 + 1;
            cArr[i10] = '1';
        }
        return f(cArr, i15, i11);
    }

    public static int i(int i6, long j10, byte[] bArr) {
        int iE;
        int i10;
        if (j10 < 0) {
            if (j10 > -2147483648L) {
                return g(bArr, (int) j10, i6);
            }
            if (j10 == Long.MIN_VALUE) {
                String str = f17463b;
                int length = str.length();
                int i11 = 0;
                while (i11 < length) {
                    bArr[i6] = (byte) str.charAt(i11);
                    i11++;
                    i6++;
                }
                return i6;
            }
            bArr[i6] = 45;
            j10 = -j10;
            i6++;
        } else if (j10 <= 2147483647L) {
            return g(bArr, (int) j10, i6);
        }
        long j11 = j10 / 1000000000;
        long j12 = j10 - (j11 * 1000000000);
        if (j11 < 1000000000) {
            int i12 = (int) j11;
            int[] iArr = f17464c;
            if (i12 >= 1000000) {
                int i13 = i12 / 1000;
                int i14 = i12 - (i13 * 1000);
                int i15 = i13 / 1000;
                int iC = c(bArr, i15, i6);
                int i16 = iArr[i13 - (i15 * 1000)];
                int i17 = iC + 1;
                bArr[iC] = (byte) (i16 >> 16);
                int i18 = i17 + 1;
                bArr[i17] = (byte) (i16 >> 8);
                int i19 = i18 + 1;
                bArr[i18] = (byte) i16;
                int i20 = iArr[i14];
                int i21 = i19 + 1;
                bArr[i19] = (byte) (i20 >> 16);
                int i22 = i21 + 1;
                bArr[i21] = (byte) (i20 >> 8);
                i10 = i22 + 1;
                bArr[i22] = (byte) i20;
            } else if (i12 < 1000) {
                iE = c(bArr, i12, i6);
            } else {
                int i23 = i12 / 1000;
                int i24 = i12 - (i23 * 1000);
                int i25 = iArr[i23];
                if (i23 > 9) {
                    if (i23 > 99) {
                        bArr[i6] = (byte) (i25 >> 16);
                        i6++;
                    }
                    bArr[i6] = (byte) (i25 >> 8);
                    i6++;
                }
                int i26 = i6 + 1;
                bArr[i6] = (byte) i25;
                int i27 = iArr[i24];
                int i28 = i26 + 1;
                bArr[i26] = (byte) (i27 >> 16);
                int i29 = i28 + 1;
                bArr[i28] = (byte) (i27 >> 8);
                i10 = i29 + 1;
                bArr[i29] = (byte) i27;
            }
            iE = i10;
        } else {
            long j13 = j11 / 1000000000;
            int iC2 = c(bArr, (int) j13, i6);
            iE = e(bArr, (int) (j11 - (1000000000 * j13)), iC2);
        }
        return e(bArr, (int) j12, iE);
    }

    public static int j(long j10, char[] cArr, int i6) {
        int iF;
        int i10;
        if (j10 < 0) {
            if (j10 > -2147483648L) {
                return h(cArr, (int) j10, i6);
            }
            if (j10 == Long.MIN_VALUE) {
                String str = f17463b;
                int length = str.length();
                str.getChars(0, length, cArr, i6);
                return length + i6;
            }
            cArr[i6] = '-';
            j10 = -j10;
            i6++;
        } else if (j10 <= 2147483647L) {
            return h(cArr, (int) j10, i6);
        }
        long j11 = j10 / 1000000000;
        long j12 = j10 - (j11 * 1000000000);
        if (j11 < 1000000000) {
            int i11 = (int) j11;
            int[] iArr = f17464c;
            if (i11 >= 1000000) {
                int i12 = i11 / 1000;
                int i13 = i11 - (i12 * 1000);
                int i14 = i12 / 1000;
                int iD = d(cArr, i14, i6);
                int i15 = iArr[i12 - (i14 * 1000)];
                int i16 = iD + 1;
                cArr[iD] = (char) (i15 >> 16);
                int i17 = i16 + 1;
                cArr[i16] = (char) ((i15 >> 8) & 127);
                int i18 = i17 + 1;
                cArr[i17] = (char) (i15 & 127);
                int i19 = iArr[i13];
                int i20 = i18 + 1;
                cArr[i18] = (char) (i19 >> 16);
                int i21 = i20 + 1;
                cArr[i20] = (char) ((i19 >> 8) & 127);
                i10 = i21 + 1;
                cArr[i21] = (char) (i19 & 127);
            } else if (i11 < 1000) {
                iF = d(cArr, i11, i6);
            } else {
                int i22 = i11 / 1000;
                int i23 = i11 - (i22 * 1000);
                int i24 = iArr[i22];
                if (i22 > 9) {
                    if (i22 > 99) {
                        cArr[i6] = (char) (i24 >> 16);
                        i6++;
                    }
                    cArr[i6] = (char) ((i24 >> 8) & 127);
                    i6++;
                }
                int i25 = i6 + 1;
                cArr[i6] = (char) (i24 & 127);
                int i26 = iArr[i23];
                int i27 = i25 + 1;
                cArr[i25] = (char) (i26 >> 16);
                int i28 = i27 + 1;
                cArr[i27] = (char) ((i26 >> 8) & 127);
                i10 = i28 + 1;
                cArr[i28] = (char) (i26 & 127);
            }
            iF = i10;
        } else {
            long j13 = j11 / 1000000000;
            int iD2 = d(cArr, (int) j13, i6);
            iF = f(cArr, (int) (j11 - (1000000000 * j13)), iD2);
        }
        return f(cArr, (int) j12, iF);
    }
}
