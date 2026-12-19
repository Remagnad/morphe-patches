package q7;

/* JADX INFO: loaded from: classes.dex */
public final class s0 extends x {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ x0 f20771e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y0 f20772h;

    public s0(y0 y0Var, x0 x0Var) {
        this.f20772h = y0Var;
        this.f20771e = x0Var;
    }

    @Override // q7.x
    public final int a() {
        x0 x0Var = this.f20771e;
        int i6 = x0Var.f20783b;
        if (i6 != 0) {
            return i6;
        }
        return this.f20772h.j(x0Var.f20782a);
    }

    @Override // q7.x
    public final Object b() {
        return this.f20771e.f20782a;
    }
}
