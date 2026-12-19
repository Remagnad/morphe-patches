package xn;

import java.io.InterruptedIOException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public class x {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final w f25815d = new w();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25816a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25817b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f25818c;

    public x a() {
        this.f25816a = false;
        return this;
    }

    public x b() {
        this.f25818c = 0L;
        return this;
    }

    public long c() {
        if (this.f25816a) {
            return this.f25817b;
        }
        throw new IllegalStateException("No deadline");
    }

    public x d(long j10) {
        this.f25816a = true;
        this.f25817b = j10;
        return this;
    }

    public boolean e() {
        return this.f25816a;
    }

    public void f() throws InterruptedIOException {
        if (Thread.interrupted()) {
            Thread.currentThread().interrupt();
            throw new InterruptedIOException("interrupted");
        }
        if (this.f25816a && this.f25817b - System.nanoTime() <= 0) {
            throw new InterruptedIOException("deadline reached");
        }
    }

    public x g(long j10, TimeUnit timeUnit) {
        if (j10 < 0) {
            throw new IllegalArgumentException(i4.e.h("timeout < 0: ", j10));
        }
        if (timeUnit == null) {
            throw new IllegalArgumentException("unit == null");
        }
        this.f25818c = timeUnit.toNanos(j10);
        return this;
    }
}
