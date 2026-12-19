package xn;

import com.honeyspace.common.performance.FrameChecker;
import com.samsung.android.gtscell.GtsCellProvider;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public class d extends x {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final long f25760h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final long f25761i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static d f25762j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f25763e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public d f25764f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f25765g;

    static {
        long millis = TimeUnit.SECONDS.toMillis(60L);
        f25760h = millis;
        f25761i = TimeUnit.MILLISECONDS.toNanos(millis);
    }

    public static d h() throws InterruptedException {
        d dVar = f25762j.f25764f;
        if (dVar == null) {
            long jNanoTime = System.nanoTime();
            d.class.wait(f25760h);
            if (f25762j.f25764f != null || System.nanoTime() - jNanoTime < f25761i) {
                return null;
            }
            return f25762j;
        }
        long jNanoTime2 = dVar.f25765g - System.nanoTime();
        if (jNanoTime2 > 0) {
            long j10 = jNanoTime2 / FrameChecker.TIME_CONVERT_MS_TO_NS;
            d.class.wait(j10, (int) (jNanoTime2 - (FrameChecker.TIME_CONVERT_MS_TO_NS * j10)));
            return null;
        }
        f25762j.f25764f = dVar.f25764f;
        dVar.f25764f = null;
        return dVar;
    }

    public final void i() {
        d dVar;
        if (this.f25763e) {
            throw new IllegalStateException("Unbalanced enter/exit");
        }
        long j10 = this.f25818c;
        boolean z2 = this.f25816a;
        if (j10 != 0 || z2) {
            this.f25763e = true;
            synchronized (d.class) {
                if (f25762j == null) {
                    f25762j = new d();
                    new c().start();
                }
                long jNanoTime = System.nanoTime();
                if (j10 != 0 && z2) {
                    this.f25765g = Math.min(j10, c() - jNanoTime) + jNanoTime;
                } else if (j10 != 0) {
                    this.f25765g = j10 + jNanoTime;
                } else {
                    if (!z2) {
                        throw new AssertionError();
                    }
                    this.f25765g = c();
                }
                long j11 = this.f25765g - jNanoTime;
                d dVar2 = f25762j;
                while (true) {
                    dVar = dVar2.f25764f;
                    if (dVar == null || j11 < dVar.f25765g - jNanoTime) {
                        break;
                        break;
                    }
                    dVar2 = dVar;
                }
                this.f25764f = dVar;
                dVar2.f25764f = this;
                if (dVar2 == f25762j) {
                    d.class.notify();
                }
            }
        }
    }

    public final IOException j(IOException iOException) {
        return !l() ? iOException : m(iOException);
    }

    public final void k(boolean z2) throws InterruptedIOException {
        if (l() && z2) {
            throw m(null);
        }
    }

    public final boolean l() {
        if (!this.f25763e) {
            return false;
        }
        this.f25763e = false;
        synchronized (d.class) {
            d dVar = f25762j;
            while (dVar != null) {
                d dVar2 = dVar.f25764f;
                if (dVar2 == this) {
                    dVar.f25764f = this.f25764f;
                    this.f25764f = null;
                    return false;
                }
                dVar = dVar2;
            }
            return true;
        }
    }

    public InterruptedIOException m(IOException iOException) {
        InterruptedIOException interruptedIOException = new InterruptedIOException(GtsCellProvider.EXTRA_TIMEOUT);
        if (iOException != null) {
            interruptedIOException.initCause(iOException);
        }
        return interruptedIOException;
    }

    public void n() {
    }
}
