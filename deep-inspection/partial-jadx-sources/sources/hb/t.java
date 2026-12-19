package hb;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13153e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13154h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ t(int i6, i0 i0Var) {
        super(0);
        this.f13153e = i6;
        this.f13154h = i0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        i0 i0Var = this.f13154h;
        int i6 = this.f13153e;
        switch (i6) {
            case 0:
                switch (i6) {
                    case 0:
                        i0Var.g0().clearJobs();
                        break;
                    default:
                        i0Var.j1(false, false);
                        break;
                }
                break;
            default:
                switch (i6) {
                    case 0:
                        i0Var.g0().clearJobs();
                        break;
                    default:
                        i0Var.j1(false, false);
                        break;
                }
                break;
        }
        return nVar;
    }
}
