package y3;

/* JADX INFO: loaded from: classes.dex */
public final class t {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f25958c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s f25959a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final q f25960b;

    public t(s sVar, q qVar) {
        gi.k.m(sVar, "splitType");
        gi.k.m(qVar, "layoutDirection");
        this.f25959a = sVar;
        this.f25960b = qVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof t)) {
            return false;
        }
        t tVar = (t) obj;
        return gi.k.d(this.f25959a, tVar.f25959a) && gi.k.d(this.f25960b, tVar.f25960b);
    }

    public final int hashCode() {
        return this.f25960b.hashCode() + (this.f25959a.hashCode() * 31);
    }

    public final String toString() {
        return t.class.getSimpleName() + ":{splitType=" + this.f25959a + ", layoutDir=" + this.f25960b + " }";
    }
}
