package v7;

/* JADX INFO: loaded from: classes.dex */
public final class d extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final e f24235e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f24236h;

    static {
        new d(new e("TYPE"), new e("Ljava/lang/Class;"));
    }

    public d(e eVar, e eVar2) {
        this.f24235e = eVar;
        this.f24236h = eVar2;
    }

    @Override // x7.c
    public final String a() {
        return this.f24235e.a() + ':' + this.f24236h.a();
    }

    @Override // v7.a
    public final int c(a aVar) {
        d dVar = (d) aVar;
        int iCompareTo = this.f24235e.compareTo(dVar.f24235e);
        return iCompareTo != 0 ? iCompareTo : this.f24236h.compareTo(dVar.f24236h);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return this.f24235e.equals(dVar.f24235e) && this.f24236h.equals(dVar.f24236h);
    }

    public final int hashCode() {
        return this.f24236h.hashCode() ^ (this.f24235e.hashCode() * 31);
    }

    public final String toString() {
        return "nat{" + a() + '}';
    }
}
