package om;

import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f19523e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f19524h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f19525i;

    public e(f fVar) {
        k.m(fVar, "map");
        this.f19523e = fVar;
        this.f19525i = -1;
        a();
    }

    public final void a() {
        while (true) {
            int i6 = this.f19524h;
            f fVar = this.f19523e;
            if (i6 >= fVar.f19531l || fVar.f19528i[i6] >= 0) {
                return;
            } else {
                this.f19524h = i6 + 1;
            }
        }
    }

    public final boolean hasNext() {
        return this.f19524h < this.f19523e.f19531l;
    }

    public final void remove() {
        if (!(this.f19525i != -1)) {
            throw new IllegalStateException("Call next() before removing element from the iterator.".toString());
        }
        f fVar = this.f19523e;
        fVar.b();
        fVar.i(this.f19525i);
        this.f19525i = -1;
    }
}
