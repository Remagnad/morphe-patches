package nm;

import java.util.RandomAccess;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends d implements RandomAccess {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d f18305e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f18306h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f18307i;

    public c(d dVar, int i6, int i10) {
        gi.k.m(dVar, "list");
        this.f18305e = dVar;
        this.f18306h = i6;
        oc.a.n(i6, i10, dVar.s());
        this.f18307i = i10 - i6;
    }

    @Override // java.util.List
    public final Object get(int i6) {
        int i10 = this.f18307i;
        if (i6 < 0 || i6 >= i10) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", i10));
        }
        return this.f18305e.get(this.f18306h + i6);
    }

    @Override // nm.a
    public final int s() {
        return this.f18307i;
    }
}
