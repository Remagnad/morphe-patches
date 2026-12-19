package q7;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class r0 implements Iterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Iterator f20770e;

    public r0(Iterator it) {
        it.getClass();
        this.f20770e = it;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f20770e.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        return ((x) this.f20770e.next()).b();
    }

    @Override // java.util.Iterator
    public final void remove() {
        this.f20770e.remove();
    }
}
