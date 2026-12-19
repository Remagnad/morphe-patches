package dn;

/* JADX INFO: loaded from: classes2.dex */
public abstract class l extends k {
    public static final Integer e0(String str) {
        boolean z2;
        int i6;
        int i10;
        gi.k.m(str, "<this>");
        tm.a.i(10);
        int length = str.length();
        if (length != 0) {
            int i11 = 0;
            char cCharAt = str.charAt(0);
            int i12 = -2147483647;
            if (gi.k.o(cCharAt, 48) < 0) {
                i6 = 1;
                if (length != 1) {
                    if (cCharAt == '-') {
                        i12 = Integer.MIN_VALUE;
                        z2 = true;
                    } else if (cCharAt == '+') {
                        z2 = false;
                    }
                }
            } else {
                z2 = false;
                i6 = 0;
            }
            int i13 = -59652323;
            while (i6 < length) {
                int iDigit = Character.digit((int) str.charAt(i6), 10);
                if (iDigit >= 0 && ((i11 >= i13 || (i13 == -59652323 && i11 >= (i13 = i12 / 10))) && (i10 = i11 * 10) >= i12 + iDigit)) {
                    i11 = i10 - iDigit;
                    i6++;
                }
            }
            return z2 ? Integer.valueOf(i11) : Integer.valueOf(-i11);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0061 A[PHI: r12
      0x0061: PHI (r12v2 long) = (r12v1 long), (r12v5 long) binds: [B:23:0x0053, B:27:0x005e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:32:0x006c A[LOOP:0: B:18:0x0044->B:32:0x006c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:41:0x006a A[SYNTHETIC] */
    public static final Long f0(String str) {
        boolean z2;
        long j10;
        long j11;
        gi.k.m(str, "<this>");
        tm.a.i(10);
        int length = str.length();
        if (length != 0) {
            int i6 = 0;
            char cCharAt = str.charAt(0);
            long j12 = -9223372036854775807L;
            if (gi.k.o(cCharAt, 48) < 0) {
                z2 = true;
                if (length != 1) {
                    if (cCharAt == '-') {
                        j12 = Long.MIN_VALUE;
                        i6 = 1;
                    } else if (cCharAt == '+') {
                        z2 = false;
                        i6 = 1;
                    }
                }
            } else {
                z2 = false;
            }
            long j13 = 0;
            long j14 = -256204778801521550L;
            while (i6 < length) {
                int iDigit = Character.digit((int) str.charAt(i6), 10);
                if (iDigit >= 0) {
                    if (j13 >= j14) {
                        j10 = j13 * ((long) 10);
                        j11 = iDigit;
                        if (j10 < j12 + j11) {
                            j13 = j10 - j11;
                            i6++;
                        }
                    } else if (j14 == -256204778801521550L) {
                        j14 = j12 / ((long) 10);
                        if (j13 >= j14) {
                            j10 = j13 * ((long) 10);
                            j11 = iDigit;
                            if (j10 < j12 + j11) {
                                j13 = j10 - j11;
                                i6++;
                            }
                        }
                    }
                }
            }
            return z2 ? Long.valueOf(j13) : Long.valueOf(-j13);
        }
        return null;
    }
}
