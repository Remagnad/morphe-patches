package v0;

import android.os.Process;

/* JADX INFO: loaded from: classes.dex */
public final class i extends Thread {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f24186e;

    public i(Runnable runnable, String str, int i6) {
        super(runnable, str);
        this.f24186e = i6;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        Process.setThreadPriority(this.f24186e);
        super.run();
    }
}
