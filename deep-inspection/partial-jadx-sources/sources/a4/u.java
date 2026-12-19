package a4;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ x f128a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f129b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f130c;

    public /* synthetic */ u(x xVar, int i6, int i10) {
        this.f128a = xVar;
        this.f129b = i6;
        this.f130c = i10;
    }

    @Override // a4.w
    public final void run() {
        x xVar = this.f128a;
        j jVar = xVar.f133e;
        int i6 = this.f129b;
        int i10 = this.f130c;
        if (jVar == null) {
            xVar.f138l.add(new u(xVar, i6, i10));
        } else {
            xVar.f134h.q(i6, i10 + 0.99f);
        }
    }
}
