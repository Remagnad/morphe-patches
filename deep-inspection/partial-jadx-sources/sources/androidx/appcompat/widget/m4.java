package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m4 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1166e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Toolbar f1167h;

    public /* synthetic */ m4(Toolbar toolbar, int i6) {
        this.f1166e = i6;
        this.f1167h = toolbar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f1166e;
        Toolbar toolbar = this.f1167h;
        switch (i6) {
            case 0:
                toolbar.k();
                break;
            default:
                o4 o4Var = toolbar.S;
                k.n nVar = o4Var == null ? null : o4Var.f1205h;
                if (nVar != null) {
                    nVar.collapseActionView();
                }
                break;
        }
    }
}
