package pi;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f20383a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f20384b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f20385c = "";

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return gi.k.d(this.f20383a, fVar.f20383a) && gi.k.d(this.f20384b, fVar.f20384b) && gi.k.d(this.f20385c, fVar.f20385c);
    }

    public final int hashCode() {
        return this.f20385c.hashCode() + i4.e.f(this.f20384b, this.f20383a.hashCode() * 31, 31);
    }

    public final String toString() {
        String str = this.f20383a;
        String str2 = this.f20384b;
        return com.honeyspace.ui.common.parser.a.m(i4.e.m("QueryResult(packageName=", str, ", user=", str2, ", componentName="), this.f20385c, ")");
    }
}
