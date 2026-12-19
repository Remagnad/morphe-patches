package rn;

import xn.u;
import xn.x;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final u f21826e;

    public b(u uVar) {
        if (uVar == null) {
            throw new IllegalArgumentException("delegate == null");
        }
        this.f21826e = uVar;
    }

    @Override // xn.u, java.io.Closeable, java.lang.AutoCloseable
    /* JADX INFO: renamed from: N, reason: merged with bridge method [inline-methods] */
    public final void close() {
        this.f21826e.close();
    }

    @Override // xn.u
    public final void R(xn.f fVar, long j10) {
        this.f21826e.R(fVar, j10);
    }

    @Override // xn.u, java.io.Flushable
    /* JADX INFO: renamed from: U, reason: merged with bridge method [inline-methods] */
    public final void flush() {
        this.f21826e.flush();
    }

    /* JADX INFO: renamed from: Y, reason: merged with bridge method [inline-methods] */
    public final String toString() {
        return b.class.getSimpleName() + "(" + this.f21826e.toString() + ")";
    }

    @Override // xn.u
    public final x a() {
        return this.f21826e.a();
    }
}
