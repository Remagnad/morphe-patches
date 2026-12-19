package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ u1 f2101e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u1 f2102h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f2103i;

    public g(u1 u1Var, u1 u1Var2, boolean z2, androidx.collection.b bVar) {
        this.f2101e = u1Var;
        this.f2102h = u1Var2;
        this.f2103i = z2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Fragment fragment = this.f2101e.f2210c;
        Fragment fragment2 = this.f2102h.f2210c;
        o1 o1Var = j1.f2150a;
        if (this.f2103i) {
            fragment2.getEnterTransitionCallback();
        } else {
            fragment.getEnterTransitionCallback();
        }
    }
}
