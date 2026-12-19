package cd;

/* JADX INFO: loaded from: classes2.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f4545a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f4546b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4547c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4548d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f4549e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4550f;

    public g(int i6, int i10, int i11, boolean z2, int i12) {
        this.f4545a = i6;
        this.f4546b = i10;
        this.f4547c = i11;
        this.f4549e = z2;
        this.f4550f = i12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return this.f4545a == gVar.f4545a && this.f4546b == gVar.f4546b && this.f4547c == gVar.f4547c && this.f4548d == gVar.f4548d && this.f4549e == gVar.f4549e && this.f4550f == gVar.f4550f;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4, types: [int] */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    public final int hashCode() {
        int iE = i4.e.e(this.f4548d, i4.e.e(this.f4547c, i4.e.e(this.f4546b, Integer.hashCode(this.f4545a) * 31, 31), 31), 31);
        boolean z2 = this.f4549e;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return Integer.hashCode(this.f4550f) + ((iE + r10) * 31);
    }

    public final String toString() {
        int i6 = this.f4546b;
        int i10 = this.f4547c;
        int i11 = this.f4548d;
        boolean z2 = this.f4549e;
        int i12 = this.f4550f;
        StringBuilder sb2 = new StringBuilder("StackedWidgetItem(id=");
        i4.e.u(sb2, this.f4545a, ", spanX=", i6, ", spanY=");
        i4.e.u(sb2, i10, ", prevInx=", i11, ", autoRotation=");
        sb2.append(z2);
        sb2.append(", currentPage=");
        sb2.append(i12);
        sb2.append(")");
        return sb2.toString();
    }
}
