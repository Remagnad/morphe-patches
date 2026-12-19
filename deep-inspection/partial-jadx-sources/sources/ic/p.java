package ic;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class p extends kotlin.jvm.internal.j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14281e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(int i6, Object obj) {
        super(1, obj, q.class, "onCancel", "onCancel(Z)V");
        this.f14281e = i6;
        if (i6 == 1) {
            super(1, obj, t.class, "onCancel", "onCancel(Z)V");
        } else if (i6 != 2) {
        } else {
            super(1, obj, t.class, "onCancel", "onCancel(Z)V");
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f14281e) {
            case 0:
                invoke(((Boolean) obj).booleanValue());
                break;
            case 1:
                invoke(((Boolean) obj).booleanValue());
                break;
            default:
                invoke(((Boolean) obj).booleanValue());
                break;
        }
        return nVar;
    }

    public final void invoke(boolean z2) {
        switch (this.f14281e) {
            case 0:
                ((q) this.receiver).s(z2);
                break;
            case 1:
                ((t) this.receiver).s(z2);
                break;
            default:
                ((t) this.receiver).s(z2);
                break;
        }
    }
}
