package gm;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f12571a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f12572b;

    public f(zh.a aVar, im.d dVar) {
        this.f12571a = aVar;
        this.f12572b = dVar;
    }

    @Override // gm.g
    public final Object a(int i6, int i10, zh.a aVar) {
        if (this.f12571a == aVar) {
            return this.f12572b;
        }
        return null;
    }

    @Override // gm.g
    public final g b(zh.a aVar, int i6, im.d dVar, int i10) {
        Object obj = this.f12571a;
        int iHashCode = obj.hashCode();
        if (iHashCode != i6) {
            return e.c(new f(aVar, dVar), i6, this, iHashCode, i10);
        }
        return obj == aVar ? new f(aVar, dVar) : new d(new Object[]{obj, aVar}, new Object[]{this.f12572b, dVar});
    }

    @Override // gm.g
    public final int size() {
        return 1;
    }

    public final String toString() {
        return String.format("Leaf(key=%s value=%s)", this.f12571a, this.f12572b);
    }
}
