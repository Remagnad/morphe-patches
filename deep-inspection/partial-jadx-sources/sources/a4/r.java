package a4;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f119a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x f120b;

    public /* synthetic */ r(x xVar, int i6) {
        this.f119a = i6;
        this.f120b = xVar;
    }

    @Override // a4.w
    public final void run() {
        int i6 = this.f119a;
        x xVar = this.f120b;
        switch (i6) {
            case 0:
                xVar.k();
                break;
            default:
                xVar.i();
                break;
        }
    }
}
