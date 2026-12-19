package xn;

import java.io.InterruptedIOException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends x {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public x f25776e;

    public j(x xVar) {
        if (xVar == null) {
            throw new IllegalArgumentException("delegate == null");
        }
        this.f25776e = xVar;
    }

    @Override // xn.x
    public final x a() {
        return this.f25776e.a();
    }

    @Override // xn.x
    public final x b() {
        return this.f25776e.b();
    }

    @Override // xn.x
    public final long c() {
        return this.f25776e.c();
    }

    @Override // xn.x
    public final x d(long j10) {
        return this.f25776e.d(j10);
    }

    @Override // xn.x
    public final boolean e() {
        return this.f25776e.e();
    }

    @Override // xn.x
    public final void f() throws InterruptedIOException {
        this.f25776e.f();
    }

    @Override // xn.x
    public final x g(long j10, TimeUnit timeUnit) {
        return this.f25776e.g(j10, timeUnit);
    }
}
