package of;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f19067a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f19068b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f19069c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f19070d;

    public g0(int i6, int i10, int i11, int i12) {
        this.f19067a = i6;
        this.f19068b = i10;
        this.f19069c = i11;
        this.f19070d = i12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g0)) {
            return false;
        }
        g0 g0Var = (g0) obj;
        return this.f19067a == g0Var.f19067a && this.f19068b == g0Var.f19068b && this.f19069c == g0Var.f19069c && this.f19070d == g0Var.f19070d;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f19070d) + i4.e.e(this.f19069c, i4.e.e(this.f19068b, Integer.hashCode(this.f19067a) * 31, 31), 31);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("CellAndSpan(cellX=");
        sb2.append(this.f19067a);
        sb2.append(", cellY=");
        sb2.append(this.f19068b);
        sb2.append(", spanX=");
        sb2.append(this.f19069c);
        sb2.append(", spanY=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f19070d, ")");
    }
}
