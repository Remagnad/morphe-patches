package s5;

import java.lang.ref.WeakReference;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class a extends Thread {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WeakReference f22002e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f22003h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CountDownLatch f22004i = new CountDownLatch(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f22005j = false;

    public a(b bVar, long j10) {
        this.f22002e = new WeakReference(bVar);
        this.f22003h = j10;
        start();
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        b bVar;
        WeakReference weakReference = this.f22002e;
        try {
            if (this.f22004i.await(this.f22003h, TimeUnit.MILLISECONDS) || (bVar = (b) weakReference.get()) == null) {
                return;
            }
            bVar.a();
            this.f22005j = true;
        } catch (InterruptedException unused) {
            b bVar2 = (b) weakReference.get();
            if (bVar2 != null) {
                bVar2.a();
                this.f22005j = true;
            }
        }
    }
}
