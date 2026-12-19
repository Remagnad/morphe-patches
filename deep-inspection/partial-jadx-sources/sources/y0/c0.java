package y0;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final c0 f25826e = new c0(0, 0, 0, 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25827a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25828b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25829c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25830d;

    public c0(int i6, int i10, int i11, int i12) {
        this.f25829c = i6;
        this.f25827a = i10;
        this.f25830d = i11;
        this.f25828b = i12;
    }

    public static c0 a(int i6, int i10, int i11, int i12) {
        return (i6 == 0 && i10 == 0 && i11 == 0 && i12 == 0) ? f25826e : new c0(i6, i10, i11, i12);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || c0.class != obj.getClass()) {
            return false;
        }
        c0 c0Var = (c0) obj;
        return this.f25828b == c0Var.f25828b && this.f25829c == c0Var.f25829c && this.f25830d == c0Var.f25830d && this.f25827a == c0Var.f25827a;
    }

    public final int hashCode() {
        return (((((this.f25829c * 31) + this.f25827a) * 31) + this.f25830d) * 31) + this.f25828b;
    }

    public final String toString() {
        return "ExtraInsets{left=" + this.f25829c + ", top=" + this.f25827a + ", right=" + this.f25830d + ", bottom=" + this.f25828b + '}';
    }
}
