package a4;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f116a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x f117b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f118c;

    public /* synthetic */ q(x xVar, int i6, int i10) {
        this.f116a = i10;
        this.f117b = xVar;
        this.f118c = i6;
    }

    @Override // a4.w
    public final void run() {
        int i6 = this.f116a;
        int i10 = this.f118c;
        x xVar = this.f117b;
        switch (i6) {
            case 0:
                xVar.q(i10);
                break;
            case 1:
                xVar.m(i10);
                break;
            default:
                xVar.l(i10);
                break;
        }
    }
}
