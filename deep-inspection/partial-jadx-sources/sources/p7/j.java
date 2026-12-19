package p7;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g.b f19743a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w6.f f19744b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f19745c;

    public j(w6.f fVar) {
        c cVar = c.f19730b;
        this.f19744b = fVar;
        this.f19743a = cVar;
        this.f19745c = Integer.MAX_VALUE;
    }

    public static j a(char c3) {
        return new j(new w6.f(2, new a(c3)));
    }
}
