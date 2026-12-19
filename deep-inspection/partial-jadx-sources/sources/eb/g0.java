package eb;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9373e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ hb.i0 f9374h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f9375i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g0(hb.i0 i0Var, boolean z2, int i6) {
        super(0);
        this.f9373e = i6;
        this.f9374h = i0Var;
        this.f9375i = z2;
    }

    public final void invoke() {
        boolean z2 = this.f9375i;
        int i6 = this.f9373e;
        hb.i0 i0Var = this.f9374h;
        switch (i6) {
            case 0:
                i0Var.U0(i0Var.f13069i, false, z2);
                break;
            default:
                i0Var.c1(z2);
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f9373e) {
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
