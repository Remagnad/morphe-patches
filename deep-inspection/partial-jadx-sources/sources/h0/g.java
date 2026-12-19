package h0;

/* JADX INFO: loaded from: classes.dex */
public class g extends f {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12611m;

    public g(n nVar) {
        super(nVar);
        if (nVar instanceof j) {
            this.f12603e = 2;
        } else {
            this.f12603e = 3;
        }
    }

    @Override // h0.f
    public final void d(int i6) {
        if (this.f12608j) {
            return;
        }
        this.f12608j = true;
        this.f12605g = i6;
        for (d dVar : this.f12609k) {
            dVar.a(dVar);
        }
    }
}
