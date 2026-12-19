package s9;

/* JADX INFO: loaded from: classes.dex */
public final class l extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22212e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f22213h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ l(i0 i0Var, int i6) {
        super(0);
        this.f22212e = i6;
        this.f22213h = i0Var;
    }

    public final void invoke() {
        int i6 = this.f22212e;
        i0 i0Var = this.f22213h;
        switch (i6) {
            case 1:
                i0Var.f22182i.f22140o.f10611d = true;
                break;
            default:
                i0Var.f22182i.f22140o.c();
                i0Var.f22182i.f22141p.setSearchableEnable("BRANCH", true);
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22212e) {
            case 0:
                return Integer.valueOf(this.f22213h.f22181h.f22165c.f10518q);
            case 1:
                invoke();
                return nVar;
            default:
                invoke();
                return nVar;
        }
    }
}
