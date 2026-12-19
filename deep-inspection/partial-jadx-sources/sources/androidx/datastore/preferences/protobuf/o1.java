package androidx.datastore.preferences.protobuf;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class o1 implements Iterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Iterator f1837e;

    public o1(p1 p1Var) {
        this.f1837e = p1Var.f1839e.iterator();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f1837e.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        return (String) this.f1837e.next();
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }
}
