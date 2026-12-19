package a4;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f113a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x f114b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ float f115c;

    public /* synthetic */ p(x xVar, float f10, int i6) {
        this.f113a = i6;
        this.f114b = xVar;
        this.f115c = f10;
    }

    @Override // a4.w
    public final void run() {
        int i6 = this.f113a;
        float f10 = this.f115c;
        x xVar = this.f114b;
        switch (i6) {
            case 0:
                xVar.t(f10);
                break;
            case 1:
                xVar.s(f10);
                break;
            default:
                xVar.o(f10);
                break;
        }
    }
}
