package androidx.picker.widget;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2616e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f2617h;

    public /* synthetic */ i(j jVar, int i6) {
        this.f2616e = i6;
        this.f2617h = jVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2616e;
        j jVar = this.f2617h;
        switch (i6) {
            case 0:
                jVar.f2618e.i(true);
                break;
            default:
                jVar.f2618e.i(true);
                break;
        }
    }
}
