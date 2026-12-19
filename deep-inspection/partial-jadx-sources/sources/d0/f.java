package d0;

/* JADX INFO: loaded from: classes.dex */
public final class f extends g.b {
    public f() {
        super((Object) null);
    }

    @Override // g.b
    public final boolean a(h hVar, d dVar) {
        d dVar2 = d.f8235b;
        synchronized (hVar) {
            if (hVar.f8250h != dVar) {
                return false;
            }
            hVar.f8250h = dVar2;
            return true;
        }
    }

    @Override // g.b
    public final boolean b(h hVar, Object obj, Object obj2) {
        synchronized (hVar) {
            if (hVar.f8249e != obj) {
                return false;
            }
            hVar.f8249e = obj2;
            return true;
        }
    }

    @Override // g.b
    public final boolean c(h hVar, g gVar, g gVar2) {
        synchronized (hVar) {
            if (hVar.f8251i != gVar) {
                return false;
            }
            hVar.f8251i = gVar2;
            return true;
        }
    }

    @Override // g.b
    public final void o(g gVar, g gVar2) {
        gVar.f8244b = gVar2;
    }

    @Override // g.b
    public final void p(g gVar, Thread thread) {
        gVar.f8243a = thread;
    }
}
