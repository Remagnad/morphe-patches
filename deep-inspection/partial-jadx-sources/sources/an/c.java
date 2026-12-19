package an;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final c f540j = new c(1, 0);

    public c(int i6, int i10) {
        super(i6, i10, 1);
    }

    @Override // an.a
    public final boolean equals(Object obj) {
        if (obj instanceof c) {
            if (!isEmpty() || !((c) obj).isEmpty()) {
                c cVar = (c) obj;
                if (this.f533e == cVar.f533e) {
                    if (this.f534h == cVar.f534h) {
                    }
                }
            }
            return true;
        }
        return false;
    }

    @Override // an.a
    public final int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return this.f534h + (this.f533e * 31);
    }

    @Override // an.a
    public final boolean isEmpty() {
        return this.f533e > this.f534h;
    }

    @Override // an.a
    public final String toString() {
        return this.f533e + ".." + this.f534h;
    }

    public final boolean v(int i6) {
        return this.f533e <= i6 && i6 <= this.f534h;
    }
}
