package p8;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s extends kotlin.jvm.internal.j implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19864e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(int i6, w wVar) {
        super(0, wVar, w.class, "getPlugInScope", "getPlugInScope()Lkotlinx/coroutines/CoroutineScope;");
        this.f19864e = i6;
        if (i6 == 1) {
            super(0, wVar, w.class, "getPlugInScope", "getPlugInScope()Lkotlinx/coroutines/CoroutineScope;");
        } else if (i6 != 2) {
        } else {
            super(0, wVar, w.class, "getCurrentPreferenceDataSource", "getCurrentPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;");
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f19864e;
        switch (i6) {
            case 0:
                switch (i6) {
                    case 0:
                        return ((w) this.receiver).f19901h;
                    default:
                        return ((w) this.receiver).f19901h;
                }
            case 1:
                switch (i6) {
                    case 0:
                        return ((w) this.receiver).f19901h;
                    default:
                        return ((w) this.receiver).f19901h;
                }
            default:
                return ((w) this.receiver).c();
        }
    }
}
