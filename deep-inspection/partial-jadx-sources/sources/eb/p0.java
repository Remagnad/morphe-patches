package eb;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9513e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ w0 f9514h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ p0(w0 w0Var, int i6) {
        super(0);
        this.f9513e = i6;
        this.f9514h = w0Var;
    }

    public final void invoke() {
        int i6 = this.f9513e;
        w0 w0Var = this.f9514h;
        switch (i6) {
            case 0:
                um.a aVar = w0Var.f9607k;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
                break;
            default:
                um.a aVar2 = w0Var.f9607k;
                if (aVar2 != null) {
                    aVar2.mo181invoke();
                }
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f9513e) {
            case 0:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }
}
