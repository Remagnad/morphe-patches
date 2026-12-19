package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class p1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3361e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f3362h;

    public /* synthetic */ p1(q1 q1Var, int i6) {
        this.f3361e = i6;
        this.f3362h = q1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f3361e;
        q1 q1Var = this.f3362h;
        switch (i6) {
            case 0:
                if (q1Var.J.mIndexTip != null) {
                    q1Var.f3401v = q1Var.w;
                    q1Var.invalidate();
                }
                break;
            default:
                if (q1Var.J.mIndexTip != null && q1Var.f3404z) {
                    q1Var.c();
                    q1Var.f3404z = false;
                    break;
                }
                break;
        }
    }
}
