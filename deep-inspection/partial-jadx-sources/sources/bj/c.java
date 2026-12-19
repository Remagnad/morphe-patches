package bj;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f3859a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f3860b;

    public c(boolean z2, boolean z3) {
        this.f3859a = z2;
        this.f3860b = z3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f3859a == cVar.f3859a && this.f3860b == cVar.f3860b;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    public final int hashCode() {
        boolean z2 = this.f3859a;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        boolean z3 = this.f3860b;
        return i6 + (z3 ? 1 : z3);
    }

    public final String toString() {
        return "OpenFolder(open=" + this.f3859a + ", animate=" + this.f3860b + ")";
    }
}
