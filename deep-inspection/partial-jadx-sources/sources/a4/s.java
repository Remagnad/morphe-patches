package a4;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f121a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x f122b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ String f123c;

    public /* synthetic */ s(x xVar, String str, int i6) {
        this.f121a = i6;
        this.f122b = xVar;
        this.f123c = str;
    }

    @Override // a4.w
    public final void run() {
        int i6 = this.f121a;
        String str = this.f123c;
        x xVar = this.f122b;
        switch (i6) {
            case 0:
                xVar.n(str);
                break;
            case 1:
                xVar.r(str);
                break;
            default:
                xVar.p(str);
                break;
        }
    }
}
