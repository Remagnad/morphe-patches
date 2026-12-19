package ha;

/* JADX INFO: loaded from: classes2.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12950a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f12951b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f12952c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f12953d;

    public l(int i6, int i10, int i11, boolean z2) {
        this.f12950a = i6;
        this.f12951b = i10;
        this.f12952c = i11;
        this.f12953d = z2;
    }

    public static l a(l lVar) {
        int i6 = lVar.f12950a;
        int i10 = lVar.f12951b;
        int i11 = lVar.f12952c;
        boolean z2 = lVar.f12953d;
        lVar.getClass();
        return new l(i6, i10, i11, z2);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        return this.f12950a == lVar.f12950a && this.f12951b == lVar.f12951b && this.f12952c == lVar.f12952c && this.f12953d == lVar.f12953d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public final int hashCode() {
        int iE = i4.e.e(this.f12952c, i4.e.e(this.f12951b, Integer.hashCode(this.f12950a) * 31, 31), 31);
        boolean z2 = this.f12953d;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    public final String toString() {
        int i6 = this.f12951b;
        int i10 = this.f12952c;
        boolean z2 = this.f12953d;
        StringBuilder sb2 = new StringBuilder("ItemPosition(id=");
        i4.e.u(sb2, this.f12950a, ", pageRank=", i6, ", rank=");
        sb2.append(i10);
        sb2.append(", animate=");
        sb2.append(z2);
        sb2.append(")");
        return sb2.toString();
    }
}
