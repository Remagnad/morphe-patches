package r3;

/* JADX INFO: loaded from: classes.dex */
public final class v extends s {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final w f21182e;

    public v(w wVar) {
        this.f21182e = wVar;
    }

    @Override // r3.q
    public final void c(r rVar) {
        w wVar = this.f21182e;
        int i6 = wVar.F - 1;
        wVar.F = i6;
        if (i6 == 0) {
            wVar.G = false;
            wVar.n();
        }
        rVar.w(this);
    }

    @Override // r3.s, r3.q
    public final void e(r rVar) {
        w wVar = this.f21182e;
        if (wVar.G) {
            return;
        }
        wVar.G();
        wVar.G = true;
    }
}
