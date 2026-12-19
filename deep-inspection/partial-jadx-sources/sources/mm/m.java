package mm;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements Comparable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f17979e;

    public /* synthetic */ m(long j10) {
        this.f17979e = j10;
    }

    public static String a(long j10) {
        if (j10 >= 0) {
            tm.a.i(10);
            String string = Long.toString(j10, 10);
            gi.k.l(string, "toString(this, checkRadix(radix))");
            return string;
        }
        long j11 = 10;
        long j12 = ((j10 >>> 1) / j11) << 1;
        long j13 = j10 - (j12 * j11);
        if (j13 >= j11) {
            j13 -= j11;
            j12++;
        }
        tm.a.i(10);
        String string2 = Long.toString(j12, 10);
        gi.k.l(string2, "toString(this, checkRadix(radix))");
        tm.a.i(10);
        String string3 = Long.toString(j13, 10);
        gi.k.l(string3, "toString(this, checkRadix(radix))");
        return string2.concat(string3);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        long j10 = ((m) obj).f17979e;
        long j11 = this.f17979e ^ Long.MIN_VALUE;
        long j12 = j10 ^ Long.MIN_VALUE;
        if (j11 < j12) {
            return -1;
        }
        return j11 == j12 ? 0 : 1;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof m) {
            return this.f17979e == ((m) obj).f17979e;
        }
        return false;
    }

    public final int hashCode() {
        return Long.hashCode(this.f17979e);
    }

    public final String toString() {
        return a(this.f17979e);
    }
}
