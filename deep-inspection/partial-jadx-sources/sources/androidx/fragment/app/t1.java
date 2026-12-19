package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public final class t1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2202e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u1 f2203h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ v1 f2204i;

    public /* synthetic */ t1(v1 v1Var, u1 u1Var, int i6) {
        this.f2202e = i6;
        this.f2204i = v1Var;
        this.f2203h = u1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2202e;
        u1 u1Var = this.f2203h;
        v1 v1Var = this.f2204i;
        switch (i6) {
            case 0:
                if (v1Var.f2218b.contains(u1Var)) {
                    android.support.v4.media.e.a(u1Var.f2208a, u1Var.f2210c.mView);
                }
                break;
            default:
                v1Var.f2218b.remove(u1Var);
                v1Var.f2219c.remove(u1Var);
                break;
        }
    }
}
