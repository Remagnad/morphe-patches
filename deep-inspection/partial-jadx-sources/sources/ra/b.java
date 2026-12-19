package ra;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final um.c f21451a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final um.a f21452b;

    public b(s sVar, j jVar) {
        this.f21451a = sVar;
        this.f21452b = jVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return gi.k.d(this.f21451a, bVar.f21451a) && gi.k.d(this.f21452b, bVar.f21452b);
    }

    public final int hashCode() {
        return this.f21452b.hashCode() + (this.f21451a.hashCode() * 31);
    }

    public final String toString() {
        return "AppsSearchBarClickListener(showPopupMenu=" + this.f21451a + ", startFinder=" + this.f21452b + ")";
    }
}
