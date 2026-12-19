package an;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f544e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f545h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f546i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f547j;

    public e(long j10, long j11, long j12) {
        this.f544e = j12;
        this.f545h = j11;
        boolean z2 = true;
        if (j12 <= 0 ? j10 < j11 : j10 > j11) {
            z2 = false;
        }
        this.f546i = z2;
        this.f547j = z2 ? j10 : j11;
    }

    @Override // java.util.Iterator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object next() {
        long j10 = this.f547j;
        if (j10 != this.f545h) {
            this.f547j = this.f544e + j10;
        } else {
            if (!this.f546i) {
                throw new NoSuchElementException();
            }
            this.f546i = false;
        }
        return Long.valueOf(j10);
    }

    public final void b() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f546i;
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ void remove() {
        b();
        throw null;
    }
}
