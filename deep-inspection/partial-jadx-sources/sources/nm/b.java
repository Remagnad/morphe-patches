package nm;

import java.util.ListIterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends x0.f implements ListIterator {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ d f18304j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(d dVar, int i6) {
        super(2, dVar);
        this.f18304j = dVar;
        int iS = dVar.s();
        if (i6 < 0 || i6 > iS) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", iS));
        }
        this.f25131h = i6;
    }

    @Override // java.util.ListIterator
    public final void add(Object obj) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.ListIterator
    public final boolean hasPrevious() {
        return this.f25131h > 0;
    }

    @Override // java.util.ListIterator
    public final int nextIndex() {
        return this.f25131h;
    }

    @Override // java.util.ListIterator
    public final Object previous() {
        if (!hasPrevious()) {
            throw new NoSuchElementException();
        }
        int i6 = this.f25131h - 1;
        this.f25131h = i6;
        return this.f18304j.get(i6);
    }

    @Override // java.util.ListIterator
    public final int previousIndex() {
        return this.f25131h - 1;
    }

    @Override // java.util.ListIterator
    public final void set(Object obj) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
