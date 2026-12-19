package en;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e implements Comparable {
    public static long a(long j10) {
        long jA = d.a();
        if ((1 | (j10 - 1)) == Long.MAX_VALUE) {
            long jO0 = zn.a.o0(j10, c.DAYS);
            int i6 = a.f9906i;
            long j11 = ((-(jO0 >> 1)) << 1) + ((long) (((int) jO0) & 1));
            int i10 = b.f9907a;
            return j11;
        }
        long j12 = jA - j10;
        if (((j12 ^ jA) & (~(j12 ^ j10))) >= 0) {
            int i11 = a.f9906i;
            return zn.a.o0(j12, c.NANOSECONDS);
        }
        long j13 = 1000000;
        long j14 = (jA / j13) - (j10 / j13);
        long j15 = (jA % j13) - (j10 % j13);
        int i12 = a.f9906i;
        long jO1 = zn.a.o0(j14, c.MILLISECONDS);
        long jO2 = zn.a.o0(j15, c.NANOSECONDS);
        if (a.d(jO1)) {
            if ((!a.d(jO2)) || (jO2 ^ jO1) >= 0) {
                return jO1;
            }
            throw new IllegalArgumentException("Summing infinite durations of different signs yields an undefined result.");
        }
        if (a.d(jO2)) {
            return jO2;
        }
        int i13 = ((int) jO1) & 1;
        if (i13 != (((int) jO2) & 1)) {
            return i13 == 1 ? a.a(jO1 >> 1, jO2 >> 1) : a.a(jO2 >> 1, jO1 >> 1);
        }
        long j16 = (jO1 >> 1) + (jO2 >> 1);
        if (i13 == 0) {
            if (!new an.f(-4611686018426999999L, 4611686018426999999L).s(j16)) {
                return zn.a.n(j16 / j13);
            }
            long j17 = j16 << 1;
            int i14 = b.f9907a;
            return j17;
        }
        if (!new an.f(-4611686018426L, 4611686018426L).s(j16)) {
            return zn.a.n(k9.c.o(j16));
        }
        long j18 = (j16 * j13) << 1;
        int i15 = b.f9907a;
        return j18;
    }
}
