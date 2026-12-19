package xb;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ rb.a f25386e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25387h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(rb.a aVar, m0 m0Var) {
        super(0);
        this.f25386e = aVar;
        this.f25387h = m0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        rb.a aVar = this.f25386e;
        aVar.f21571h.post(new f.e(28, this.f25387h, aVar));
        return mm.n.f17980a;
    }
}
