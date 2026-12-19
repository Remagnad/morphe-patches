package an;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d implements Iterable, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f541e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f542h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f543i;

    public d(long j10, long j11) {
        this.f541e = j10;
        if (j10 < j11) {
            long j12 = j11 % 1;
            long j13 = j10 % 1;
            long j14 = ((j12 < 0 ? j12 + 1 : j12) - (j13 < 0 ? j13 + 1 : j13)) % 1;
            j11 -= j14 < 0 ? j14 + 1 : j14;
        }
        this.f542h = j11;
        this.f543i = 1L;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return new e(this.f541e, this.f542h, this.f543i);
    }
}
