package nn;

/* JADX INFO: loaded from: classes2.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public y f18518a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public u f18519b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f18520c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f18521d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public n f18522e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public c4.c f18523f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public c0 f18524g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public a0 f18525h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a0 f18526i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public a0 f18527j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f18528k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f18529l;

    public z() {
        this.f18520c = -1;
        this.f18523f = new c4.c(2);
    }

    public static void b(String str, a0 a0Var) {
        if (a0Var.f18340m != null) {
            throw new IllegalArgumentException(str.concat(".body != null"));
        }
        if (a0Var.f18341n != null) {
            throw new IllegalArgumentException(str.concat(".networkResponse != null"));
        }
        if (a0Var.f18342o != null) {
            throw new IllegalArgumentException(str.concat(".cacheResponse != null"));
        }
        if (a0Var.f18343p != null) {
            throw new IllegalArgumentException(str.concat(".priorResponse != null"));
        }
    }

    public final a0 a() {
        if (this.f18518a == null) {
            throw new IllegalStateException("request == null");
        }
        if (this.f18519b == null) {
            throw new IllegalStateException("protocol == null");
        }
        if (this.f18520c >= 0) {
            if (this.f18521d != null) {
                return new a0(this);
            }
            throw new IllegalStateException("message == null");
        }
        throw new IllegalStateException("code < 0: " + this.f18520c);
    }

    public z(a0 a0Var) {
        this.f18520c = -1;
        this.f18518a = a0Var.f18334e;
        this.f18519b = a0Var.f18335h;
        this.f18520c = a0Var.f18336i;
        this.f18521d = a0Var.f18337j;
        this.f18522e = a0Var.f18338k;
        this.f18523f = a0Var.f18339l.e();
        this.f18524g = a0Var.f18340m;
        this.f18525h = a0Var.f18341n;
        this.f18526i = a0Var.f18342o;
        this.f18527j = a0Var.f18343p;
        this.f18528k = a0Var.f18344q;
        this.f18529l = a0Var.f18345r;
    }
}
