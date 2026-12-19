package eb;

/* JADX INFO: loaded from: classes2.dex */
public final class g3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f9378a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f9379b;

    public g3(long j10, boolean z2) {
        this.f9378a = j10;
        this.f9379b = z2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g3)) {
            return false;
        }
        g3 g3Var = (g3) obj;
        return this.f9378a == g3Var.f9378a && this.f9379b == g3Var.f9379b;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    public final int hashCode() {
        int iHashCode = Long.hashCode(this.f9378a) * 31;
        boolean z2 = this.f9379b;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public final String toString() {
        return "AnimInfo(globalDuration=" + this.f9378a + ", open=" + this.f9379b + ")";
    }
}
