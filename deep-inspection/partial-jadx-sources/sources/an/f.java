package an;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends d {
    static {
        new f(1L, 0L);
    }

    public f(long j10, long j11) {
        super(j10, j11);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0023  */
    public final boolean equals(Object obj) {
        f fVar;
        if (!(obj instanceof f)) {
            return false;
        }
        long j10 = this.f541e;
        long j11 = this.f542h;
        if (!(j10 > j11)) {
            fVar = (f) obj;
            return j10 == fVar.f541e ? false : false;
        }
        f fVar2 = (f) obj;
        if (!(fVar2.f541e > fVar2.f542h)) {
            fVar = (f) obj;
            if (j10 == fVar.f541e || j11 != fVar.f542h) {
            }
        }
        return true;
    }

    public final int hashCode() {
        long j10 = this.f541e;
        long j11 = this.f542h;
        if (j10 > j11) {
            return -1;
        }
        return (int) ((((long) 31) * (j10 ^ (j10 >>> 32))) + ((j11 >>> 32) ^ j11));
    }

    public final boolean s(long j10) {
        return this.f541e <= j10 && j10 <= this.f542h;
    }

    public final String toString() {
        return this.f541e + ".." + this.f542h;
    }
}
