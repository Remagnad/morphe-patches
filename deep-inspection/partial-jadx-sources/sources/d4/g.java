package d4;

/* JADX INFO: loaded from: classes.dex */
public final class g extends fe.g {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ fe.g f8292l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(fe.g gVar) {
        super(10);
        this.f8292l = gVar;
    }

    @Override // fe.g
    public final Object e(n4.b bVar) {
        Float f10 = (Float) this.f8292l.e(bVar);
        if (f10 == null) {
            return null;
        }
        return Float.valueOf(f10.floatValue() * 2.55f);
    }
}
