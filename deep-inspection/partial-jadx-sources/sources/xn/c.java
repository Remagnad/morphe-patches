package xn;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends Thread {
    public c() {
        super("Okio Watchdog");
        setDaemon(true);
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x0015, code lost:
    
        r0.n();
     */
    @Override // java.lang.Thread, java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void run() {
        while (true) {
            try {
                synchronized (d.class) {
                    d dVarH = d.h();
                    if (dVarH != null) {
                        if (dVarH == d.f25762j) {
                            d.f25762j = null;
                            return;
                        }
                    }
                }
            } catch (InterruptedException unused) {
            }
        }
    }
}
