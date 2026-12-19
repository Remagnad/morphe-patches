package nm;

/* JADX INFO: loaded from: classes2.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f18316a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f18317b;

    public r(int i6, Object obj) {
        this.f18316a = i6;
        this.f18317b = obj;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof r)) {
            return false;
        }
        r rVar = (r) obj;
        return this.f18316a == rVar.f18316a && gi.k.d(this.f18317b, rVar.f18317b);
    }

    public final int hashCode() {
        int iHashCode = Integer.hashCode(this.f18316a) * 31;
        Object obj = this.f18317b;
        return iHashCode + (obj == null ? 0 : obj.hashCode());
    }

    public final String toString() {
        return "IndexedValue(index=" + this.f18316a + ", value=" + this.f18317b + ')';
    }
}
