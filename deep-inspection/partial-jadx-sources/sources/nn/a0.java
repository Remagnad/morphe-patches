package nn;

import java.io.Closeable;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 implements Closeable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final y f18334e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final u f18335h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f18336i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f18337j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final n f18338k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final o f18339l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final c0 f18340m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final a0 f18341n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final a0 f18342o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final a0 f18343p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final long f18344q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final long f18345r;

    public a0(z zVar) {
        this.f18334e = zVar.f18518a;
        this.f18335h = zVar.f18519b;
        this.f18336i = zVar.f18520c;
        this.f18337j = zVar.f18521d;
        this.f18338k = zVar.f18522e;
        c4.c cVar = zVar.f18523f;
        cVar.getClass();
        this.f18339l = new o(cVar);
        this.f18340m = zVar.f18524g;
        this.f18341n = zVar.f18525h;
        this.f18342o = zVar.f18526i;
        this.f18343p = zVar.f18527j;
        this.f18344q = zVar.f18528k;
        this.f18345r = zVar.f18529l;
    }

    public final String N(String str) {
        String strC = this.f18339l.c(str);
        if (strC != null) {
            return strC;
        }
        return null;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        c0 c0Var = this.f18340m;
        if (c0Var == null) {
            throw new IllegalStateException("response is not eligible for a body and must not be closed");
        }
        c0Var.close();
    }

    public final String toString() {
        return "Response{protocol=" + this.f18335h + ", code=" + this.f18336i + ", message=" + this.f18337j + ", url=" + this.f18334e.f18512a + '}';
    }
}
