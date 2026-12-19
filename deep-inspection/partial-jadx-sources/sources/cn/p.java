package cn;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Iterator f4721e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f4722h;

    public p(c cVar) {
        this.f4722h = cVar;
        this.f4721e = cVar.f4698b.iterator();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f4721e.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        return this.f4722h.f4699c.invoke(this.f4721e.next());
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
