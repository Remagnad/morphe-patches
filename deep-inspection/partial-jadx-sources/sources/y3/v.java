package y3;

/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f25965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f25966b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final t f25967c;

    public v(b bVar, b bVar2, t tVar) {
        this.f25965a = bVar;
        this.f25966b = bVar2;
        this.f25967c = tVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof v)) {
            return false;
        }
        v vVar = (v) obj;
        return gi.k.d(this.f25965a, vVar.f25965a) && gi.k.d(this.f25966b, vVar.f25966b) && gi.k.d(this.f25967c, vVar.f25967c);
    }

    public final int hashCode() {
        return this.f25967c.hashCode() + ((this.f25966b.hashCode() + (this.f25965a.hashCode() * 31)) * 31);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("SplitInfo:{");
        sb2.append("primaryActivityStack=" + this.f25965a + ", ");
        sb2.append("secondaryActivityStack=" + this.f25966b + ", ");
        sb2.append("splitAttributes=" + this.f25967c + ", ");
        sb2.append("}");
        String string = sb2.toString();
        gi.k.l(string, "StringBuilder().apply(builderAction).toString()");
        return string;
    }
}
