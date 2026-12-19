package u0;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f23480a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public c f23481b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f23482c;

    public final void a() {
        synchronized (this) {
            if (this.f23480a) {
                return;
            }
            this.f23480a = true;
            this.f23482c = true;
            c cVar = this.f23481b;
            if (cVar != null) {
                try {
                    cVar.onCancel();
                } catch (Throwable th2) {
                    synchronized (this) {
                        this.f23482c = false;
                        notifyAll();
                        throw th2;
                    }
                }
            }
            synchronized (this) {
                this.f23482c = false;
                notifyAll();
            }
        }
    }

    public final void b(c cVar) {
        synchronized (this) {
            while (this.f23482c) {
                try {
                    wait();
                } catch (InterruptedException unused) {
                }
            }
            if (this.f23481b == cVar) {
                return;
            }
            this.f23481b = cVar;
            if (this.f23480a) {
                cVar.onCancel();
            }
        }
    }
}
