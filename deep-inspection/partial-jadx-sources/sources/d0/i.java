package d0;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f8252a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public l f8253b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public m f8254c = new m();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f8255d;

    public final void finalize() {
        m mVar;
        l lVar = this.f8253b;
        if (lVar != null && !lVar.isDone()) {
            b bVar = new b("The completer object was garbage collected - this future would otherwise never complete. The tag was: " + this.f8252a, 1);
            k kVar = lVar.f8258h;
            kVar.getClass();
            if (h.f8247l.b(kVar, null, new c(bVar))) {
                h.b(kVar);
            }
        }
        if (this.f8255d || (mVar = this.f8254c) == null) {
            return;
        }
        mVar.f(null);
    }
}
