package en;

import androidx.appcompat.widget.b3;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements Comparable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final long f9904e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final long f9905h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f9906i = 0;

    static {
        int i6 = b.f9907a;
        f9904e = zn.a.n(4611686018427387903L);
        f9905h = zn.a.n(-4611686018427387903L);
    }

    public static final long a(long j10, long j11) {
        long j12 = 1000000;
        long j13 = j11 / j12;
        long j14 = j10 + j13;
        if (!new an.f(-4611686018426L, 4611686018426L).s(j14)) {
            return zn.a.n(k9.c.o(j14));
        }
        long j15 = ((j14 * j12) + (j11 - (j13 * j12))) << 1;
        int i6 = b.f9907a;
        return j15;
    }

    public static final void b(StringBuilder sb2, int i6, int i10, int i11, String str) {
        CharSequence charSequenceSubSequence;
        sb2.append(i6);
        if (i10 != 0) {
            sb2.append('.');
            String strValueOf = String.valueOf(i10);
            k.m(strValueOf, "<this>");
            if (i11 < 0) {
                throw new IllegalArgumentException(b3.d("Desired length ", i11, " is less than zero."));
            }
            if (i11 <= strValueOf.length()) {
                charSequenceSubSequence = strValueOf.subSequence(0, strValueOf.length());
            } else {
                StringBuilder sb3 = new StringBuilder(i11);
                an.b it = new an.c(1, i11 - strValueOf.length()).iterator();
                while (it.f538i) {
                    it.a();
                    sb3.append('0');
                }
                sb3.append((CharSequence) strValueOf);
                charSequenceSubSequence = sb3;
            }
            String string = charSequenceSubSequence.toString();
            int i12 = -1;
            int length = string.length() - 1;
            if (length >= 0) {
                while (true) {
                    int i13 = length - 1;
                    if (string.charAt(length) != '0') {
                        i12 = length;
                        break;
                    } else if (i13 < 0) {
                        break;
                    } else {
                        length = i13;
                    }
                }
            }
            int i14 = i12 + 1;
            if (i14 < 3) {
                sb2.append((CharSequence) string, 0, i14);
            } else {
                sb2.append((CharSequence) string, 0, ((i14 + 2) / 3) * 3);
            }
        }
        sb2.append(str);
    }

    public static final long c(long j10) {
        return (((((int) j10) & 1) == 1) && (d(j10) ^ true)) ? j10 >> 1 : e(j10, c.MILLISECONDS);
    }

    public static final boolean d(long j10) {
        return j10 == f9904e || j10 == f9905h;
    }

    public static final long e(long j10, c cVar) {
        k.m(cVar, "unit");
        if (j10 == f9904e) {
            return Long.MAX_VALUE;
        }
        if (j10 == f9905h) {
            return Long.MIN_VALUE;
        }
        long j11 = j10 >> 1;
        c cVar2 = (((int) j10) & 1) == 0 ? c.NANOSECONDS : c.MILLISECONDS;
        k.m(cVar2, "sourceUnit");
        return cVar.f9915e.convert(j11, cVar2.f9915e);
    }

    public static String f(long j10) {
        int i6;
        long j11;
        int i10;
        long j12 = j10;
        if (j12 == 0) {
            return "0s";
        }
        if (j12 == f9904e) {
            return "Infinity";
        }
        if (j12 == f9905h) {
            return "-Infinity";
        }
        boolean z2 = j12 < 0;
        StringBuilder sb2 = new StringBuilder();
        if (z2) {
            sb2.append('-');
        }
        if (j12 < 0) {
            j12 = ((long) (((int) j12) & 1)) + ((-(j12 >> 1)) << 1);
            int i11 = b.f9907a;
        }
        long jE = e(j12, c.DAYS);
        int iE = d(j12) ? 0 : (int) (e(j12, c.HOURS) % ((long) 24));
        int iE2 = d(j12) ? 0 : (int) (e(j12, c.MINUTES) % ((long) 60));
        int iE3 = d(j12) ? 0 : (int) (e(j12, c.SECONDS) % ((long) 60));
        if (d(j12)) {
            j11 = 0;
            i6 = 0;
        } else {
            boolean z3 = (((int) j12) & 1) == 1;
            long j13 = j12 >> 1;
            i6 = (int) (z3 ? (j13 % ((long) 1000)) * ((long) 1000000) : j13 % ((long) 1000000000));
            j11 = 0;
        }
        boolean z9 = jE != j11;
        boolean z10 = iE != 0;
        boolean z11 = iE2 != 0;
        boolean z12 = (iE3 == 0 && i6 == 0) ? false : true;
        if (z9) {
            sb2.append(jE);
            sb2.append('d');
            i10 = 1;
        } else {
            i10 = 0;
        }
        if (z10 || (z9 && (z11 || z12))) {
            int i12 = i10 + 1;
            if (i10 > 0) {
                sb2.append(' ');
            }
            sb2.append(iE);
            sb2.append('h');
            i10 = i12;
        }
        if (z11 || (z12 && (z10 || z9))) {
            int i13 = i10 + 1;
            if (i10 > 0) {
                sb2.append(' ');
            }
            sb2.append(iE2);
            sb2.append('m');
            i10 = i13;
        }
        if (z12) {
            int i14 = i10 + 1;
            if (i10 > 0) {
                sb2.append(' ');
            }
            if (iE3 != 0 || z9 || z10 || z11) {
                b(sb2, iE3, i6, 9, "s");
            } else if (i6 >= 1000000) {
                b(sb2, i6 / 1000000, i6 % 1000000, 6, "ms");
            } else if (i6 >= 1000) {
                b(sb2, i6 / 1000, i6 % 1000, 3, "us");
            } else {
                sb2.append(i6);
                sb2.append("ns");
            }
            i10 = i14;
        }
        if (z2 && i10 > 1) {
            sb2.insert(1, '(').append(')');
        }
        String string = sb2.toString();
        k.l(string, "StringBuilder().apply(builderAction).toString()");
        return string;
    }
}
