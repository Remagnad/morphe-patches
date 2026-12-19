package d0;

import java.lang.ref.WeakReference;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class l implements t7.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WeakReference f8257e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final k f8258h = new k(this);

    public l(i iVar) {
        this.f8257e = new WeakReference(iVar);
    }

    @Override // java.util.concurrent.Future
    public final boolean cancel(boolean z2) {
        i iVar = (i) this.f8257e.get();
        boolean zCancel = this.f8258h.cancel(z2);
        if (zCancel && iVar != null) {
            iVar.f8252a = null;
            iVar.f8253b = null;
            iVar.f8254c.f(null);
        }
        return zCancel;
    }

    @Override // java.util.concurrent.Future
    public final Object get() {
        return this.f8258h.get();
    }

    @Override // java.util.concurrent.Future
    public final boolean isCancelled() {
        return this.f8258h.f8249e instanceof a;
    }

    @Override // java.util.concurrent.Future
    public final boolean isDone() {
        return this.f8258h.isDone();
    }

    public final String toString() {
        return this.f8258h.toString();
    }

    @Override // java.util.concurrent.Future
    public final Object get(long j10, TimeUnit timeUnit) {
        return this.f8258h.get(j10, timeUnit);
    }
}
