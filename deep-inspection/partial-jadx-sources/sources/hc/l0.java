package hc;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f13387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f13388b;

    public l0(int i6, int i10) {
        this.f13387a = i6;
        this.f13388b = i10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l0)) {
            return false;
        }
        l0 l0Var = (l0) obj;
        return this.f13387a == l0Var.f13387a && this.f13388b == l0Var.f13388b;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f13388b) + (Integer.hashCode(this.f13387a) * 31);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Padding(left=");
        sb2.append(this.f13387a);
        sb2.append(", right=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f13388b, ")");
    }
}
