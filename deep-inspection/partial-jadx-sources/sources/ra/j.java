package ra;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21511e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g0 f21512h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(g0 g0Var, int i6) {
        super(0);
        this.f21511e = i6;
        this.f21512h = g0Var;
    }

    public final void invoke() {
        int i6 = this.f21511e;
        g0 g0Var = this.f21512h;
        switch (i6) {
            case 0:
                if (g0Var.w != null) {
                    g0Var.g().D = false;
                }
                break;
            case 1:
                g0Var.q();
                break;
            default:
                g0Var.q();
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f21511e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }
}
