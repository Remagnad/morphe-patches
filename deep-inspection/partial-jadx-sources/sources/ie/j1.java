package ie;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class j1 extends kotlin.jvm.internal.j implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14392e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j1(int i6, f fVar) {
        super(2, fVar, f.class, "updateAllItemsAfterDismiss", "updateAllItemsAfterDismiss(II)V");
        this.f14392e = i6;
        if (i6 != 1) {
        } else {
            super(2, fVar, f.class, "scrollAndShowTaskMenu", "scrollAndShowTaskMenu(ILkotlin/jvm/functions/Function0;)V");
        }
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f14392e) {
            case 0:
                ((f) this.receiver).A(((Number) obj).intValue(), ((Number) obj2).intValue());
                break;
            default:
                int iIntValue = ((Number) obj).intValue();
                um.a aVar = (um.a) obj2;
                gi.k.m(aVar, "p1");
                ((f) this.receiver).w(iIntValue, aVar);
                break;
        }
        return nVar;
    }
}
