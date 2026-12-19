package ie;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14466e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u0 f14467h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s0(u0 u0Var, int i6) {
        super(2);
        this.f14466e = i6;
        this.f14467h = u0Var;
    }

    public final void a(int i6, um.a aVar) {
        int i10 = this.f14466e;
        u0 u0Var = this.f14467h;
        switch (i10) {
            case 0:
                gi.k.m(aVar, "end");
                um.e eVar = u0Var.f14503y;
                if (eVar != null) {
                    eVar.invoke(Integer.valueOf(i6), aVar);
                    return;
                } else {
                    gi.k.Z("scrollAndShowTaskMenu");
                    throw null;
                }
            case 1:
                gi.k.m(aVar, "end");
                um.e eVar2 = u0Var.f14503y;
                if (eVar2 != null) {
                    eVar2.invoke(Integer.valueOf(i6), aVar);
                    return;
                } else {
                    gi.k.Z("scrollAndShowTaskMenu");
                    throw null;
                }
            default:
                gi.k.m(aVar, "end");
                um.e eVar3 = u0Var.f14503y;
                if (eVar3 != null) {
                    eVar3.invoke(Integer.valueOf(i6), aVar);
                    return;
                } else {
                    gi.k.Z("scrollAndShowTaskMenu");
                    throw null;
                }
        }
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f14466e) {
            case 0:
                a(((Number) obj).intValue(), (um.a) obj2);
                break;
            case 1:
                a(((Number) obj).intValue(), (um.a) obj2);
                break;
            default:
                a(((Number) obj).intValue(), (um.a) obj2);
                break;
        }
        return nVar;
    }
}
